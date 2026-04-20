import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Full-screen blur + centered “Login successful” card (matches sign-in success UX).
Future<void> showAuthLoginSuccessOverlay(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    builder: (dialogContext) => const _AuthLoginSuccessOverlayBody(),
  );
}

class _AuthLoginSuccessOverlayBody extends StatefulWidget {
  const _AuthLoginSuccessOverlayBody();

  @override
  State<_AuthLoginSuccessOverlayBody> createState() =>
      _AuthLoginSuccessOverlayBodyState();
}

class _AuthLoginSuccessOverlayBodyState
    extends State<_AuthLoginSuccessOverlayBody> {
  static const _displayDuration = Duration(milliseconds: 2200);

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(_displayDuration, () {
      if (!mounted) return;
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);

    return Material(
      type: MaterialType.transparency,
      child: Semantics(
        label: l10n.authLoginSuccessSemanticsLabel,
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                  child: Container(color: Colors.black.withValues(alpha: 0.22)),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Material(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(28),
                    elevation: 12,
                    shadowColor: Colors.black.withValues(alpha: 0.12),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(28, 36, 28, 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const _SuccessCelebrationIcon(),
                          const SizedBox(height: 28),
                          Text(
                            l10n.authLoginSuccessTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.subheading.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _SuccessCelebrationIcon extends StatelessWidget {
  const _SuccessCelebrationIcon();

  static const double _outer = 132;
  static const double _center = 56;

  @override
  Widget build(BuildContext context) {
    const primary = AppColors.primary;
    final confetti = <({double angle, Color color, double dist})>[
      (angle: 0.2, color: const Color(0xFF14B8A6), dist: 58),
      (angle: 1.1, color: const Color(0xFFF97316), dist: 54),
      (angle: 2.0, color: const Color(0xFF8B5CF6), dist: 60),
      (angle: 2.65, color: const Color(0xFF84CC16), dist: 52),
      (angle: 3.9, color: const Color(0xFFFB7185), dist: 56),
      (angle: 5.0, color: const Color(0xFF06B6D4), dist: 50),
    ];

    return SizedBox(
      width: _outer,
      height: _outer,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            width: 118,
            height: 118,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primary.withValues(alpha: 0.08),
            ),
          ),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primary.withValues(alpha: 0.12),
            ),
          ),
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primary.withValues(alpha: 0.16),
            ),
          ),
          for (final c in confetti)
            Positioned(
              left: _outer / 2 + c.dist * math.cos(c.angle) - 4,
              top: _outer / 2 + c.dist * math.sin(c.angle) - 4,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: c.color,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          Container(
            width: _center,
            height: _center,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.check_rounded,
              color: AppColors.surface,
              size: 34,
            ),
          ),
        ],
      ),
    );
  }
}
