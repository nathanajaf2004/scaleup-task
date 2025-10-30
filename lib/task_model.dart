class Task {
  String id;
  String title;
  String subtitle;
  String status;

  Task({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    subtitle: json['subtitle'],
    status: json['status'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'status': status,
  };
}
