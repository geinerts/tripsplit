import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';

/// Wraps a confirmation that a link from another app can bring up (joining a
/// trip, adding a friend), so a malicious overlay cannot trick the user into
/// tapping it:
/// - the confirm button is armed only after a short moment, which defeats
///   overlays timed to vanish just before a tap;
/// - on Android 12+ other apps' overlay windows are hidden while it is shown.
class OverlaySafeConfirmation extends StatefulWidget {
  const OverlaySafeConfirmation({
    super.key,
    required this.builder,
    this.armDelay = const Duration(milliseconds: 300),
  });

  /// Builds the dialog; [armed] is false until the confirm button may be used.
  final Widget Function(BuildContext context, bool armed) builder;
  final Duration armDelay;

  @override
  State<OverlaySafeConfirmation> createState() =>
      _OverlaySafeConfirmationState();
}

class _OverlaySafeConfirmationState extends State<OverlaySafeConfirmation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _arming;
  bool _armed = false;

  @override
  void initState() {
    super.initState();
    _OverlayWindows.hide();
    // An animation rather than a timer, so it follows the app's clock.
    _arming = AnimationController(vsync: this, duration: widget.armDelay)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          setState(() => _armed = true);
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _arming.dispose();
    _OverlayWindows.show();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _armed);
}

/// Counts open confirmations so nested ones restore overlays only at the end.
abstract final class _OverlayWindows {
  static const MethodChannel _channel = MethodChannel('app.splyto/window');
  static int _open = 0;

  static bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static void hide() {
    if (_open++ == 0) _set(true);
  }

  static void show() {
    if (_open > 0 && --_open == 0) _set(false);
  }

  static void _set(bool hide) {
    if (!_supported) return;
    _channel
        .invokeMethod<void>('setHideOverlayWindows', {'hide': hide})
        .catchError((Object _) {});
  }
}
