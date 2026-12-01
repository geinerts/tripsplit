import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// The Google account the user picked, as the server needs it to sign in.
class GoogleIdentityResult {
  const GoogleIdentityResult({
    required this.idToken,
    required this.email,
    this.displayName,
  });

  /// Verified by the server; empty when Google returned none.
  final String idToken;
  final String email;
  final String? displayName;
}

/// The user closed Google's account picker.
class GoogleSignInCancelledException implements Exception {
  const GoogleSignInCancelledException();
}

/// Google sign-in for the app's own account, with google_sign_in 7.
///
/// Only authentication is requested: the server needs the ID token and
/// nothing else, so no scopes are authorized and no server auth code is
/// requested (which could show a second Google consent screen).
class GoogleIdentitySource {
  GoogleIdentitySource._();

  static Future<void>? _initialization;

  /// Opens Google's account picker and returns the chosen account.
  ///
  /// Throws [GoogleSignInCancelledException] when the user closes the picker.
  static Future<GoogleIdentityResult> signIn({
    required String serverClientId,
  }) async {
    final google = GoogleSignIn.instance;
    await _initialize(google, serverClientId);
    try {
      final account = await google.authenticate();
      return GoogleIdentityResult(
        idToken: (account.authentication.idToken ?? '').trim(),
        email: account.email.trim(),
        displayName: account.displayName?.trim(),
      );
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        throw const GoogleSignInCancelledException();
      }
      rethrow;
    }
  }

  /// google_sign_in 7 must be initialized exactly once per app run; a failed
  /// attempt is forgotten so the next sign-in can try again.
  static Future<void> _initialize(GoogleSignIn google, String serverClientId) {
    final existing = _initialization;
    if (existing != null) return existing;
    final trimmed = serverClientId.trim();
    final started = google.initialize(
      serverClientId: trimmed.isEmpty ? null : trimmed,
    );
    _initialization = started;
    return started.catchError((Object error, StackTrace stackTrace) {
      _initialization = null;
      Error.throwWithStackTrace(error, stackTrace);
    });
  }

  @visibleForTesting
  static void resetForTesting() => _initialization = null;
}
