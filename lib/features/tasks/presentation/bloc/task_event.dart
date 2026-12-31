abstract class TaskEvent{}

class LoadTask extends TaskEvent{}
class AddTask extends TaskEvent{
  final String title;
  AddTask(this.title);
}
class DeleteTask extends TaskEvent{
  final int index;
  DeleteTask(this.index);
}
