import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Capsule banner: soft pink background, [Assets.icons.error] badge, message text.
class AuthInlineWarningBanner extends StatelessWidget {
  const AuthInlineWarningBanner({super.key, required this.message});

  final String message;

  static const double _badgeSize = 24;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.authWarningBannerBackground,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: _badgeSize,
              height: _badgeSize,
              child: Center(
                child: Assets.icons.error.svg(
                  width: _badgeSize,
                  height: _badgeSize,
                  fit: BoxFit.contain,
                  semanticsLabel: l10n.authWarningBannerIconSemantics,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                textAlign: TextAlign.start,
                style: AppTextStyles.urbanist.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w100,
                  height: 1.35,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
