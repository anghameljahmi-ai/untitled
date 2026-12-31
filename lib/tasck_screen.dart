import 'package:flutter/material.dart';
import 'package:untitled/database/database.dart';
import 'package:untitled/features/tasks/presentation/pages/tasks_page.dart';
import 'package:untitled/features/tasks/presentation/pages/tasks_page.dart';
import 'package:untitled/features/tasks/presentation/pages/tasks_page.dart';

import 'features/tasks/presentation/pages/tasks_page.dart';
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {

final controller = TextEditingController();
final List<String> tasks = [];

void addTask() {
  if (controller.text.trim().isEmpty) {
    return;
  }
  setState(() {
    tasks.add(controller.text.trim());
    controller.clear();
  });
}
@override
void dispose() {
  controller.dispose();
  super.dispose();
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Task Management'),
    ),
    body: Column(
      children: [
        TextField(
          controller: controller,
          key: const Key('task_input'),
          decoration: const InputDecoration(
            hintText: 'Enter Task',
          ),
        ),

        ElevatedButton(
          key: const Key('add_button'),
          onPressed: addTask,
          child: const Text('Add Task'),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(tasks[index]),
              );
            },
          ),
        ),
      ],
    ),
  );
}
}