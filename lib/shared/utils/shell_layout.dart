import 'package:material_ui/material_ui.dart';

/// Spacing for scroll views that sit above the floating shell navigation.
class ShellLayout {
  static const double navBarHeight = 72;
  static const double navOuterBottomPadding = 12;

  static double scrollBottomPadding(BuildContext context) {
    return navBarHeight +
        navOuterBottomPadding +
        MediaQuery.paddingOf(context).bottom +
        16;
  }
}