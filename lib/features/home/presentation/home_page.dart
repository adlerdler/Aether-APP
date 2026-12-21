import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aether'),
        actions: [
          IconButton(
            tooltip: '设置',
            onPressed: () => context.push(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('基础框架已就绪', style: textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            '从这里开始添加业务页面。路由、主题和设置已经接好。',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          const _FrameworkTile(
            icon: Icons.account_tree_outlined,
            title: '功能模块',
            subtitle: '新页面放到 lib/features/ 下，再在路由里注册。',
          ),
          const _FrameworkTile(
            icon: Icons.palette_outlined,
            title: '主题',
            subtitle: '浅色、深色和跟随系统可在设置页切换。',
          ),
          const _FrameworkTile(
            icon: Icons.route_outlined,
            title: '路由',
            subtitle: '当前使用 go_router，首页和设置页已经连通。',
          ),
        ],
      ),
    );
  }
}

class _FrameworkTile extends StatelessWidget {
  const _FrameworkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
