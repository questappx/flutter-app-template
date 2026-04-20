---
name: flutter-design
description: Designs and refines Flutter UI components, screens, and interactions with responsive layouts, reusable widget patterns, accessibility, and animation polish. Use when creating new UI, restyling existing screens, adding transitions/micro-interactions, building reusable widgets, or making interfaces feel more polished, lighter, smoother, or more responsive.
---

# Flutter Design

## Trigger

Use this skill when the user asks to:
- Create a new UI widget, screen, or component
- Improve or restyle existing Flutter UI
- Add animations, transitions, or micro-interactions
- Build a reusable component library widget
- Make a screen feel "more polished", "lighter", "smoother", or "more responsive"

---

## Think First - Before Writing a Single Widget

Ask and answer all of these before generating code:

1. **Is this reusable?** If this widget will appear in more than one place, it lives in `lib/core/widgets/`. If it is feature-specific, it lives in `lib/features/<feature>/presentation/widgets/`.
2. **Does a base widget already exist?** Check `AdminDataTable`, `DynamicForm`, and `lib/core/widgets/` before building from scratch.
3. **What are the responsive breakpoints?** Mobile (`<600`), tablet (`600-1024`), desktop (`>1024`). Every widget must handle all three unless explicitly scoped.
4. **Does this need animation?** Run the animation checklist (§4 below) before deciding.
5. **What is the interaction model?** Tap -> press feedback -> action -> result feedback. Map all four steps before writing code.

---

## §0. Localization (mandatory for user-visible copy)

- **No hardcoded UI strings** in `Text`, `InputDecoration`, `Semantics`, `NavigationDestination`, button labels, empty states, errors shown to the user, or `AppBar` titles.
- Add every new phrase to `lib/l10n/app_en.arb` (template locale). Run `flutter gen-l10n` after ARB changes so `lib/l10n/app_localizations*.dart` stays in sync.
- In widgets, resolve copy with `AppLocalizations.of(context)!` (or `AppLocalizations.of(context)` with a null-safe fallback only at app root). Import `package:blue_courage/l10n/app_localizations.dart`.
- For **messages with variables**, use ARB placeholders (ICU syntax), e.g. `"pairingPairedWith": "You are paired with {name}"` with a matching `@pairingPairedWith` metadata block — never interpolate by concatenating English fragments in Dart.
- **Notifiers / domain** must not import `AppLocalizations`. Emit data (codes, enums, field values) from the domain layer; map to localized strings in the presentation layer where `BuildContext` is available.
- When adding **only English** for now, still use ARB + codegen so future locales are a matter of adding ARB files, not rewriting widgets.

---

## §1. Reusable Widget Anatomy

Every widget extracted to `lib/core/widgets/` or `lib/features/.../widgets/` must follow this structure:

```dart
/// One-line summary of what this widget does.
///
/// [onTap] — called when the user confirms the action.
/// [isLoading] — shows a skeleton/shimmer state when true.
/// [child] — primary content; falls back to [label] if omitted.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.isLoading = false,
    this.padding,
    this.semanticLabel,     // accessibility — always provide for interactive widgets
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) { ... }
}
```

### Rules for reusable widgets
- Constructor must be `const` - no exceptions
- Every parameter has a type; no `dynamic`
- Provide sensible defaults for optional parameters rather than requiring the caller to pass everything
- Use `semanticLabel` / `Semantics` wrapper on every interactive widget
- Keep `build()` under 60 lines; extract named sub-widgets or `_build*` methods for sections
- Do not read from `context.watch()` (Riverpod) inside `lib/core/widgets/` - pass data as parameters; core widgets must be provider-agnostic
- Include a `// Usage:` comment block at the top of complex widgets

---

## §2. Responsive Layout System

### Breakpoints
Reference only through `context` extensions - never inline `MediaQuery` width checks in feature code.

```dart
// lib/core/theme/breakpoints.dart
extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile  => screenWidth < 600;
  bool get isTablet  => screenWidth >= 600 && screenWidth < 1024;
  bool get isDesktop => screenWidth >= 1024;

  T responsive<T>({required T mobile, T? tablet, required T desktop}) {
    if (isDesktop) return desktop;
    if (isTablet)  return tablet ?? desktop;
    return mobile;
  }
}
```

