import 'package:untitled/features/tasks/domain/entities/task.dart';

import '../respoitories/task_repository.dart';

class AddTask{

  final TaskRepository repository;
  AddTask(this.repository);
  Future<void>call(Task task)async{
    return await repository.addTask(task);
  }
}