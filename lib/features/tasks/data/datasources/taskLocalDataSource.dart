import '../../domain/entities/task.dart';

abstract class Tasklocaldatasource{

  Future<List<Task>>getTask();
  Future<void>addTask(Task task);
  Future<void>deleteTask(int id);
}
class TasklocaldatasourceImpl implements Tasklocaldatasource{
  final List<Task> tasks=[];
  @override
  Future<void> addTask(Task task) async {
    tasks.add(task);
  }

  @override
  Future<void> deleteTask(int id)async {
    tasks.removeWhere((task)=>task.id==id);
  }

  @override
  Future<List<Task>> getTask() async{
    return await tasks;
  }


}