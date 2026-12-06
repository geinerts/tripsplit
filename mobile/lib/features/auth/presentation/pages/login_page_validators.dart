part of 'login_page.dart';

/// Mirrors `validate_person_name` in api/lib/helpers/helper_validation.php.
final _personNamePattern = RegExp(r"^\p{L}[\p{L}\p{M}' -]*$", unicode: true);

extension _LoginPageValidators on _LoginPageState {
  String? _validateFullName(String? value) {
    final t = context.l10n;
    if (_mode != _AuthMode.register) {
      return null;
    }
    final nameParts = _parseFullName(value ?? '');
    if (nameParts == null) {
      return t.fullNameValidation;
    }
    // The same characters the server accepts, so its English error never shows.
    if (!_personNamePattern.hasMatch(nameParts.key) ||
        !_personNamePattern.hasMatch(nameParts.value)) {
      return t.authFullNameLettersOnly;
    }
    return null;
  }

  MapEntry<String, String>? _parseFullName(String rawValue) {
    // Phone keyboards type a curly apostrophe (as in Ukrainian names); the
    // server accepts only the straight one.
    final normalized = rawValue
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp('[\u2019\u02BC\u2018]'), "'");
    if (normalized.isEmpty) {
      return null;
    }

    final segments = normalized.split(' ');
    if (segments.length < 2) {
      return null;
    }

    final firstName = segments.first.trim();
    final lastName = segments.sublist(1).join(' ').trim();
    if (firstName.length < 2 ||
        firstName.length > 64 ||
        lastName.length < 2 ||
        lastName.length > 64) {
      return null;
    }

    return MapEntry<String, String>(firstName, lastName);
  }

  String? _validateEmail(String? value) {
    final t = context.l10n;
    final email = (value ?? '').trim();
    if (email.isEmpty) {
      return t.emailRequired;
    }
    final ok = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);
    if (!ok) {
      return t.invalidEmailFormat;
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final t = context.l10n;
    final text = value ?? '';
    // Signing in checks only that something was typed: the server decides, and
    // an older account may have a password made under other rules.
    if (_mode == _AuthMode.login) {
      return text.isEmpty ? t.authPasswordRequired : null;
    }
    if (text.length < 8) {
      return t.passwordMinLength;
    }
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(text);
    final hasNumber = RegExp(r'[0-9]').hasMatch(text);
    final hasSymbol = RegExp(r'[^A-Za-z0-9]').hasMatch(text);
    if (!hasUppercase || !hasNumber || !hasSymbol) {
      return t.passwordComplexityValidation;
    }
    return null;
  }

  String? _validateRepeat(String? value) {
    final t = context.l10n;
    if (_mode != _AuthMode.register) {
      return null;
    }
    if ((value ?? '') != _passwordController.text) {
      return t.passwordsDoNotMatch;
    }
    return null;
  }
}
