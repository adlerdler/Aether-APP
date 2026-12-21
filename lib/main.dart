import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/settings/app_settings.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(AetherApp(settings: AppSettings()));
}
