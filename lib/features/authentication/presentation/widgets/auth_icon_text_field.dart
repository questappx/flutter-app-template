import 'package:blue_courage/core/theme/app_colors.dart';
import 'package:blue_courage/core/theme/app_text_styles.dart';
import 'package:blue_courage/gen/assets.gen.dart';
import 'package:flutter/material.dart';

/// Filled auth field: leading SVG on the left, hint and text left-aligned in the remainder.
/// Optional [hasError] adds a rose border and soft outer glow (sign-in validation / auth errors).
///
/// Default [borderRadius] is a stadium/pill shape (fully round short ends).
class AuthIconTextField extends StatefulWidget {
  const AuthIconTextField({
    super.key,
    required this.focusNode,
    required this.controller,
    this.leadingSvg,
    this.leading,
    this.hintText,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.onFieldSubmitted,
    this.onChanged,
    this.hasError = false,
    this.primaryFocusBorder = false,
    this.borderRadius = 999,
  });

  final FocusNode focusNode;
  final TextEditingController controller;
  final SvgGenImage? leadingSvg;
  final Widget? leading;
  final String? hintText;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final ValueChanged<String>? onChanged;
  final bool hasError;

  /// When focused (and not in error), use a light primary border instead of grey.
  final bool primaryFocusBorder;
  final double borderRadius;

  static const _iconColorFilter = ColorFilter.mode(
    AppColors.textMuted,
    BlendMode.srcIn,
  );

  /// Very soft outer hint — keeps error noticeable without heavy blur.
  static List<BoxShadow> _errorGlow() => [
    BoxShadow(
      color: AppColors.authErrorBorder.withValues(alpha: 0.1),
      blurRadius: 6,
      spreadRadius: 0,
      offset: Offset.zero,
    ),
  ];

  @override
  State<AuthIconTextField> createState() => _AuthIconTextFieldState();
}

class _AuthIconTextFieldState extends State<AuthIconTextField> {
  @override
  Widget build(BuildContext context) {
    assert(
      (widget.leadingSvg != null) != (widget.leading != null),
      'Provide exactly one of leadingSvg or leading',
    );
    return ListenableBuilder(
      listenable: widget.focusNode,
      builder: (context, _) {
        final focused = widget.focusNode.hasFocus;
        final hasError = widget.hasError;

        final Border? border;
        final List<BoxShadow> shadows;
        final Color fill;

        if (hasError) {
          fill = AppColors.surface;
          border = Border.all(color: AppColors.authErrorBorder, width: 1.2);
          shadows = AuthIconTextField._errorGlow();
        } else {
          fill = AppColors.inputFill;
          shadows = const [];
          border = focused
              ? Border.all(
                  color: widget.primaryFocusBorder
                      ? AppColors.primary.withValues(alpha: 0.45)
                      : AppColors.borderSubtle,
                  width: widget.primaryFocusBorder ? 1.2 : 1,
                )
              : null;
        }

        return Container(
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: border,
            boxShadow: shadows,
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              widget.leading != null
                  ? widget.leading!
                  : Padding(
                      padding: const EdgeInsets.only(left: 14, right: 6),
                      child: widget.leadingSvg!.svg(
                        width: 22,
                        height: 22,
                        colorFilter: AuthIconTextField._iconColorFilter,
                      ),
                    ),
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: widget.focusNode,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  textAlign: TextAlign.start,
                  textAlignVertical: TextAlignVertical.center,
                  onSubmitted: widget.onFieldSubmitted,
                  onChanged: widget.onChanged,
                  cursorColor: AppColors.textPrimary,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    hintText: widget.hintText,
                    hintStyle: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                    suffixIcon: widget.suffixIcon,
                    suffixIconConstraints: widget.suffixIcon != null
                        ? const BoxConstraints(minWidth: 48, minHeight: 48)
                        : null,
                    contentPadding: const EdgeInsets.fromLTRB(0, 14, 10, 14),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