### Layout patterns

#### Adaptive grid
```dart
// Columns collapse automatically — never hardcode column count
SliverGrid(
  delegate: SliverChildBuilderDelegate((ctx, i) => ItemCard(item: items[i])),
  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: context.responsive(mobile: 400, desktop: 320),
    crossAxisSpacing: context.spacing.md,
    mainAxisSpacing: context.spacing.md,
    childAspectRatio: 1.4,
  ),
)
```

#### Sidebar + content shell
```dart
// Sidebar collapses to bottom nav on mobile, rail on tablet, full sidebar on desktop
Widget build(BuildContext context) {
  return context.responsive(
    mobile:  _MobileScaffold(child: child),
    tablet:  _RailScaffold(child: child),
    desktop: _SidebarScaffold(child: child),
  );
}
```

#### Content max-width
All main content areas must be wrapped in `AppContentContainer` - never let content stretch to full width on large screens:

```dart
class AppContentContainer extends StatelessWidget {
  const AppContentContainer({super.key, required this.child, this.maxWidth = 1200});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
```

### Responsive text
```dart
// lib/core/theme/responsive_text_theme.dart
extension ResponsiveTextTheme on BuildContext {
  TextStyle get displayLarge => Theme.of(this).textTheme.displayLarge!.copyWith(
    fontSize: responsive(mobile: 28, tablet: 36, desktop: 48),
  );
  TextStyle get headlineMedium => Theme.of(this).textTheme.headlineMedium!.copyWith(
    fontSize: responsive(mobile: 20, tablet: 24, desktop: 28),
  );
}
```

---

## §3. Design Tokens Usage

### Spacing scale
```dart
// lib/core/theme/spacing.dart
class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 16;
  static const double lg  = 24;
  static const double xl  = 32;
  static const double xxl = 48;
}

extension SpacingContext on BuildContext {
  AppSpacing get spacing => const AppSpacing();
}

// In widgets — always use tokens, never raw doubles
Padding(padding: EdgeInsets.all(context.spacing.md), child: ...)
SizedBox(height: context.spacing.lg)
```

### Elevation and shadows
```dart
// lib/core/theme/shadows.dart
// Three levels only — do not invent new ones
class AppShadows {
  // Cards, dropdowns
  static const List<BoxShadow> low = [
    BoxShadow(color: Color(0x0D000000), blurRadius: 8, offset: Offset(0, 2)),
  ];
  // Modals, popovers
  static const List<BoxShadow> medium = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 20, offset: Offset(0, 8)),
  ];
  // Drawers, sheets
  static const List<BoxShadow> high = [
    BoxShadow(color: Color(0x26000000), blurRadius: 40, offset: Offset(0, 16)),
  ];
}
```

### Border radius
```dart
// Always reference tokens — never raw BorderRadius.circular(8)
class AppRadius {
  static const double sm  = 6;
  static const double md  = 10;
  static const double lg  = 16;
  static const double xl  = 24;
  static const double full = 999; // pill shape
}
```

---

## §4. Animation System

### Decision checklist — run before adding any animation

| Question | If yes -> |
|---|---|
| Does this element enter or leave the screen? | Page/route transition or `AnimatedSwitcher` |
| Does the user tap or press something? | Press feedback (scale + haptic) |
| Does state change (loading -> data, empty -> filled)? | `AnimatedSwitcher` or `AnimatedCrossFade` |
| Does a number change value? | `TweenAnimationBuilder` counter |
| Does a list item appear? | Staggered entrance |
| Is the user dragging? | Physics simulation (`SpringSimulation`) |
| Is something processing? | Shimmer skeleton, NOT spinner (prefer) |

**Do not animate for the sake of animating.** Every animation must serve one of: orientation (where did this come from?), feedback (did my action register?), continuity (how are these two states related?).

### Duration constants
```dart
// lib/core/theme/durations.dart
// Use these — never hardcode milliseconds
class AppDurations {
  static const Duration instant    = Duration(milliseconds: 80);   // press feedback
  static const Duration fast       = Duration(milliseconds: 150);  // hover, toggle
  static const Duration normal     = Duration(milliseconds: 250);  // most transitions
  static const Duration slow       = Duration(milliseconds: 400);  // page enters, modals
  static const Duration verySlow   = Duration(milliseconds: 600);  // hero, emphasis
}
```

