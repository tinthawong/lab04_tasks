class Task {
  final String title;
  final String note;
  final bool done;

  const Task({required this.title, this.note = '', this.done = false});

  Task copyWith({String? title, String? note, bool? done}) {
    return Task(
      title: title ?? this.title,
      note: note ?? this.note,
      done: done ?? this.done,
    );
  }

  @override
  String toString() => 'Task(title: $title, note: $note, done: $done)';
}
