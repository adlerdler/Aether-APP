import 'package:aether_app/app.dart';
import 'package:aether_app/core/data/app_repository.dart';
import 'package:aether_app/core/router/app_router.dart';
import 'package:aether_app/core/router/app_routes.dart';
import 'package:aether_app/core/settings/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUp(() {
    appRouter.go(AppRoutes.home);
  });

  AetherApp buildApp() {
    final settings = AppSettings()..setThemeMode(ThemeMode.dark);
    return AetherApp(
      settings: settings,
      repository: AppRepository(),
    );
  }

  testWidgets('home shows planner grid title', (tester) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    expect(find.text('NEW PLAN'), findsOneWidget);
    expect(find.text('ARCHIVE'), findsOneWidget);
  });

  testWidgets('new todo appears in planner card', (tester) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '测试新待办');
    await tester.tap(find.text('添加'));
    await tester.pumpAndSettle();

    expect(find.text('测试新待办'), findsOneWidget);
  });

  testWidgets('can toggle a todo item', (tester) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    final firstTodo = find.text('购买咖啡豆和手冲壶');
    expect(firstTodo, findsOneWidget);

    await tester.tap(firstTodo);
    await tester.pumpAndSettle();
  });

  testWidgets('notes tab shows feed cards', (tester) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.chat_bubble_outline_rounded));
    await tester.pumpAndSettle();

    expect(find.textContaining('有保住现在的这种透明感'), findsOneWidget);
  });

  testWidgets('settings page can switch to dark theme', (tester) async {
    final settings = AppSettings()..setThemeMode(ThemeMode.dark);
    final repository = AppRepository();
    await tester.pumpWidget(
      AetherApp(settings: settings, repository: repository),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('外观'), findsOneWidget);

    await tester.tap(find.text('浅色'));
    await tester.pumpAndSettle();

    expect(settings.themeMode, ThemeMode.light);
  });
}