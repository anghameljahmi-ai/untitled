import 'package:untitled/features/tasks/domain/respoitories/task_repository.dart';

import '../respoitories/task_repository.dart';

class DeleteTask{
  final TaskRepository repository;
  DeleteTask(this.repository);
  Future<void>call(int id )async{
    return await repository.deleteTask( id);
  }
}