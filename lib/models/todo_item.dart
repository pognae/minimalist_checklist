class TodoItem {
  TodoItem({
    required this.id,
    required this.title,
    this.done = false,
  });

  final String id;
  String title;
  bool done;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'done': done,
      };

  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
        id: json['id'] as String,
        title: json['title'] as String,
        done: json['done'] as bool? ?? false,
      );
}
