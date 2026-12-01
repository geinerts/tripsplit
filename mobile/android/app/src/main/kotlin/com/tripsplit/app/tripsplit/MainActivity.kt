package com.tripsplit.app.tripsplit

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.pdf.PdfRenderer
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.google.firebase.FirebaseApp
import com.google.firebase.messaging.FirebaseMessaging
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File
import java.util.concurrent.Executors
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class MainActivity : FlutterActivity() {
    companion object {
        private const val PUSH_CHANNEL = "app.splyto/push"
        private const val WINDOW_CHANNEL = "app.splyto/window"
        private const val PDF_RECEIPT_CHANNEL = "app.splyto/pdf_receipt"
        private const val NOTIFICATIONS_PERMISSION_REQUEST_CODE = 13061
        const val PUSH_TAP_MARKER = "splyto_push_tap"
    }

    private var cachedPushToken: String? = null
    private var pendingPushTokenResult: MethodChannel.Result? = null
    private var pushChannel: MethodChannel? = null

    /** A tap that arrived before Flutter asked for it, e.g. the one that opened the app. */
    private var pendingPushTap: Map<String, String>? = null
    private var flutterReadyForPushTaps = false
    private val pdfExecutor = Executors.newSingleThreadExecutor()
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // A restored activity keeps its old intent; that tap was already handled.
        if (savedInstanceState == null) {
            takePushTap(intent)?.let { pendingPushTap = it }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val tap = takePushTap(intent) ?: return
        val channel = pushChannel
        if (flutterReadyForPushTaps && channel != null) {
            channel.invokeMethod("notificationTapped", tap)
        } else {
            pendingPushTap = tap
        }
    }

    /**
     * The data of a tapped notification, from our own notifications or from
     * ones FCM showed while the app was in the background. Null otherwise.
     */
    private fun takePushTap(intent: Intent?): Map<String, String>? {
        val extras = intent?.extras ?: return null
        val fromPush = extras.getBoolean(PUSH_TAP_MARKER, false) ||
            extras.containsKey("google.message_id")
        val type = extras.getString("type")
        if (!fromPush || type.isNullOrBlank()) {
            return null
        }
        val tap = mutableMapOf<String, String>()
        for (key in extras.keySet()) {
            if (key.startsWith("google.") || key == "from" || key == PUSH_TAP_MARKER) {
                continue
            }
            val value = extras.getString(key)
            if (value != null) {
                tap[key] = value
            }
        }
        // Handle each tap once, also after a configuration change.
        intent.replaceExtras(Bundle())
        return tap
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Confirmations a link from another app can open (join a trip, add a
        // friend) hide other apps' overlay windows while shown, so an overlay
        // cannot trick the user into tapping Accept. Android 12+ only.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, WINDOW_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method != "setHideOverlayWindows") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val hide = call.argument<Boolean>("hide") == true
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    window.setHideOverlayWindows(hide)
                    result.success(true)
                } else {
                    result.success(false)
                }
            }
        // A PDF receipt becomes one JPEG on the phone; no PDF is ever uploaded.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PDF_RECEIPT_CHANNEL)
            .setMethodCallHandler { call, result ->
                val bytes = call.argument<ByteArray>("bytes")
                if (call.method != "render" || bytes == null) {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val maxPages = call.argument<Int>("maxPages") ?: 3
                val width = call.argument<Int>("width") ?: 1240
                val maxHeight = call.argument<Int>("maxHeight") ?: 8000
                pdfExecutor.execute {
                    val outcome = try {
                        renderPdfReceipt(bytes, maxPages, width, maxHeight)
                    } catch (_: SecurityException) {
                        "locked"
                    } catch (_: Throwable) {
                        "unreadable"
                    }
                    mainHandler.post {
                        if (outcome is Map<*, *>) {
                            result.success(outcome)
                        } else {
                            result.error(outcome.toString(), null, null)
                        }
                    }
                }
            }
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PUSH_CHANNEL)
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "requestPushToken" -> requestPushToken(result)
                "getCachedPushToken" -> result.success(cachedPushToken)
                "takePendingNotificationTap" -> {
                    // Flutter listens from now on; later taps are sent right away.
                    flutterReadyForPushTaps = true
                    val tap = pendingPushTap
                    pendingPushTap = null
                    result.success(tap)
                }
                else -> result.notImplemented()
            }
        }
        pushChannel = channel
    }

    /**
     * Draws the first pages of a PDF onto one white JPEG, stacked top to bottom with a thin
     * grey gap. Android's PdfRenderer only draws; nothing in the PDF runs.
     * A password-protected PDF throws SecurityException.
     */
    private fun renderPdfReceipt(
        bytes: ByteArray,
        maxPages: Int,
        width: Int,
        maxHeight: Int,
    ): Map<String, Any> {
        val file = File.createTempFile("receipt", ".pdf", cacheDir)
        try {
            file.writeBytes(bytes)
            ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY).use { descriptor ->
                PdfRenderer(descriptor).use { renderer ->
                    val total = renderer.pageCount
                    require(total > 0)
                    val count = min(total, max(1, maxPages))
                    // Page sizes in points (1/72 inch), rotation already applied.
                    val sizes = (0 until count).map { index ->
                        renderer.openPage(index).use { page -> page.width to page.height }
                    }
                    val gap = 16
                    val widest = sizes.maxOf { it.first }.coerceAtLeast(1)
                    var scale = width.toDouble() / widest
                    val naturalHeight = sizes.sumOf { it.second * scale } + gap * (count - 1)
                    if (naturalHeight > maxHeight) {
                        scale *= maxHeight / naturalHeight
                    }
                    val canvasWidth = max(1, (widest * scale).roundToInt())
                    val heights = sizes.map { max(1, (it.second * scale).roundToInt()) }
                    val canvasHeight = heights.sum() + gap * (count - 1)
                    val output = Bitmap.createBitmap(canvasWidth, canvasHeight, Bitmap.Config.ARGB_8888)
                    try {
                        val canvas = Canvas(output)
                        canvas.drawColor(Color.rgb(224, 227, 230))
                        var top = 0
                        for (index in 0 until count) {
                            val pageWidth = max(1, (sizes[index].first * scale).roundToInt())
                            val pageBitmap = Bitmap.createBitmap(pageWidth, heights[index], Bitmap.Config.ARGB_8888)
                            try {
                                pageBitmap.eraseColor(Color.WHITE)
                                renderer.openPage(index).use { page ->
                                    page.render(pageBitmap, null, null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY)
                                }
                                canvas.drawBitmap(pageBitmap, ((canvasWidth - pageWidth) / 2).toFloat(), top.toFloat(), null)
                            } finally {
                                pageBitmap.recycle()
                            }
                            top += heights[index] + gap
                        }
                        val stream = ByteArrayOutputStream()
                        check(output.compress(Bitmap.CompressFormat.JPEG, 90, stream))
                        return mapOf("jpeg" to stream.toByteArray(), "pages" to count, "totalPages" to total)
                    } finally {
                        output.recycle()
                    }
                }
            }
        } finally {
            file.delete()
        }
    }

    private fun requestPushToken(result: MethodChannel.Result) {
        val cached = cachedPushToken
        if (!cached.isNullOrBlank()) {
            result.success(cached)
            return
        }

        if (requiresNotificationPermission() && !hasNotificationPermission()) {
            pendingPushTokenResult = result
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                NOTIFICATIONS_PERMISSION_REQUEST_CODE
            )
            return
        }

        fetchFcmToken(result)
    }

    private fun fetchFcmToken(result: MethodChannel.Result) {
        val firebaseApp = try {
            FirebaseApp.initializeApp(applicationContext)
        } catch (_: Throwable) {
            null
        }
        if (firebaseApp == null) {
            result.success(null)
            return
        }

        try {
            FirebaseMessaging.getInstance().token
                .addOnCompleteListener { task ->
                    if (!task.isSuccessful) {
                        result.success(null)
                        return@addOnCompleteListener
                    }
                    val token = task.result?.trim().orEmpty()
                    if (token.isBlank()) {
                        result.success(null)
                        return@addOnCompleteListener
                    }
                    cachedPushToken = token
                    result.success(token)
                }
        } catch (_: Throwable) {
            result.success(null)
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != NOTIFICATIONS_PERMISSION_REQUEST_CODE) {
            return
        }

        val pending = pendingPushTokenResult ?: return
        pendingPushTokenResult = null

        if (hasNotificationPermission()) {
            fetchFcmToken(pending)
        } else {
            pending.success(null)
        }
    }

    private fun requiresNotificationPermission(): Boolean {
        return Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU
    }

    private fun hasNotificationPermission(): Boolean {
        if (!requiresNotificationPermission()) {
            return true
        }
        return ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.POST_NOTIFICATIONS
        ) == PackageManager.PERMISSION_GRANTED
    }
}
