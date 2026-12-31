class Task {


  final int? id;
  final String title;
  final bool isCompleted;
  const Task({
    this.id,
  required this.title,
  this.isCompleted = false,
});
}