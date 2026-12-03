import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/app/theme/app_theme.dart';
import 'package:tripsplit/features/auth/presentation/widgets/profile_avatar_button.dart';

Future<void> _mount(
  WidgetTester tester, {
  required bool isUploading,
  required VoidCallback onTap,
  VoidCallback? onCardTap,
}) {
  return tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: Center(
          // Mirrors the Profile identity card: the avatar sits inside a
          // tappable card that opens the edit page.
          child: InkWell(
            onTap: onCardTap ?? () {},
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ProfileAvatarButton(
                photo: const SizedBox.square(dimension: 56),
                semanticLabel: 'Change profile photo',
                uploadingLabel: 'Uploading photo…',
                isUploading: isUploading,
                onTap: onTap,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('idle avatar has no spinner and opens the photo menu', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var taps = 0;
    var cardTaps = 0;
    await _mount(
      tester,
      isUploading: false,
      onTap: () => taps++,
      onCardTap: () => cardTaps++,
    );

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.bySemanticsLabel('Change profile photo'), findsOneWidget);
    expect(find.bySemanticsLabel('Uploading photo…'), findsNothing);

    await tester.tap(find.byType(ProfileAvatarButton));
    await tester.pump();
    expect(taps, 1);
    expect(cardTaps, 0);
    semantics.dispose();
  });

  testWidgets('uploading avatar shows a spinner and blocks taps', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var taps = 0;
    var cardTaps = 0;
    await _mount(
      tester,
      isUploading: true,
      onTap: () => taps++,
      onCardTap: () => cardTaps++,
    );

    expect(
      find.descendant(
        of: find.byType(ProfileAvatarButton),
        matching: find.byType(CircularProgressIndicator),
      ),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Uploading photo…'), findsOneWidget);
    expect(find.bySemanticsLabel('Change profile photo'), findsNothing);
    expect(
      tester.getSemantics(find.byType(ProfileAvatarButton)),
      isSemantics(
        label: 'Uploading photo…',
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        isLiveRegion: true,
      ),
    );

    await tester.tap(find.byType(ProfileAvatarButton));
    await tester.pump();
    // Neither a second upload nor the card behind the avatar reacts.
    expect(taps, 0);
    expect(cardTaps, 0);
    semantics.dispose();
  });
}
