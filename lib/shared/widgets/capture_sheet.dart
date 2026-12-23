import 'package:material_ui/material_ui.dart';

import '../../core/data/app_repository.dart';
import 'glass_panel.dart';

Future<void> showCaptureSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      return const _CaptureSheet();
    },
  );
}

class _CaptureSheet extends StatefulWidget {
  const _CaptureSheet();

  @override
  State<_CaptureSheet> createState() => _CaptureSheetState();
}

class _CaptureSheetState extends State<_CaptureSheet> {
  final _controller = TextEditingController();
  var _isNote = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    final repository = AppRepositoryScope.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottom),
      child: GlassPanel(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            Text(
              '快速捕获',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('笔记')),
                ButtonSegment(value: false, label: Text('待办')),
              ],
              selected: {_isNote},
              onSelectionChanged: (value) {
                setState(() => _isNote = value.first);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              autofocus: true,
              maxLines: _isNote ? 4 : 1,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: _isNote ? '写下此刻的想法…' : '新的待办事项',
                hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.45)),
                filled: true,
                fillColor: const Color(0xFF2A2D32),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  if (_isNote) {
                    repository.addNote(_controller.text);
                  } else {
                    repository.addTodo(_controller.text);
                  }
                  Navigator.of(context).pop();
                },
                child: const Text('保存'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}