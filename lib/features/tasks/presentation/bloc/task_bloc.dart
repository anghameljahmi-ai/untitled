import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/features/tasks/domain/entities/task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<Task> tasks = [];

  TaskBloc() : super(TaskInitial()) {
    on<LoadTask>((event, emit) async {
      emit(TaskLoading());

      try {
        emit(TaskLoaded(List<Task>.from(tasks)));
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });

    on<AddTask>((event, emit) {
      print('AddTask triggered with: ${event.title}');
      if (event.title.trim().isEmpty) {
        emit(TaskError('Task title is required'));
        return;
      }

      tasks.add(
        Task(
          id: DateTime.now().microsecondsSinceEpoch,
          title: event.title.trim(),
          isCompleted: false,
        ),
      );

      emit(TaskLoaded(List<Task>.from(tasks)));
    });

    on<DeleteTask>((event, emit) {
      tasks.removeAt(event.index);

      emit(TaskLoaded(List<Task>.from(tasks)));
    });
  }
}