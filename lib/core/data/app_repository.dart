import 'package:material_ui/material_ui.dart';

import 'models.dart';

class AppRepository extends ChangeNotifier {
  AppRepository() {
    _seedData();
  }

  final List<TodoItem> _todos = [];
  final List<NoteItem> _notes = [];
  final Set<String> _resonatedNoteIds = {};

  static const profileName = 'Elena Ray';
  static const profileEmail = 'ELENA.RAY@AETHER.APP';
  static const profileBio = '在微光消逝之前，收集每寸时空中的生命碎片。';

  List<TodoItem> get todos => List.unmodifiable(_todos);
  List<NoteItem> get notes => List.unmodifiable(_notes);

  List<TodoItem> get plannerTodos {
    final pending = <TodoItem>[];
    final done = <TodoItem>[];
    for (final item in _todos) {
      (item.done ? done : pending).add(item);
    }
    return [...pending, ...done].take(3).toList();
  }

  List<NoteItem> get feedNotes =>
      _notes.where((note) => !note.isImageNote).toList(growable: false);

  int get captureCount => _notes.length;
  int get archiveNoteCount => feedNotes.length;
  int get resonanceScore => _notes.fold(0, (sum, n) => sum + n.resonance);

  bool isNoteResonated(String id) => _resonatedNoteIds.contains(id);

  NoteItem? get featuredImageNote {
    for (final note in _notes) {
      if (note.isImageNote) {
        return note;
      }
    }
    return null;
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((item) => item.id == id);
    if (index == -1) {
      return;
    }
    final item = _todos[index];
    _todos[index] = item.copyWith(done: !item.done);
    notifyListeners();
  }

  void addTodo(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      return;
    }
    _todos.insert(
      0,
      TodoItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: trimmed,
      ),
    );
    notifyListeners();
  }

  void addNote(String body, {bool isImageNote = false, String? imageAsset}) {
    final trimmed = body.trim();
    if (trimmed.isEmpty && !isImageNote) {
      return;
    }
    _notes.insert(
      0,
      NoteItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        author: profileName,
        body: trimmed.isEmpty ? '图片便签' : trimmed,
        createdAt: DateTime.now(),
        resonance: 12,
        replies: 0,
        isImageNote: isImageNote,
        imageAsset: imageAsset,
      ),
    );
    notifyListeners();
  }

  void toggleNoteResonance(String id) {
    final index = _notes.indexWhere((item) => item.id == id);
    if (index == -1) {
      return;
    }
    final item = _notes[index];
    if (_resonatedNoteIds.contains(id)) {
      _resonatedNoteIds.remove(id);
      _notes[index] = item.copyWith(resonance: item.resonance - 1);
    } else {
      _resonatedNoteIds.add(id);
      _notes[index] = item.copyWith(resonance: item.resonance + 1);
    }
    notifyListeners();
  }

  void _seedData() {
    _todos.addAll([
      TodoItem(id: '1', title: '购买咖啡豆和手冲壶', done: true),
      TodoItem(id: '2', title: '回复设计反馈邮件'),
      TodoItem(id: '3', title: '整理本周笔记归档'),
    ]);

    _notes.addAll([
      NoteItem(
        id: 'n1',
        author: '黄敏彦',
        body: '有保住现在的这种透明感，真的很棒。光落在玻璃边缘的时候，会比照片里更柔软。',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        resonance: 24,
        replies: 15,
      ),
      NoteItem(
        id: 'n2',
        author: profileName,
        body: '今天在河边坐了很久，风把想法吹得很干净。',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        resonance: 16,
        replies: 6,
      ),
      NoteItem(
        id: 'n3',
        author: profileName,
        body: '图片便签',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        resonance: 8,
        replies: 2,
        isImageNote: true,
        imageAsset: 'assets/images/mountain_cover.png',
      ),
    ]);
  }
}

class AppRepositoryScope extends InheritedNotifier<AppRepository> {
  const AppRepositoryScope({
    super.key,
    required AppRepository repository,
    required super.child,
  }) : super(notifier: repository);

  static AppRepository of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppRepositoryScope>();
    assert(scope != null, 'AppRepositoryScope is missing from the widget tree.');
    return scope!.notifier!;
  }
}