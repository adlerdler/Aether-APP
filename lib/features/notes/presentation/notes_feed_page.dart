import 'package:material_ui/material_ui.dart';

import '../../../core/data/app_repository.dart';
import '../../../shared/utils/relative_time.dart';
import '../../../shared/utils/shell_layout.dart';
import '../../../shared/widgets/aether_header.dart';
import '../../../shared/widgets/glass_panel.dart';

class NotesFeedPage extends StatelessWidget {
  const NotesFeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppRepositoryScope.of(context);
    final now = DateTime.now();

    return ListenableBuilder(
      listenable: repository,
      builder: (context, _) {
        final notes = repository.feedNotes;

        return CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: AetherHeader()),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                ShellLayout.scrollBottomPadding(context),
              ),
              sliver: SliverList.separated(
                itemCount: notes.length,
                separatorBuilder: (context, index) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final note = notes[index];
                  return _NoteCard(
                    author: note.author,
                    timeLabel: formatRelativeTimeZh(note.createdAt, now),
                    body: note.body,
                    resonance: note.resonance,
                    replies: note.replies,
                    resonated: repository.isNoteResonated(note.id),
                    onResonanceTap: () =>
                        repository.toggleNoteResonance(note.id),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({
    required this.author,
    required this.timeLabel,
    required this.body,
    required this.resonance,
    required this.replies,
    required this.resonated,
    required this.onResonanceTap,
  });

  final String author;
  final String timeLabel;
  final String body;
  final int resonance;
  final int replies;
  final bool resonated;
  final VoidCallback onResonanceTap;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      tint: const Color(0x441E2128),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                child: Text(
                  author.isNotEmpty ? author.characters.first : '?',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      author,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      timeLabel,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            '「$body」',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              height: 1.55,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              InkWell(
                onTap: onResonanceTap,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Row(
                    children: [
                      Icon(
                        resonated ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: Colors.purple.shade200,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$resonance',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Row(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 17,
                    color: Colors.white.withValues(alpha: 0.55),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$replies',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}