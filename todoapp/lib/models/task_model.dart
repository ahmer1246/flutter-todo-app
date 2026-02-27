class Task {
  String id;
  String title;
  bool isCompleted;
  DateTime time;

  Task({
    required this.id,
    required this.title,
     this.isCompleted = false,
    required this.time,
  });
}
