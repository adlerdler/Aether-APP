import 'package:aether_app/app.dart';
import 'package:aether_app/core/router/app_router.dart';
import 'package:aether_app/core/router/app_routes.dart';
import 'package:aether_app/core/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUp(() {
    appRouter.go(AppRoutes.home);
  });

  testWidgets('home page shows the starter framework', (tester) async {
    await tester.pumpWidget(AetherApp(settings: AppSettings()));

    expect(find.text('Aether'), findsOneWidget);
    expect(find.text('基础框架已就绪'), findsOneWidget);
  });

  testWidgets('settings page can switch to dark theme', (tester) async {
    final settings = AppSettings();
    await tester.pumpWidget(AetherApp(settings: settings));

    await tester.tap(find.byTooltip('设置'));
    await tester.pumpAndSettle();

    expect(find.text('外观'), findsOneWidget);

    await tester.tap(find.text('深色'));
    await tester.pumpAndSettle();

    expect(settings.themeMode, ThemeMode.dark);
  });
}
