import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/data/app_repository.dart';
import 'core/settings/app_settings.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = AppSettings()..setThemeMode(ThemeMode.dark);
  runApp(
    AetherApp(
      settings: settings,
      repository: AppRepository(),
    ),
  );
}