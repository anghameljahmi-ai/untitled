import 'package:untitled/features/tasks/domain/entities/task.dart';

abstract class TaskRepository{
  Future<List<Task>>getTask();
  Future<void>addTask(Task task);
  Future<void>deleteTask(int id);
}