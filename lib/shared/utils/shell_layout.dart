import 'package:material_ui/material_ui.dart';

/// Spacing for scroll views inside [AppShell]'s `extendBody` scaffold.
class ShellLayout {
  static const double navBarHeight = 72;
  static const double navOuterBottomPadding = 12;

  /// Extra space above the obstructing bottom widgets.
  static const double scrollClearance = 16;

  /// With `extendBody: true`, Scaffold already inflates
  /// `MediaQuery.padding.bottom` to the bottom navigation height.
  static double scrollBottomPadding(BuildContext context) {
    return MediaQuery.paddingOf(context).bottom + scrollClearance;
  }
}