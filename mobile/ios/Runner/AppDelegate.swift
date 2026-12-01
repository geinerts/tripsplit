import Flutter
import ImageIO
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let pushChannelName = "app.splyto/push"
  private var cachedPushToken: String?
  private var pendingPushTokenResult: FlutterResult?
  private var pushChannel: FlutterMethodChannel?
  /// A tap that arrived before Flutter asked for it, e.g. the tap that opened the app.
  private var pendingPushTap: [String: String]?
  private var flutterReadyForPushTaps = false

  private enum PushPermissionState {
    case authorized
    case notDetermined
    case denied
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SplytoWindowLayout") {
      let layoutChannel = FlutterMethodChannel(
        name: "app.splyto/window_layout", binaryMessenger: registrar.messenger())
      layoutChannel.setMethodCallHandler { [weak registrar] call, result in
        guard call.method == "getLayout" else {
          result(FlutterMethodNotImplemented)
          return
        }
        guard #available(iOS 27.1, *), let view = registrar?.viewController?.view,
              view.window != nil else {
          result(nil)
          return
        }
        // UIKit knows the camera/status region, including its interactive margins.
        // Ask for a full-width safe rectangle below it instead of guessing a
        // camera height from a device name or the horizontal Flutter inset.
        var insets = view.edgeInsets(for: .safeArea(cornerAdaptation: .vertical))
        let occlusions = view.reservedRegions(kind: .occlusion).filter { $0.isActive }
        let obstructionBottom = occlusions.map { $0.frame.maxY }.max() ?? 0
        // Only reclaim a side inset when UIKit identifies all obstructions in
        // the upper part of this window. Ordinary landscape notches keep their
        // standard safe area. Keep the unobstructed side's base margin on both
        // sides; the vertical safe-area bottom still protects rounded corners.
        if view.safeAreaInsets.left + view.safeAreaInsets.right > 0,
           obstructionBottom > 0, obstructionBottom < view.bounds.height * 0.4 {
          let sideMargin = min(insets.left, insets.right)
          insets = UIEdgeInsets(top: max(obstructionBottom, insets.top),
                                left: sideMargin, bottom: insets.bottom,
                                right: sideMargin)
        }
        result([
          "width": view.bounds.width, "height": view.bounds.height,
          "left": insets.left, "top": insets.top,
          "right": insets.right, "bottom": insets.bottom
        ])
      }
    }
    let messenger = engineBridge.applicationRegistrar.messenger()
    // A PDF receipt becomes one JPEG on the phone; no PDF is ever uploaded.
    let pdfChannel = FlutterMethodChannel(
      name: "app.splyto/pdf_receipt", binaryMessenger: messenger)
    pdfChannel.setMethodCallHandler { call, result in
      guard call.method == "render",
            let args = call.arguments as? [String: Any],
            let typed = args["bytes"] as? FlutterStandardTypedData else {
        result(FlutterMethodNotImplemented)
        return
      }
      let maxPages = (args["maxPages"] as? Int) ?? 3
      let width = (args["width"] as? Int) ?? 1240
      let maxHeight = (args["maxHeight"] as? Int) ?? 8000
      DispatchQueue.global(qos: .userInitiated).async {
        let outcome = PdfReceiptRenderer.render(
          typed.data, maxPages: maxPages, width: width, maxHeight: maxHeight)
        DispatchQueue.main.async {
          switch outcome {
          case .success(let image):
            result([
              "jpeg": FlutterStandardTypedData(bytes: image.jpeg),
              "pages": image.pages, "totalPages": image.totalPages,
            ])
          case .failure(let error):
            result(FlutterError(code: error.rawValue, message: nil, details: nil))
          }
        }
      }
    }
    let pushChannel = FlutterMethodChannel(name: pushChannelName, binaryMessenger: messenger)
    pushChannel.setMethodCallHandler { [weak self] call, result in
      self?.handlePushMethodCall(call: call, result: result)
    }
    self.pushChannel = pushChannel
  }

  private func handlePushMethodCall(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "requestPushToken":
      requestPushToken(result: result)
    case "getCachedPushToken":
      result(cachedPushToken)
    case "takePendingNotificationTap":
      // Flutter is listening from now on; later taps are sent right away.
      flutterReadyForPushTaps = true
      let tap = pendingPushTap
      pendingPushTap = nil
      result(tap)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func requestPushToken(result: @escaping FlutterResult) {
    if let token = cachedPushToken, !token.isEmpty {
      result(token)
      return
    }

    resolvePushPermissionState { [weak self] permissionState in
      guard let self else {
        return
      }

      switch permissionState {
      case .authorized:
        DispatchQueue.main.async {
          self.finishPushTokenRegistration(result: result)
        }
      case .notDetermined:
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) {
          [weak self] granted, _ in
          guard let self else {
            return
          }
          if !granted {
            DispatchQueue.main.async {
              result(nil)
            }
            return
          }
          DispatchQueue.main.async {
            self.finishPushTokenRegistration(result: result)
          }
        }
      case .denied:
        DispatchQueue.main.async {
          result(nil)
        }
      }
    }
  }

  private func resolvePushPermissionState(
    completion: @escaping (PushPermissionState) -> Void
  ) {
    UNUserNotificationCenter.current().getNotificationSettings { settings in
      switch settings.authorizationStatus {
      case .authorized, .provisional, .ephemeral:
        completion(.authorized)
      case .notDetermined:
        completion(.notDetermined)
      case .denied:
        completion(.denied)
      @unknown default:
        completion(.denied)
      }
    }
  }

  private func finishPushTokenRegistration(result: @escaping FlutterResult) {
    if let token = cachedPushToken, !token.isEmpty {
      result(token)
      return
    }
    pendingPushTokenResult = result
    UIApplication.shared.registerForRemoteNotifications()
  }

  private func hexDeviceToken(_ deviceToken: Data) -> String {
    deviceToken.map { String(format: "%02x", $0) }.joined()
  }

  override func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    let token = hexDeviceToken(deviceToken).trimmingCharacters(in: .whitespacesAndNewlines)
    let pendingResult = pendingPushTokenResult
    pendingPushTokenResult = nil
    cachedPushToken = token.isEmpty ? nil : token
    pendingResult?(cachedPushToken)

    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    if let pendingResult = pendingPushTokenResult {
      pendingPushTokenResult = nil
      pendingResult(nil)
    }
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  // A notification was tapped: hand its type, trip and ids to Flutter.
  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    if response.actionIdentifier == UNNotificationDefaultActionIdentifier {
      let tap = Self.pushTapData(response.notification.request.content.userInfo)
      if !tap.isEmpty {
        DispatchQueue.main.async { [weak self] in
          self?.deliverPushTap(tap)
        }
      }
    }
    super.userNotificationCenter(
      center, didReceive: response, withCompletionHandler: completionHandler)
  }

  private func deliverPushTap(_ tap: [String: String]) {
    if flutterReadyForPushTaps, let channel = pushChannel {
      channel.invokeMethod("notificationTapped", arguments: tap)
    } else {
      pendingPushTap = tap
    }
  }

  /// Flat string map from either push shape: APNs sends `data` with a nested
  /// `payload`, FCM sends the same keys at the top level.
  private static func pushTapData(_ userInfo: [AnyHashable: Any]) -> [String: String] {
    var out: [String: String] = [:]
    func add(_ dict: [AnyHashable: Any]) {
      for (rawKey, value) in dict {
        guard let key = rawKey as? String, key != "aps" else { continue }
        if key == "payload" || key == "data", let nested = value as? [AnyHashable: Any] {
          add(nested)
        } else if let text = value as? String {
          out[key] = text
        } else if let number = value as? NSNumber {
          out[key] = number.stringValue
        }
      }
    }
    add(userInfo)
    return out["type"] == nil ? [:] : out
  }
}

