import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/task_actions_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_page.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';

class MockTasksRepository() extends Mock implements TasksRepository;

void main() {
  testWidgets('keeps the draft until the server accepts it', (tester) async {
    final repository = MockTasksRepository();
    const task = TaskDto(id: 1, title: 'Write tests');
    final pending = Completer<TaskDto>();
    when(repository.getTasks).thenAnswer((_) async => []);
    when(() => repository.addTask(task.title))
        .thenAnswer((_) => pending.future);

    await tester.pumpWidget(
      MaterialApp(
        home: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => TasksCubit(repository)..load()),
            BlocProvider(create: (_) => TaskActionsCubit(repository)),
          ],
          child: const TasksPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    await tester.enterText(field, task.title);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(tester.widget<TextField>(field).enabled, isFalse);

    pending.completeError(http.ClientException('Offline'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save the change.'), findsOneWidget);
    expect(tester.widget<TextField>(field).controller!.text, task.title);

    when(() => repository.addTask(task.title)).thenAnswer((_) async => task);
    when(repository.getTasks).thenAnswer((_) async => [task]);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    expect(find.widgetWithText(CheckboxListTile, task.title), findsOneWidget);
  });
}
