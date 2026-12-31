import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/battery_screen.dart';
import 'package:untitled/features/tasks/data/datasources/taskLocalDataSource.dart';
import 'package:untitled/features/tasks/data/repositories/task_repositorty_iml.dart';
import 'package:untitled/features/tasks/domain/respoitories/task_repository.dart';
import 'package:untitled/features/tasks/domain/usecases/add_task.dart';
import 'package:untitled/features/tasks/domain/usecases/delete_task.dart';
import 'package:untitled/features/tasks/domain/usecases/getTask.dart';
import 'package:untitled/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:untitled/features/tasks/presentation/bloc/task_cubit.dart';
import 'package:untitled/tasck_screen.dart';

import 'features/tasks/presentation/pages/animation_demo.dart';
import 'features/tasks/presentation/pages/tasks_page.dart';
import 'firebase_options.dart';
// import 'features/tasks/domain/entities/task.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await
  Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final localDataSource = TasklocaldatasourceImpl();
  final TaskRepository repository = TaskRepositoryImpl(localDataSource);
  final getTasks = GetTask(repository);
  final addTask = AddTask(repository);
  final deleteTask = DeleteTask(repository);

  runApp(MyApp(
    addTask: addTask,
    getTask: getTasks,
    deleteTask: deleteTask,
  ));
//   const task = Task(
//     id: 1,
//     title: "Learn Clean Archtecture",
//     isCmpleted: false,
//   );
//
//   print(task.id);
//   print(task.title);
//   print(task.isCmpleted);
}

class MyApp extends StatelessWidget {
  final GetTask getTask;
  final AddTask addTask;
  final DeleteTask deleteTask;
  const MyApp(
      {super.key,
      required this.getTask,
      required this.addTask,
      required this.deleteTask});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => TaskBloc(),
         child: const BatteryScreen(),
         // TasksScreen(),
         // child:  AnimationDemo(),
        // child: const TaskScreen(),

      ),
    );
  }
}
