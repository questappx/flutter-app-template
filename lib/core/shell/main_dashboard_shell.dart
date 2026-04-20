import 'package:blue_courage/core/widgets/mobile_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Hosts the five main tabs: one [Scaffold] with a persistent [MobileNavBar] and
/// an [IndexedStack] of branch pages via [navigationShell].
class MainDashboardShell extends StatelessWidget {
  const MainDashboardShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: MobileNavBar(
        currentIndex: navigationShell.currentIndex,
        navigationShell: navigationShell,
      ),
    );
  }
}
