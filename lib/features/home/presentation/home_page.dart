import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/data/app_repository.dart';
import '../../../core/data/models.dart';
import '../../../core/router/app_routes.dart';
import '../../../shared/utils/relative_time.dart';
import '../../../shared/widgets/aether_header.dart';
import '../../../shared/widgets/dot_matrix_title.dart';
import '../../../shared/utils/shell_layout.dart';
import '../../../shared/widgets/glass_panel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppRepositoryScope.of(context);
    final now = DateTime.now();

    return ListenableBuilder(
      listenable: repository,
      builder: (context, _) {
        final imageNote = repository.featuredImageNote;

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AetherHeader(
                trailing: const Icon(Icons.add, color: Colors.white, size: 22),
                onTrailingTap: () => _showAddTodoDialog(context),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                ShellLayout.scrollBottomPadding(context),
              ),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildListDelegate.fixed([
                  _NewPlanCard(
                    todos: repository.plannerTodos,
                    onToggle: repository.toggleTodo,
                  ),
                  _ImageNoteCard(
                    title: imageNote?.body ?? '图片便签',
                    subtitle: imageNote == null
                        ? '暂无'
                        : formatRelativeTimeZh(imageNote.createdAt, now),
                    asset: imageNote?.imageAsset ??
                        'assets/images/mountain_cover.png',
                  ),
                  _SummaryGlassCard(
                    title: 'ARCHIVE',
                    icon: Icons.menu_book_outlined,
                    headline: '${repository.archiveNoteCount} 条记录',
                    subtitle: '归档摘要',
                    onTap: () => context.go(AppRoutes.notes),
                  ),
                  const _VaultCard(),
                ]),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showAddTodoDialog(BuildContext context) async {
    final title = await showDialog<String>(
      context: context,
      builder: (context) => const _AddTodoDialog(),
    );
    if (title == null || title.trim().isEmpty || !context.mounted) {
      return;
    }
    AppRepositoryScope.of(context).addTodo(title);
  }
}

class _AddTodoDialog extends StatefulWidget {
  const _AddTodoDialog();

  @override
  State<_AddTodoDialog> createState() => _AddTodoDialogState();
}

class _AddTodoDialogState extends State<_AddTodoDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('新待办'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(hintText: '要做的事'),
        onSubmitted: (value) => Navigator.pop(context, value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('添加'),
        ),
      ],
    );
  }
}

class _NewPlanCard extends StatelessWidget {
  const _NewPlanCard({
    required this.todos,
    required this.onToggle,
  });

  final List<TodoItem> todos;
  final void Function(String id) onToggle;

  @override
  Widget build(BuildContext context) {
    final visible = todos;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2C30),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x44000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DotMatrixTitle('NEW PLAN', fontSize: 12),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              primary: false,
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              itemCount: visible.length,
              separatorBuilder: (context, index) => const SizedBox(height: 2),
              itemBuilder: (context, index) {
                final item = visible[index];
                return InkWell(
                  onTap: () => onToggle(item.id),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        _RoundCheck(done: item.done),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              decoration:
                                  item.done ? TextDecoration.lineThrough : null,
                              decorationColor: Colors.white54,
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundCheck extends StatelessWidget {
  const _RoundCheck({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? const Color(0xFF8B7CFF) : Colors.transparent,
        border: Border.all(
          color: done ? const Color(0xFF8B7CFF) : Colors.white70,
          width: 1.5,
        ),
      ),
      child: done
          ? const Icon(Icons.check, size: 14, color: Colors.white)
          : null,
    );
  }
}

class _ImageNoteCard extends StatelessWidget {
  const _ImageNoteCard({
    required this.title,
    required this.subtitle,
    required this.asset,
  });

  final String title;
  final String subtitle;
  final String asset;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            asset,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF5B8CB5), Color(0xFF2F4F65)],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xCC000000), Colors.transparent],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryGlassCard extends StatelessWidget {
  const _SummaryGlassCard({
    required this.title,
    required this.icon,
    required this.headline,
    required this.subtitle,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final String headline;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: GlassPanel(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  DotMatrixTitle(title, fontSize: 12),
                  const Spacer(),
                  _IconBadge(icon: icon),
                ],
              ),
              const Spacer(),
              Text(
                headline,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VaultCard extends StatelessWidget {
  const _VaultCard();

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              DotMatrixTitle('VAULT', fontSize: 12),
              Spacer(),
              _IconBadge(icon: Icons.shield_outlined),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '密码与密钥保管、2FA 恢复码等敏感内容将在此安全收纳。',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '即将推出',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.45),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Icon(icon, size: 18, color: Colors.white70),
    );
  }
}