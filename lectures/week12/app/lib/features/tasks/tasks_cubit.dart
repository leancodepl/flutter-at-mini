import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';
import 'package:tasks_app/features/tasks/tasks_state.dart';

class TasksCubit(final TasksRepository _repository) extends Cubit<TasksState> {
  this : super(const TasksStateLoading());

  int _lastRequest = 0;

  Future<void> load() async {
    emit(const TasksStateLoading());
    await refresh();
  }

  Future<void> refresh() async {
    final request = ++_lastRequest;
    TasksState result;
    try {
      result = TasksStateLoaded(await _repository.getTasks());
    } catch (err) {
      result = TasksStateError(err);
    }

    if (isClosed || request != _lastRequest) {
      return;
    }
    emit(result);
  }
}
