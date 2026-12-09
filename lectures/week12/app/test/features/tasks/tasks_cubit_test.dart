import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:tasks_app/features/tasks/tasks_cubit.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';
import 'package:tasks_app/features/tasks/tasks_state.dart';

class MockTasksRepository() extends Mock implements TasksRepository;

void main() {
  late TasksRepository repository;

  setUp(() {
    repository = MockTasksRepository();
  });

  const todo = (id: 1, title: 'Open Swagger UI', completedAt: null);
  final done = (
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
    'completeTask shows the list the server returns afterwards',
    build: () {
      when(() => repository.completeTask(1)).thenAnswer((_) async => done);
      when(() => repository.getTasks()).thenAnswer((_) async => [done]);
      return TasksCubit(repository);
    },
    act: (cubit) => cubit.completeTask(1),
    expect: () => [
      isA<TasksStateLoaded>().having((state) => state.tasks, 'tasks', [done]),
    ],
    verify: (_) => verifyInOrder([
      () => repository.completeTask(1),
      () => repository.getTasks(),
    ]),
  );
}
