import 'package:flutter_test/flutter_test.dart';

import 'task_services.dart';

void main(){

  group('Task Service Tests', () {
    final service = TaskServices();
    test('Valid task title', () {
      expect(
        service.isValidTask('Learn Flutter'),
        false
          );
          }
      );
    });
  }
