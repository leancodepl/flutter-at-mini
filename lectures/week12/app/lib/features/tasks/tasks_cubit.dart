import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';
import 'package:tasks_app/features/tasks/tasks_state.dart';

class TasksCubit(final TasksRepository _repository) extends Cubit<TasksState> {
  this : super(const TasksStateLoading());

  Future<void> load() async {
    emit(const TasksStateLoading());
    await _reload();
  }

  Future<void> addTask(String title) =>
      _reload(after: () => _repository.addTask(title));

  Future<void> completeTask(int id) =>
      _reload(after: () => _repository.completeTask(id));

  // The backend owns the list, so after every change we show its version.
  Future<void> _reload({Future<void> Function()? after}) async {
    try {
      await after?.call();
      emit(TasksStateLoaded(await _repository.getTasks()));
    } catch (err) {
      emit(TasksStateError(err));
    }
  }
}