/// Draws the first pages of a PDF onto one white JPEG, stacked top to bottom with a thin
/// grey gap. Uses CoreGraphics only, so nothing in the PDF (scripts, links, forms) runs.
enum PdfReceiptRenderer {
  enum Failure: String, Error {
    case unreadable = "unreadable"
    case locked = "locked"
  }

  struct Image {
    let jpeg: Data
    let pages: Int
    let totalPages: Int
  }

  static func render(
    _ data: Data, maxPages: Int, width: Int, maxHeight: Int
  ) -> Result<Image, Failure> {
    guard let provider = CGDataProvider(data: data as CFData),
          let document = CGPDFDocument(provider) else {
      return .failure(.unreadable)
    }
    if document.isEncrypted && !document.isUnlocked && !document.unlockWithPassword("") {
      return .failure(.locked)
    }
    let total = document.numberOfPages
    guard total > 0 else { return .failure(.unreadable) }
    let count = min(total, max(1, maxPages))

    // Page sizes in points, with the page's own rotation applied.
    var pages: [(page: CGPDFPage, size: CGSize)] = []
    for index in 1...count {
      guard let page = document.page(at: index) else { continue }
      let box = page.getBoxRect(.mediaBox)
      guard box.width > 0, box.height > 0 else { continue }
      let turned = (page.rotationAngle % 180) != 0
      pages.append((page, turned ? CGSize(width: box.height, height: box.width) : box.size))
    }
    guard !pages.isEmpty else { return .failure(.unreadable) }

    let gap = 16
    let widest = pages.map { $0.size.width }.max() ?? 1
    var scale = CGFloat(width) / widest
    let naturalHeight = pages.reduce(CGFloat(0)) { $0 + $1.size.height * scale }
      + CGFloat(gap * (pages.count - 1))
    if naturalHeight > CGFloat(maxHeight) {
      scale *= CGFloat(maxHeight) / naturalHeight
    }
    let canvasWidth = max(1, Int((widest * scale).rounded()))
    let heights = pages.map { max(1, Int(($0.size.height * scale).rounded())) }
    let canvasHeight = heights.reduce(0, +) + gap * (pages.count - 1)

    guard let space = CGColorSpace(name: CGColorSpace.sRGB),
          let context = CGContext(
            data: nil, width: canvasWidth, height: canvasHeight, bitsPerComponent: 8,
            bytesPerRow: 0, space: space,
            bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue) else {
      return .failure(.unreadable)
    }
    context.interpolationQuality = .high
    context.setFillColor(CGColor(srgbRed: 0.88, green: 0.89, blue: 0.9, alpha: 1))
    context.fill(CGRect(x: 0, y: 0, width: canvasWidth, height: canvasHeight))

    // CoreGraphics counts y from the bottom; the first page goes on top.
    var top = canvasHeight
    for (index, entry) in pages.enumerated() {
      let height = heights[index]
      let pageWidth = Int((entry.size.width * scale).rounded())
      let rect = CGRect(
        x: (canvasWidth - pageWidth) / 2, y: top - height, width: pageWidth, height: height)
      context.setFillColor(CGColor(srgbRed: 1, green: 1, blue: 1, alpha: 1))
      context.fill(rect)
      context.saveGState()
      context.clip(to: rect)
      context.translateBy(x: rect.minX, y: rect.minY)
      context.scaleBy(x: rect.width / entry.size.width, y: rect.height / entry.size.height)
      // Maps the page (and its rotation) onto the rectangle at 1:1; the scale above enlarges.
      context.concatenate(entry.page.getDrawingTransform(
        .mediaBox, rect: CGRect(origin: .zero, size: entry.size), rotate: 0,
        preserveAspectRatio: true))
      context.drawPDFPage(entry.page)
      context.restoreGState()
      top -= height + gap
    }

    guard let image = context.makeImage() else { return .failure(.unreadable) }
    let output = NSMutableData()
    guard let destination = CGImageDestinationCreateWithData(
            output, "public.jpeg" as CFString, 1, nil) else {
      return .failure(.unreadable)
    }
    CGImageDestinationAddImage(
      destination, image, [kCGImageDestinationLossyCompressionQuality: 0.9] as CFDictionary)
    guard CGImageDestinationFinalize(destination) else { return .failure(.unreadable) }
    return .success(Image(jpeg: output as Data, pages: pages.count, totalPages: total))
  }
}
