import 'package:flutter/material.dart';

/// Bottom padding from IME insets only — keeps [resizeToAvoidBottomInset: false]
/// scaffolds from rebuilding the whole screen on every keyboard frame.
class AuthKeyboardInsetPad extends StatelessWidget {
  const AuthKeyboardInsetPad({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: child,
    );
  }
}
