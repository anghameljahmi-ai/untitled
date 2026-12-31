import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/tasks/presentation/pages/tasks_page.dart';
import 'package:untitled/tasck_screen.dart';
void main() {

  testWidgets('Add task test', (tester) async {
     //

    await tester.pumpWidget(
    const MaterialApp(
    home: TasksScreen(),
    ),
    );
     //

    expect(
    find.text('Task Management'),
    findsOneWidget,
    );    //

    await tester.enterText(
    find.byKey(const Key('task_input')),
    'Learn Flutter',
    );   //

    await tester.tap(
    find.byKey(const Key('add_button')),
    );

    await tester.pump();   //

    expect(
    find.text('Learn Flutter'),
    findsOneWidget,
    );

  });
}
