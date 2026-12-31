import 'package:untitled/features/tasks/domain/entities/task.dart';
import 'package:untitled/features/tasks/domain/respoitories/task_repository.dart';

// import '../respoitories/task_repository.dart';

class GetTask {
  final TaskRepository repository;
  GetTask(this.repository);
  Future<List<Task>>call()async{
    return await repository.getTask();
  }
}