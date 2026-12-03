import 'package:flutter/material.dart';

import '../../../../app/theme/app_design.dart';

/// The round profile photo with its camera badge.
///
/// While [isUploading] is true it dims the photo, shows a spinner over it and
/// swallows taps, so a second upload cannot start and the tap does not fall
/// through to the card behind it.
class ProfileAvatarButton extends StatelessWidget {
  const ProfileAvatarButton({
    super.key,
    required this.photo,
    required this.semanticLabel,
    required this.uploadingLabel,
    required this.onTap,
    this.isUploading = false,
  });

  static const double photoSize = 56;
  static const double _outerSize = 62;
  static const double _badgeSize = 24;

  /// The photo, already clipped to a circle of [photoSize].
  final Widget photo;
  final String semanticLabel;
  final String uploadingLabel;
  final VoidCallback? onTap;
  final bool isUploading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      // Its own node, so the label is not merged into the card around it
      // when the tap action is removed during an upload.
      container: true,
      label: isUploading ? uploadingLabel : semanticLabel,
      button: true,
      enabled: !isUploading && onTap != null,
      liveRegion: isUploading,
      child: GestureDetector(
        // A no-op handler while uploading keeps the tap here instead of
        // letting it reach the identity card's own tap handler.
        onTap: isUploading ? () {} : onTap,
        excludeFromSemantics: isUploading,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: _outerSize,
          height: _outerSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: photoSize,
                height: photoSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.primaryContainer,
                ),
                alignment: Alignment.center,
                child: photo,
              ),
              if (isUploading)
                const Positioned(
                  left: 0,
                  top: 0,
                  width: photoSize,
                  height: photoSize,
                  child: _UploadingOverlay(),
                ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: _badgeSize,
                  height: _badgeSize,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppDesign.cardStroke(context)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.photo_camera_rounded,
                    size: 14,
                    color: isUploading
                        ? AppDesign.mutedColor(context)
                        : colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UploadingOverlay extends StatelessWidget {
  const _UploadingOverlay();

  @override
  Widget build(BuildContext context) {
    return const ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0x73000000),
        ),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
