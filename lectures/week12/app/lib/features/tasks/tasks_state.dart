import 'package:tasks_app/features/tasks/task.dart';

sealed class const TasksState();

class const TasksStateLoading() extends TasksState;

class const TasksStateLoaded(final List<Task> tasks) extends TasksState;

class const TasksStateError(final Object error) extends TasksState;
