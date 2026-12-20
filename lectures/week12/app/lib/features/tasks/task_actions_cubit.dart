import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';

class TaskActionsCubit(final TasksRepository _repository)
    extends Cubit<TaskActionsState> {
  this : super(TaskActionsState.initial);

  Future<void> addTask(String title) => _run(() => _repository.addTask(title));

  Future<void> completeTask(int id) => _run(() => _repository.completeTask(id));

  Future<void> _run(Future<void> Function() action) async {
    if (isClosed || state == TaskActionsState.loading) {
      return;
    }
    emit(TaskActionsState.loading);

    TaskActionsState result;
    try {
      await action();
      result = TaskActionsState.success;
    } catch (_) {
      result = TaskActionsState.error;
    }

    if (isClosed) {
      return;
    }
    emit(result);
  }
}

enum TaskActionsState() {
  initial,
  loading,
  success,
  error,
}
