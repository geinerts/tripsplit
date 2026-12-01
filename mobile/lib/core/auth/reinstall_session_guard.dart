import 'package:shared_preferences/shared_preferences.dart';

import 'auth_session_store.dart';

/// On iOS the Keychain outlives an uninstall, while app preferences do not, so
/// a reinstalled app would quietly sign in as whoever used it before. The
/// first launch of an install with empty preferences clears the stored session.
///
/// An app that is only updated keeps its preferences (every app that has
/// talked to the server stores its device token there), so updates never sign
/// anyone out.
class ReinstallSessionGuard {
  ReinstallSessionGuard(this._sessionStore);

  static const String _installSeenKey = 'splyto_install_seen_v1';

  final AuthSessionStore _sessionStore;

  Future<void> run() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_installSeenKey) == true) return;
    final freshInstall = prefs.getKeys().isEmpty;
    if (freshInstall) {
      await _sessionStore.clearAll();
    }
    await prefs.setBool(_installSeenKey, true);
  }
}