### Curve constants
```dart
// lib/core/theme/curves.dart
class AppCurves {
  static const Curve enter    = Curves.easeOutCubic;   // things coming in
  static const Curve exit     = Curves.easeInCubic;    // things going out
  static const Curve bounce   = Curves.elasticOut;     // playful emphasis
  static const Curve spring   = Curves.easeOutBack;    // slight overshoot, premium feel
  static const Curve standard = Curves.easeInOut;      // neutral transitions
}
```

---

## §5. Press Feedback - Making UI Feel Light

Every tappable element must use `AppTappable` - never raw `GestureDetector` or `InkWell` for primary interactive surfaces:

```dart
// lib/core/widgets/app_tappable.dart
class AppTappable extends StatefulWidget {
  const AppTappable({
    super.key,
    required this.child,
    required this.onTap,
    this.onLongPress,
    this.scaleDown = 0.97,           // how far it scales on press
    this.haptic = true,
    this.semanticLabel,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scaleDown;
  final bool haptic;
  final String? semanticLabel;
  final BorderRadius? borderRadius;

  @override
  State<AppTappable> createState() => _AppTappableState();
}

class _AppTappableState extends State<AppTappable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.instant,
    reverseDuration: AppDurations.fast,
  );

  late final Animation<double> _scale = Tween<double>(
    begin: 1.0,
    end: widget.scaleDown,
  ).animate(CurvedAnimation(parent: _controller, curve: AppCurves.enter));

  void _onTapDown(_) {
    _controller.forward();
    if (widget.haptic) HapticFeedback.lightImpact();
  }

  void _onTapUp(_) => _controller.reverse();
  void _onTapCancel() => _controller.reverse();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      button: widget.onTap != null,
      child: GestureDetector(
        onTapDown: widget.onTap != null ? _onTapDown : null,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: ScaleTransition(
          scale: _scale,
          child: widget.child,
        ),
      ),
    );
  }
}
```

### Usage
```dart
// Wrap any card, button, row, or custom widget
AppTappable(
  onTap: () => context.push(Routes.userDetail(user.id)),
  semanticLabel: 'Open ${user.name} profile',
  borderRadius: BorderRadius.circular(AppRadius.lg),
  child: UserCard(user: user),
)
```

---

## §6. Micro-interaction Patterns

### Toggle / switch with animated state
```dart
// Never use bare Switch — wrap for consistent design
class AppToggle extends StatelessWidget {
  const AppToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      label: semanticLabel ?? label,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        curve: AppCurves.spring,
        decoration: BoxDecoration(
          color: value
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Switch.adaptive(value: value, onChanged: onChanged),
      ),
    );
  }
}
```

### Animated counter (numbers changing)
```dart
// Use whenever a stat, count, or badge number changes
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({super.key, required this.value, this.style});
  final int value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: AppDurations.slow,
      curve: AppCurves.enter,
      builder: (_, v, __) => Text('$v', style: style),
    );
  }
}
```

### State switcher (loading -> data -> error -> empty)
```dart
// lib/core/widgets/state_switcher.dart
// Replace manual if/else trees with this
class StateSwitcher<T> extends StatelessWidget {
  const StateSwitcher({
    super.key,
    required this.state,
    required this.data,
    required this.loading,
    required this.error,
    this.empty,
    this.isEmpty,
  });

  final AsyncValue<T> state;
  final Widget Function(T data) data;
  final Widget loading;
  final Widget Function(Object error) error;
  final Widget? empty;
  final bool Function(T)? isEmpty;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppDurations.normal,
      switchInCurve: AppCurves.enter,
      switchOutCurve: AppCurves.exit,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: state.when(
        loading: () => KeyedSubtree(key: const ValueKey('loading'), child: loading),
        error: (e, _) => KeyedSubtree(key: const ValueKey('error'), child: error(e)),
        data: (d) {
          if (empty != null && (isEmpty?.call(d) ?? false)) {
            return KeyedSubtree(key: const ValueKey('empty'), child: empty!);
          }
          return KeyedSubtree(key: const ValueKey('data'), child: data(d));
        },
      ),
    );
  }
}
```

