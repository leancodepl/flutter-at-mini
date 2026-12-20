import 'package:tasks_app/api/generated/tasks_api.swagger.dart';

sealed class const TasksState();

class const TasksStateLoading() extends TasksState;

class const TasksStateLoaded(final List<TaskDto> tasks) extends TasksState;

class const TasksStateError(final Object error) extends TasksState;
