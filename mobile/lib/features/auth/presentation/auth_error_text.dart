import 'package:tripsplit/l10n/app_localizations.dart';

import '../../../core/errors/api_exception.dart';

/// The text shown for a failed sign-in, sign-up or social sign-in.
///
/// The server answers in English, so the common cases are told by status and
/// code and shown in the app's language. Anything else keeps the server text.
String authErrorText(
  AppLocalizations t,
  ApiException error, {
  bool passwordSignIn = false,
}) {
  if (error.isNetworkError) {
    return t.authErrorNoConnection;
  }
  final status = error.statusCode;
  if (status == 429) {
    return t.authErrorTooManyAttempts;
  }
  if (passwordSignIn && status == 401) {
    return t.authErrorInvalidCredentials;
  }
  if (error.code?.trim().toUpperCase() == 'REGISTRATION_CONFLICT') {
    return t.authErrorRegistrationConflict;
  }
  if (status != null && status >= 500) {
    return t.requestFailedTryAgain;
  }
  return error.message;
}