### Staggered list entrance
```dart
// lib/core/widgets/staggered_list.dart
// Use for any list that loads fresh data — items appear one by one
class StaggeredList extends StatelessWidget {
  const StaggeredList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.staggerMs = 40,
  });

  final int itemCount;
  final Widget Function(BuildContext, int) itemBuilder;
  final int staggerMs;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (ctx, i) => _StaggeredItem(
        delay: Duration(milliseconds: i * staggerMs),
        child: itemBuilder(ctx, i),
      ),
    );
  }
}

class _StaggeredItem extends StatefulWidget {
  const _StaggeredItem({required this.delay, required this.child});
  final Duration delay;
  final Widget child;

  @override
  State<_StaggeredItem> createState() => _StaggeredItemState();
}

class _StaggeredItemState extends State<_StaggeredItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: AppDurations.slow,
  );

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: _ctrl, curve: AppCurves.enter),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: _ctrl, curve: AppCurves.spring)),
        child: widget.child,
      ),
    );
  }
}
```

---

## §7. Loading States - Never a Bare Spinner

### Shimmer skeleton
Prefer shimmer skeletons over `CircularProgressIndicator` for content areas. Use spinners only for button loading states.

```dart
// lib/core/widgets/shimmer_box.dart
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({super.key, this.width, this.height = 16, this.radius});
  final double? width;
  final double height;
  final double? radius;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceVariant;
    final highlight = Theme.of(context).colorScheme.surface;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius ?? AppRadius.sm),
          gradient: LinearGradient(
            begin: Alignment(-1.5 + _ctrl.value * 3, 0),
            end: Alignment(-0.5 + _ctrl.value * 3, 0),
            colors: [base, highlight, base],
          ),
        ),
      ),
    );
  }
}
```

### Button loading state
```dart
// lib/core/widgets/app_button.dart
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isDestructive = false,
    this.icon,
    this.fullWidth = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDestructive;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AppTappable(
      onTap: isLoading ? null : onPressed,
      scaleDown: 0.96,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        curve: AppCurves.standard,
        width: fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.lg,
          vertical: context.spacing.md,
        ),
        decoration: BoxDecoration(
          color: isDestructive
              ? cs.error
              : onPressed == null
                  ? cs.surfaceVariant
                  : cs.primary,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: isLoading || onPressed == null ? [] : AppShadows.low,
        ),
        child: AnimatedSwitcher(
          duration: AppDurations.fast,
          child: isLoading
              ? SizedBox.square(
                  key: const ValueKey('loading'),
                  dimension: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: cs.onPrimary,
                  ),
                )
              : Row(
                  key: const ValueKey('label'),
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 18, color: cs.onPrimary),
                      SizedBox(width: context.spacing.sm),
                    ],
                    Text(
                      label,
                      style: Theme.of(context).textTheme.labelLarge!
                          .copyWith(color: cs.onPrimary),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
```

---

## §8. Page and Route Transitions

### Custom page route (use for all `context.push()` calls)
```dart
// lib/core/router/transitions/slide_fade_transition.dart
class SlideFadeTransitionPage<T> extends CustomTransitionPage<T> {
  const SlideFadeTransitionPage({
    required super.child,
    super.key,
    super.name,
    super.arguments,
  }) : super(
          transitionDuration: AppDurations.slow,
          reverseTransitionDuration: AppDurations.normal,
          transitionsBuilder: _build,
        );

  static Widget _build(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: AppCurves.enter),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.03, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: AppCurves.spring)),
        child: child,
      ),
    );
  }
}
```

Register in `app_router.dart`:
```dart
GoRoute(
  path: AdminRoutes.users,
  pageBuilder: (ctx, state) => SlideFadeTransitionPage(
    key: state.pageKey,
    child: const UsersPage(),
  ),
),
```

---

## §9. Modal and Sheet System

