import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';
import '../../../shared/widgets/aether_background.dart';
import '../../../shared/widgets/aether_bottom_nav.dart';
import '../../../shared/widgets/capture_sheet.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  AetherNavSection _sectionForIndex(int index) {
    switch (index) {
      case 0:
        return AetherNavSection.home;
      case 1:
        return AetherNavSection.notes;
      case 2:
        return AetherNavSection.profile;
      default:
        return AetherNavSection.home;
    }
  }

  @override
  Widget build(BuildContext context) {
    final index = navigationShell.currentIndex;
    final section = _sectionForIndex(index);

    return AetherBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: false,
          child: navigationShell,
        ),
        extendBody: true,
        bottomNavigationBar: AetherBottomNav(
          active: section,
          captureProminent: index == 0,
          onCapture: () => showCaptureSheet(context),
          onHome: () => _goBranch(context, 0, AppRoutes.home),
          onNotes: () => _goBranch(context, 1, AppRoutes.notes),
          onProfile: () => _goBranch(context, 2, AppRoutes.profile),
        ),
      ),
    );
  }

  void _goBranch(BuildContext context, int index, String route) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}