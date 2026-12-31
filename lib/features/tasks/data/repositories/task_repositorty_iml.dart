import 'package:untitled/features/tasks/domain/entities/task.dart';
import 'package:untitled/features/tasks/domain/respoitories/task_repository.dart';

import '../datasources/taskLocalDataSource.dart';

class TaskRepositoryImpl implements TaskRepository{
  final TasklocaldatasourceImpl localdatasource;
  TaskRepositoryImpl(this.localdatasource);
  @override
  Future<void> addTask(Task task) async{
    final model=Task(
      id: task.id,
      title: task.title,
      isCompleted: task.isCompleted,
    );
     localdatasource.addTask(model);

  }

  @override
  Future<void> deleteTask(int id)async {

     localdatasource.deleteTask(id);


  }

  @override
  Future<List<Task>> getTask() {
    return localdatasource.getTask();


  }


}