### Bottom sheet (mobile) / side panel (desktop)
```dart
// lib/core/widgets/app_panel.dart
// On desktop: slides in from the right. On mobile: slides up as a sheet.
void showAppPanel({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  double desktopWidth = 480,
}) {
  if (context.isDesktop) {
    // Overlay entry sliding in from right
    _showDesktopPanel(context, builder, title, desktopWidth);
  } else {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        minChildSize: 0.4,
        builder: (_, controller) => _PanelContent(
          title: title,
          scrollController: controller,
          child: builder(ctx),
        ),
      ),
    );
  }
}
```

### Dialog
```dart
// lib/core/widgets/app_dialog.dart
// Use for confirmations and critical actions only — not for forms
Future<bool?> showAppConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  bool isDestructive = false,
}) {
  return showDialog<bool>(
    context: context,
    barrierColor: Colors.black.withOpacity(0.4),
    builder: (ctx) => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1.0),
      duration: AppDurations.normal,
      curve: AppCurves.spring,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          AppButton(
            label: confirmLabel,
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: isDestructive,
          ),
        ],
      ),
    ),
  );
}
```

---

## §10. Toast / Snackbar System

Never call `ScaffoldMessenger.of(context).showSnackBar(...)` directly in feature code. Use the global toast service:

```dart
// lib/core/widgets/toast_service.dart
enum ToastType { success, error, warning, info }

class ToastService {
  static void show(
    BuildContext context, {
    required String message,
    ToastType type = ToastType.info,
    Duration duration = AppDurations.verySlow,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: _ToastContent(message: message, type: type),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          duration: duration,
          margin: EdgeInsets.all(context.spacing.md),
        ),
      );
  }
}

class _ToastContent extends StatelessWidget {
  const _ToastContent({required this.message, required this.type});
  final String message;
  final ToastType type;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (type) {
      ToastType.success => (Icons.check_circle_rounded, Theme.of(context).colorScheme.primary),
      ToastType.error   => (Icons.error_rounded,         Theme.of(context).colorScheme.error),
      ToastType.warning => (Icons.warning_rounded,        const Color(0xFFF59E0B)),
      ToastType.info    => (Icons.info_rounded,           Theme.of(context).colorScheme.secondary),
    };
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.md,
        vertical: context.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.inverseSurface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: AppShadows.medium,
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: context.spacing.sm),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onInverseSurface),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## §11. Empty and Error States

Never leave an empty `SizedBox()` where a list would be. Every empty and error state must be a visual component:

```dart
// lib/core/widgets/app_empty_state.dart
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.action,
    this.actionLabel,
  });

  final String title;
  final String message;
  final IconData icon;
  final VoidCallback? action;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.8, end: 1.0),
              duration: AppDurations.slow,
              curve: AppCurves.spring,
              builder: (_, scale, __) => Transform.scale(
                scale: scale,
                child: Icon(
                  icon,
                  size: 64,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2),
                ),
              ),
            ),
            SizedBox(height: context.spacing.md),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: context.spacing.sm),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              ),
              textAlign: TextAlign.center,
            ),
            if (action != null && actionLabel != null) ...[
              SizedBox(height: context.spacing.lg),
              AppButton(label: actionLabel!, onPressed: action),
            ],
          ],
        ),
      ),
    );
  }
}
```

---

## §12. Accessibility Rules

Every new widget must satisfy all of these before it is considered done:

- [ ] Interactive widgets have a `semanticLabel` or `Semantics` wrapper
- [ ] Color is never the only indicator of meaning (add icon or text too)
- [ ] Minimum tap target is `48x48` px - use `ConstrainedBox` or padding to enforce
- [ ] Focus traversal works with keyboard on web - test with Tab key
- [ ] Text contrast meets WCAG AA (`4.5:1` for body, `3:1` for large text)
- [ ] `AnimatedSwitcher` transitions respect `MediaQuery.of(context).disableAnimations` - wrap animation durations: `duration: context.reduceMotion ? Duration.zero : AppDurations.normal`

```dart
// lib/core/theme/motion.dart
extension MotionContext on BuildContext {
  bool get reduceMotion => MediaQuery.of(this).disableAnimations;

  Duration motion(Duration d) => reduceMotion ? Duration.zero : d;
}

