import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/l10n/l10n.dart';

/// The website's legal pages. Always the live site, also in staging builds:
/// these are the texts users agree to.
enum LegalPage {
  terms('https://splyto.eu/terms'),
  privacy('https://splyto.eu/privacy');

  const LegalPage(this.url);

  final String url;
}

/// Opens [page] in a browser view inside the app, so a sign-up in progress
/// is not left behind. Falls back to the browser app.
Future<void> openLegalPage(LegalPage page) async {
  final uri = Uri.parse(page.url);
  try {
    if (await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
      return;
    }
  } catch (_) {
    // Try the browser app below.
  }
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    // Nothing more to do: the pages are also on the website.
  }
}

/// "By continuing, you agree to the Terms of Use and confirm that you have
/// read the Privacy Policy.", with both names as links.
class AuthLegalNotice extends StatefulWidget {
  const AuthLegalNotice({super.key, this.textColor, this.linkColor});

  final Color? textColor;
  final Color? linkColor;

  @override
  State<AuthLegalNotice> createState() => _AuthLegalNoticeState();
}

class _AuthLegalNoticeState extends State<AuthLegalNotice> {
  static const _termsMark = '\u0001terms\u0001';
  static const _privacyMark = '\u0001privacy\u0001';

  late final TapGestureRecognizer _termsTap = TapGestureRecognizer()
    ..onTap = () => openLegalPage(LegalPage.terms);
  late final TapGestureRecognizer _privacyTap = TapGestureRecognizer()
    ..onTap = () => openLegalPage(LegalPage.privacy);

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final base = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: widget.textColor, fontSize: 12, height: 1.4);
    final linkStyle = base?.copyWith(
      color: widget.linkColor,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
      decorationColor: widget.linkColor,
    );

    // The sentence comes whole from the catalog, so each language keeps its
    // own word order; the two link names are put in where the marks are.
    final sentence = t.authLegalNotice(_termsMark, _privacyMark);
    final spans = <InlineSpan>[];
    var start = 0;
    for (final mark in RegExp(
      '$_termsMark|$_privacyMark',
    ).allMatches(sentence)) {
      if (mark.start > start) {
        spans.add(TextSpan(text: sentence.substring(start, mark.start)));
      }
      final isTerms = mark.group(0) == _termsMark;
      spans.add(
        TextSpan(
          text: isTerms ? t.authLegalTermsLink : t.authLegalPrivacyLink,
          style: linkStyle,
          recognizer: isTerms ? _termsTap : _privacyTap,
        ),
      );
      start = mark.end;
    }
    if (start < sentence.length) {
      spans.add(TextSpan(text: sentence.substring(start)));
    }

    return Text.rich(
      TextSpan(style: base, children: spans),
      key: const ValueKey('auth-legal-notice'),
      textAlign: TextAlign.center,
    );
  }
}
