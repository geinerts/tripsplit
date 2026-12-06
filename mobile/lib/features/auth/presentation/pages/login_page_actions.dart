part of 'login_page.dart';

extension _LoginPageActions on _LoginPageState {
  Future<void> _tryRestoreSession() async {
    try {
      final user = await widget.controller.loadCurrentUser().timeout(
        const Duration(seconds: 4),
      );
      if (!mounted) {
        return;
      }
      _goAfterAuth(user, Navigator.of(context));
    } on TimeoutException {
      // Keep auth form open if restore takes too long.
    } on ApiException catch (_) {
      // Keep auth form open on unauthorized/network restore failures.
    } catch (_) {
      // Keep auth form open on restore failures.
    }
  }

  Future<void> _onSubmitPressed() async {
    if (_isSubmitting) {
      return;
    }
    // After the first try, each field re-checks itself as it is corrected.
    if (!_submitAttempted) {
      _updateState(() {
        _submitAttempted = true;
      });
    }
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    // Kept for after the request: the sheet may be dragged away meanwhile,
    // and a signed-in account must still leave the welcome screen.
    final navigator = Navigator.of(context);
    final isPasswordSignIn = _mode == _AuthMode.login;
    FocusScope.of(context).unfocus();
    _updateState(() {
      _isSubmitting = true;
      _errorText = null;
    });

    try {
      late final AuthUser user;
      if (_mode == _AuthMode.login) {
        user = await widget.controller.login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      } else {
        final fullName = _fullNameController.text.trim();
        final nameParts = _parseFullName(fullName);
        if (nameParts == null) {
          _updateState(() {
            _errorText = context.l10n.fullNameValidation;
            _isSubmitting = false;
          });
          return;
        }
        final firstName = nameParts.key;
        final lastName = nameParts.value;
        user = await widget.controller.register(
          firstName: firstName,
          lastName: lastName,
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      }

      _goAfterAuth(user, navigator, saveCredentials: true);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      if (_mode == _AuthMode.register &&
          _isEmailVerificationRequiredError(error)) {
        await _handleRegisterEmailVerification(
          _emailController.text.trim(),
          error.message,
        );
        return;
      }
      if (_mode == _AuthMode.login && _isEmailNotVerifiedError(error)) {
        await _handleEmailNotVerifiedLogin(_emailController.text.trim());
        return;
      }
      _updateState(() {
        _errorText = authErrorText(
          context.l10n,
          error,
          passwordSignIn: isPasswordSignIn,
        );
      });
    } on StateError catch (error) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = context.l10n.requestFailedTryAgain;
      });
    } finally {
      if (mounted && !_isNavigatingAway) {
        _updateState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _onSocialPressed(_SocialAuthProvider provider) async {
    if (_isSubmitting) {
      return;
    }

    final navigator = Navigator.of(context);
    FocusScope.of(context).unfocus();
    _updateState(() {
      _isSubmitting = true;
      _errorText = null;
    });

    try {
      final credential = switch (provider) {
        _SocialAuthProvider.google => await _signInWithGoogle(),
        _SocialAuthProvider.apple => await _signInWithApple(),
      };
      final user = await widget.controller.loginWithSocial(
        provider: provider.value,
        idToken: credential.idToken,
        fullName: credential.fullName,
        email: credential.email,
        authorizationCode: credential.authorizationCode,
      );
      _goAfterAuth(user, navigator);
    } on _SocialAuthCancelled {
      // User cancelled sign-in flow — keep form unchanged.
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = authErrorText(context.l10n, error);
      });
    } on StateError catch (error) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = _socialAuthFallbackError(provider);
      });
    } finally {
      if (mounted && !_isNavigatingAway) {
        _updateState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<_SocialAuthCredential> _signInWithGoogle() async {
    // Messages are read before the sign-in sheet, while the page is mounted.
    final t = context.l10n;
    try {
      final google = await GoogleIdentitySource.signIn(
        serverClientId: AppEnv.current.googleServerClientId,
      );
      if (google.idToken.isEmpty) {
        throw StateError(t.authGoogleSignDidNotReturnIdToken);
      }
      final fullName = google.displayName ?? '';
      return _SocialAuthCredential(
        idToken: google.idToken,
        fullName: fullName.isEmpty ? null : fullName,
        email: google.email.isEmpty ? null : google.email,
      );
    } on GoogleSignInCancelledException {
      throw _SocialAuthCancelled();
    }
  }

  Future<_SocialAuthCredential> _signInWithApple() async {
    // Messages are read before the sign-in sheet, while the page is mounted.
    final t = context.l10n;
    if (!Platform.isIOS) {
      throw StateError(t.authAppleSignAvailableIosDevices);
    }
    if (!await SignInWithApple.isAvailable()) {
      throw StateError(t.authAppleSignNotAvailableDevice);
    }

    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final idToken = (credential.identityToken ?? '').trim();
      if (idToken.isEmpty) {
        throw StateError(t.authAppleSignDidNotReturnIdentityToken);
      }

      final nameParts = [
        (credential.givenName ?? '').trim(),
        (credential.familyName ?? '').trim(),
      ].where((part) => part.isNotEmpty).toList();
      final fullName = nameParts.isEmpty ? null : nameParts.join(' ');
      final email = (credential.email ?? '').trim();

      return _SocialAuthCredential(
        idToken: idToken,
        fullName: fullName,
        email: email.isEmpty ? null : email,
        authorizationCode: credential.authorizationCode,
      );
    } on SignInWithAppleAuthorizationException catch (error) {
      if (error.code == AuthorizationErrorCode.canceled) {
        throw _SocialAuthCancelled();
      }
      rethrow;
    }
  }

  String _socialAuthFallbackError(_SocialAuthProvider provider) {
    if (provider == _SocialAuthProvider.apple) {
      return context.l10n.authIntroAppleSignFailedPleaseTryAgain;
    }
    return context.l10n.authIntroGoogleSignFailedPleaseTryAgain;
  }

  /// [navigator] is read before the request, so this works even when the sheet
  /// was closed while waiting. [saveCredentials] offers to save the typed email
  /// and password to iOS Keychain or the password manager.
  void _goAfterAuth(
    AuthUser user,
    NavigatorState navigator, {
    bool saveCredentials = false,
  }) {
    if (_isNavigatingAway) {
      return;
    }
    _isNavigatingAway = true;
    if (saveCredentials) {
      TextInput.finishAutofillContext();
    }
    if (!navigator.mounted) {
      return;
    }
    final nextRoute = user.needsCredentials
        ? AppRouter.credentials
        : AppRouter.trips;
    navigator.pushNamedAndRemoveUntil(nextRoute, (route) => false);
  }

  void _onModeChanged(_AuthMode mode) {
    if (_mode == mode) {
      return;
    }

    _updateState(() {
      _mode = mode;
      _errorText = null;
      _submitAttempted = false;
      _repeatController.clear();
    });
  }

  void _showSnack(String message) {
    if (!mounted) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  bool _isEmailNotVerifiedError(ApiException error) {
    final code = error.code?.trim().toUpperCase();
    if (code == 'EMAIL_NOT_VERIFIED') {
      return true;
    }
    final message = error.message.toLowerCase();
    return message.contains('not verified');
  }

  bool _isEmailVerificationRequiredError(ApiException error) {
    final code = error.code?.trim().toUpperCase();
    return code == 'EMAIL_VERIFICATION_REQUIRED';
  }

  Future<void> _handleEmailNotVerifiedLogin(String rawEmail) async {
    final email = rawEmail.trim().toLowerCase();
    if (email.isEmpty) {
      _updateState(() {
        _errorText =
            context.l10n.authEmailNotVerifiedEnterEmailRequestVerificationLink;
      });
      return;
    }

    final shouldSend = await showAppConfirmationDialog(
      context: context,
      title: context.l10n.authEmailNotVerified,
      message: context.l10n.authSendVerificationLinkEmail(email),
      confirmLabel: context.l10n.authSendLink,
      cancelLabel: context.l10n.authCancel,
      icon: Icons.verified_user_outlined,
      illustration: const SplytoEmailSentIllustration(),
    );

    if (!mounted || !shouldSend) {
      return;
    }

    try {
      await widget.controller.requestEmailVerificationLink(email: email);
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.authVerificationLinkSentCheckEmail);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText =
            context.l10n.authCouldNotSendVerificationLinkPleaseTryAgain;
      });
    }
  }

  Future<void> _handleRegisterEmailVerification(
    String rawEmail,
    String backendMessage,
  ) async {
    final email = rawEmail.trim().toLowerCase();
    final message = backendMessage.trim().isNotEmpty
        ? backendMessage.trim()
        : context.l10n.authVerificationEmailSentPleaseVerifyEmailBeforeLogging;

    _updateState(() {
      _mode = _AuthMode.login;
      _repeatController.clear();
      _passwordController.clear();
      _errorText = null;
    });

    final shouldResend = await showAppConfirmationDialog(
      context: context,
      title: context.l10n.authVerifyEmail,
      message: email.isEmpty
          ? message
          : '$message\n\n${context.l10n.authEmailLabel} $email',
      confirmLabel: context.l10n.authResendLink,
      cancelLabel: context.l10n.authClose,
      icon: Icons.outgoing_mail,
      illustration: const SplytoEmailSentIllustration(),
    );

    if (!mounted || !shouldResend || email.isEmpty) {
      return;
    }

    try {
      await widget.controller.requestEmailVerificationLink(email: email);
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.authVerificationLinkSentCheckEmail);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      _updateState(() {
        _errorText =
            context.l10n.authCouldNotSendVerificationLinkPleaseTryAgain;
      });
    }
  }
}