// Usage
AnimatedContainer(
  duration: context.motion(AppDurations.normal),
  ...
)
```

---

## §13. Performance and Rebuild Rules

Default to these rules for all UI work:

- Prefer `const` constructors and `const` widget instances wherever possible
- Keep rebuild scope small: extract stable subtrees into separate widgets
- Use `ref.watch(...select(...))` for Riverpod to watch only the field needed
- Use `ref.listen` for side effects (navigation, snackbars), not inside rendering branches
- Use keys intentionally (`ValueKey`) when list item identity matters
- Prefer `ListView.builder` / `SliverList` for long lists (never map huge lists into `Column`)
- Avoid heavy synchronous work in `build()`; precompute upstream or move to notifier/use case

### MediaQuery rule

Use `MediaQuery.sizeOf(context)` over `MediaQuery.of(context).size` when only size is needed.

```dart
// Preferred
final width = MediaQuery.sizeOf(context).width;

// Avoid
final width = MediaQuery.of(context).size.width;
```

### Riverpod rebuild control

```dart
// Preferred: rebuilds only when isSubmitting changes
final isSubmitting = ref.watch(formProvider.select((s) => s.isSubmitting));

// Avoid: rebuilds for any state change
final state = ref.watch(formProvider);
```

### Const discipline

```dart
// Preferred
return const _SectionHeader(title: 'Users');

// Avoid
return _SectionHeader(title: 'Users');
```

---

## §14. Core Widget Checklist - Before Marking Any Widget Done

Before committing or moving on, verify:

- [ ] Constructor is `const`
- [ ] `semanticLabel` / `Semantics` added
- [ ] No raw hex, raw spacing, raw `TextStyle` - all use tokens
- [ ] Responsive on mobile, tablet, and desktop
- [ ] `AppTappable` used (not bare `GestureDetector` or `InkWell`)
- [ ] Loading state uses shimmer or `AppButton(isLoading: true)` - no bare spinner
- [ ] Empty state uses `AppEmptyState` - no bare `SizedBox`
- [ ] Animation duration and curve use `AppDurations` and `AppCurves` constants
- [ ] `context.motion()` used so reduce-motion preference is respected
- [ ] Minimum `48x48` tap target
- [ ] Uses `MediaQuery.sizeOf(context)` (or shared breakpoint extension), not broad `MediaQuery.of(context)` lookups for size
- [ ] Watches only necessary provider slices (`select`) to avoid extra rebuilds
- [ ] Uses `const` wherever possible in static widget subtrees
- [ ] Placed in correct directory: `core/widgets/` if reusable, `features/.../widgets/` if scoped
- [ ] All new user-visible strings added to `lib/l10n/app_en.arb` and read via `AppLocalizations.of(context)!`

---

## §15. Anti-patterns (reject in review)

| Anti-pattern | Replace with |
|---|---|
| `GestureDetector` on a card | `AppTappable` |
| `CircularProgressIndicator` in a content area | `ShimmerBox` skeleton |
| `if (isLoading) return Spinner()` | `StateSwitcher` |
| Raw `showSnackBar(...)` in feature code | `ToastService.show(...)` |
| `MediaQuery.of(context).size.width > 1024` inline | `context.isDesktop` |
| `MediaQuery.of(context).size` for simple size reads | `MediaQuery.sizeOf(context)` |
| `EdgeInsets.all(16)` | `EdgeInsets.all(context.spacing.md)` |
| `BorderRadius.circular(8)` | `BorderRadius.circular(AppRadius.md)` |
| `Color(0xFF...)` in a widget | Token from `Theme.of(context).colorScheme.*` |
| Empty `SizedBox()` as placeholder | `AppEmptyState(...)` |
| `AlertDialog` built inline | `showAppConfirmDialog(...)` |
| `showModalBottomSheet` called in feature code | `showAppPanel(...)` |
| Animation with `Duration(milliseconds: 300)` | `AppDurations.normal` |
| Staggered list with manual `AnimationController` | `StaggeredList` widget |
| Watching full provider state in large widget trees | `ref.watch(provider.select(...))` |
| User-visible string literals in widget trees | `AppLocalizations` + `lib/l10n/app_en.arb` |
