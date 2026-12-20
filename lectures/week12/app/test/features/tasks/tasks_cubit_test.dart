import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/tasks_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';
import 'package:tasks_app/features/tasks/tasks_state.dart';

class MockTasksRepository() extends Mock implements TasksRepository;

void main() {
  late TasksRepository repository;

  setUp(() {
    repository = MockTasksRepository();
  });

  const todo = TaskDto(id: 1, title: 'Open Swagger UI');
  final done = TaskDto(
    id: 1,
    title: 'Open Swagger UI',
    completedAt: DateTime.utc(2026, 12, 14, 9, 41),
  );

  blocTest<TasksCubit, TasksState>(
    'load shows the tasks from the repository',
    build: () {
      when(() => repository.getTasks()).thenAnswer((_) async => [todo]);
      return TasksCubit(repository);
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<TasksStateLoading>(),
      isA<TasksStateLoaded>().having((state) => state.tasks, 'tasks', [todo]),
    ],
  );

  blocTest<TasksCubit, TasksState>(
    'load shows an error when the request fails',
    build: () {
      when(() => repository.getTasks())
          .thenThrow(http.ClientException('Connection refused'));
      return TasksCubit(repository);
    },
    act: (cubit) => cubit.load(),
    expect: () => [isA<TasksStateLoading>(), isA<TasksStateError>()],
  );

  blocTest<TasksCubit, TasksState>(
    'refresh replaces the list without going back to loading',
    build: () {
      when(() => repository.getTasks()).thenAnswer((_) async => [done]);
      return TasksCubit(repository);
    },
    seed: () => const TasksStateLoaded([todo]),
    act: (cubit) => cubit.refresh(),
    expect: () => [
      isA<TasksStateLoaded>().having((state) => state.tasks, 'tasks', [done]),
    ],
  );

  test('a late response cannot overwrite a newer list', () async {
    final cubit = TasksCubit(repository);
    addTearDown(cubit.close);
    final first = Completer<List<TaskDto>>();
    when(() => repository.getTasks()).thenAnswer((_) => first.future);
    final loading = cubit.load();

    when(() => repository.getTasks()).thenAnswer((_) async => [done]);
    await cubit.refresh();
    first.complete([todo]);
    await loading;

    expect((cubit.state as TasksStateLoaded).tasks, [done]);
  });
}
