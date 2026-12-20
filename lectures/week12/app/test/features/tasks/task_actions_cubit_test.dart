import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/task_actions_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';

class MockTasksRepository() extends Mock implements TasksRepository;

void main() {
  late TasksRepository repository;

  setUp(() {
    repository = MockTasksRepository();
  });

  const created = TaskDto(id: 4, title: 'Write tests');

  blocTest<TaskActionsCubit, TaskActionsState>(
    'addTask ends in success when the server accepts the task',
    build: () {
      when(() => repository.addTask('Write tests'))
          .thenAnswer((_) async => created);
      return TaskActionsCubit(repository);
    },
    act: (cubit) => cubit.addTask('Write tests'),
    expect: () => [TaskActionsState.loading, TaskActionsState.success],
  );

  blocTest<TaskActionsCubit, TaskActionsState>(
    'completeTask ends in error when the request fails',
    build: () {
      when(() => repository.completeTask(99))
          .thenThrow(http.ClientException('Connection refused'));
      return TaskActionsCubit(repository);
    },
    act: (cubit) => cubit.completeTask(99),
    expect: () => [TaskActionsState.loading, TaskActionsState.error],
  );

  blocTest<TaskActionsCubit, TaskActionsState>(
    'ignores a second action while the first one is running',
    build: () => TaskActionsCubit(repository),
    act: (cubit) async {
      final firstResponse = Completer<TaskDto>();
      when(() => repository.addTask('First'))
          .thenAnswer((_) => firstResponse.future);

      final first = cubit.addTask('First');
      await cubit.addTask('Second');
      firstResponse.complete(created);
      await first;
    },
    expect: () => [TaskActionsState.loading, TaskActionsState.success],
    verify: (_) => verifyNever(() => repository.addTask('Second')),
  );
}
