import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:blue_courage/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MobileNavBar extends StatelessWidget {
  const MobileNavBar({
    required this.currentIndex,
    this.navigationShell,
    super.key,
  });

  final int currentIndex;
  final StatefulNavigationShell? navigationShell;

  static const double _orbDiameter = 95;
  static const double _pillHeight = 65.0;
  static const double _stackHeight = _orbDiameter + _pillHeight / 2;
  static const double _iconSize = 22.59;
  static const double _centerSlotWidth = _orbDiameter;
  static const Color _pillColor = Color(0xFFF8FAFB);

  void _onTap(BuildContext context, int index) {
    if (navigationShell != null) {
      navigationShell!.goBranch(index);
      return;
    }
    switch (index) {
      case 0:
        context.go('/home');
      case 1:
        context.go('/training-programs');
      case 2:
        context.go('/ask-ai');
      case 3:
        context.go('/reports');
      case 4:
        context.go('/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 12 + bottomInset),
      child: SizedBox(
        height: _stackHeight,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: _pillHeight,
                child: Container(
                  decoration: BoxDecoration(
                    color: _pillColor,
                    borderRadius: BorderRadius.circular(73.424),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _NavSvgSlot(
                          semanticLabel: l10n.navHome,
                          asset: Assets.icons.home,
                          isSelected: currentIndex == 0,
                          onTap: () => _onTap(context, 0),
                        ),
                      ),
                      Expanded(
                        child: _NavSvgSlot(
                          semanticLabel: l10n.navTraining,
                          asset: Assets.icons.training,
                          isSelected: currentIndex == 1,
                          onTap: () => _onTap(context, 1),
                        ),
                      ),
                      SizedBox(width: _centerSlotWidth),
                      Expanded(
                        child: _NavSvgSlot(
                          semanticLabel: l10n.navReports,
                          asset: Assets.icons.reports,
                          isSelected: currentIndex == 3,
                          onTap: () => _onTap(context, 3),
                        ),
                      ),
                      Expanded(
                        child: _NavSvgSlot(
                          semanticLabel: l10n.navProfile,
                          asset: Assets.icons.profile,
                          isSelected: currentIndex == 4,
                          onTap: () => _onTap(context, 4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top:
                  _stackHeight -
                  _orbDiameter, // = _pillHeight / 2, derived not hardcoded
              left: 0,
              right: 0,
              child: Center(
                child: _CenterLogoButton(
                  semanticLabel: l10n.navAskAi,
                  onTap: () => _onTap(context, 2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavSvgSlot extends StatelessWidget {
  const _NavSvgSlot({
    required this.semanticLabel,
    required this.asset,
    required this.isSelected,
    required this.onTap,
  });

  final String semanticLabel;
  final SvgGenImage asset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      selected: isSelected,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Center(
            child: asset.svg(
              width: MobileNavBar._iconSize,
              height: MobileNavBar._iconSize,
              fit: BoxFit.contain,
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.secondary : AppColors.navInactiveIcon,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CenterLogoButton extends StatelessWidget {
  const _CenterLogoButton({required this.semanticLabel, required this.onTap});

  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap,
        child: Assets.icons.appLogo.image(
          width: MobileNavBar._orbDiameter,
          height: MobileNavBar._orbDiameter,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
