import 'package:material_ui/material_ui.dart';

import 'core/data/app_repository.dart';
import 'core/router/app_router.dart';
import 'core/settings/app_settings.dart';
import 'core/theme/app_theme.dart';

class AetherApp extends StatelessWidget {
  const AetherApp({
    super.key,
    required this.settings,
    required this.repository,
  });

  final AppSettings settings;
  final AppRepository repository;

  @override
  Widget build(BuildContext context) {
    return AppRepositoryScope(
      repository: repository,
      child: AppSettingsScope(
        settings: settings,
        child: ListenableBuilder(
          listenable: settings,
          builder: (context, _) {
            return MaterialApp.router(
              title: 'Aether',
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: settings.themeMode,
              routerConfig: appRouter,
            );
          },
        ),
      ),
    );
  }
}