import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/core/ui/overlay_safe_confirmation.dart';

void main() {
  testWidgets('arms the confirm button only after a moment and hides '
      'overlays on Android while shown', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('app.splyto/window'),
      (call) async {
        calls.add(call);
        return true;
      },
    );
    var confirmed = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: OverlaySafeConfirmation(
          builder: (context, armed) => FilledButton(
            onPressed: armed ? () => confirmed++ : null,
            child: const Text('Accept'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Accept'));
    expect(confirmed, 0, reason: 'a tap right after it appears is ignored');
    expect(calls.single.arguments, {'hide': true});

    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Accept'));
    expect(confirmed, 1);

    await tester.pumpWidget(const SizedBox.shrink());
    expect(calls.last.arguments, {'hide': false});
    debugDefaultTargetPlatformOverride = null;
  });
}
