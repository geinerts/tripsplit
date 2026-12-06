import 'package:flutter/material.dart';

import '../../../../app/theme/app_design.dart';

/// The green gradient button of the welcome screen and the sign-in sheet.
///
/// Its text, icon and spinner colour comes only from the button style, so the
/// label cannot end up in the theme's white text colour (1.4:1 on this green).
class AuthGradientButton extends StatelessWidget {
  const AuthGradientButton({
    super.key,
    this.buttonKey,
    required this.onPressed,
    required this.label,
    this.icon,
    this.loading = false,
    this.radius = 18,
    this.minHeight,
    this.padding,
    this.fontSize,
    this.letterSpacing,
    this.shadow = false,
  });

  /// Put on the [ElevatedButton] itself, for tests.
  final Key? buttonKey;
  final VoidCallback? onPressed;
  final String label;
  final Widget? icon;

  /// Shows a spinner instead of the label.
  final bool loading;
  final double radius;
  final double? minHeight;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;
  final double? letterSpacing;
  final bool shadow;

  static const _foreground = AppDesign.authOnButton;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    final style = ElevatedButton.styleFrom(
      elevation: 0,
      backgroundColor: Colors.transparent,
      disabledBackgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      foregroundColor: _foreground,
      disabledForegroundColor: _foreground,
      iconColor: _foreground,
      disabledIconColor: _foreground,
      // No colour here: the button paints the text in foregroundColor.
      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        letterSpacing: letterSpacing,
      ),
      padding: padding,
      minimumSize: minHeight == null ? null : Size.fromHeight(minHeight!),
      shape: shape,
    );

    final Widget content = loading
        ? const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: _foreground,
            ),
          )
        : Text(label);

    final button = icon == null || loading
        ? ElevatedButton(
            key: buttonKey,
            onPressed: onPressed,
            style: style,
            child: content,
          )
        : ElevatedButton.icon(
            key: buttonKey,
            onPressed: onPressed,
            style: style,
            icon: icon,
            label: content,
          );

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppDesign.authButtonGradient,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: shadow
              ? const [
                  BoxShadow(
                    color: AppDesign.authButtonShadow,
                    blurRadius: 30,
                    offset: Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: button,
      ),
    );
  }
}
