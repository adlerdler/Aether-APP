class TodoItem {
  TodoItem({
    required this.id,
    required this.title,
    this.done = false,
  });

  final String id;
  final String title;
  final bool done;

  TodoItem copyWith({String? title, bool? done}) {
    return TodoItem(
      id: id,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }
}

class NoteItem {
  NoteItem({
    required this.id,
    required this.author,
    required this.body,
    required this.createdAt,
    this.resonance = 0,
    this.replies = 0,
    this.isImageNote = false,
    this.imageAsset,
  });

  final String id;
  final String author;
  final String body;
  final DateTime createdAt;
  final int resonance;
  final int replies;
  final bool isImageNote;
  final String? imageAsset;

  NoteItem copyWith({
    String? body,
    int? resonance,
    int? replies,
  }) {
    return NoteItem(
      id: id,
      author: author,
      body: body ?? this.body,
      createdAt: createdAt,
      resonance: resonance ?? this.resonance,
      replies: replies ?? this.replies,
      isImageNote: isImageNote,
      imageAsset: imageAsset,
    );
  }
}