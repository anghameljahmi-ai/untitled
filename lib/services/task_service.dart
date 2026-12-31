

import 'package:cloud_firestore/cloud_firestore.dart';

class TaskService {
  final db = FirebaseFirestore.instance;


  Future<void> addTask(String title) async {

    await db.collection('tasks').add({

      'title': title,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),

    });
  }
Future<void> addTasks(String title) async {

await db.collection('tasks').add({

'title': title,
'isCompleted': false,
'createdAt': FieldValue.serverTimestamp(),
});

}
  Future<void> getTasks() async {
    final snapshot =
    await db.collection('tasks').get();

    for (var document in snapshot.docs) {

      print(document.data());

    }
  }
Stream<QuerySnapshot<Map<String, dynamic>>> watchTasks() {

return FirebaseFirestore.instance
.collection('tasks')
.snapshots();
}
}