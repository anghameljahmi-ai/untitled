import 'package:untitled/features/tasks/domain/usecases/add_task.dart';
import 'package:untitled/features/tasks/domain/usecases/delete_task.dart';
import 'package:untitled/features/tasks/domain/usecases/getTask.dart';
import 'package:untitled/features/tasks/presentation/bloc/task_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskCubit extends Cubit<TaskState>{
  final GetTask getTasks;
  final AddTask addTask;
  final DeleteTask deleteTask;

  TaskCubit({
    required this.getTasks,
    required this.addTask,
    required this.deleteTask,
}): super(TaskInitial());

  Future<void>loadTasks()async{
    try{
      emit(TaskLoading());

      final tasks = await getTasks();

      emit(TaskLoaded(tasks));

    }catch(e){
      emit(TaskError(e.toString()));

    }
  }


}