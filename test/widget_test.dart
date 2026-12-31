import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/tasks/domain/entities/task.dart';

void main(){
  group('Task Entity Tests',(){

    test('Should create Task with correct values',(){
      const task =Task(
        id:1,
        title:'learn flutter',



      );
      expect(task.id,1);
      expect(task.title,'learn flutter');
      expect(task.isCompleted, false);


    });

  }

  );
}