import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/task.dart';

class TasksRepository(final TasksApi _api) {
  Future<List<Task>> getTasks() async {
    final response = await _api.listTasks();
    return response.bodyOrThrow.map(_toTask).toList();
  }

  Future<Task> addTask(String title) async {
    final response = await _api.createTask(
      body: CreateTaskRequest(title: title),
    );
    return _toTask(response.bodyOrThrow);
  }

  Future<Task> completeTask(int id) async {
    final response = await _api.completeTask(id: id);
    return _toTask(response.bodyOrThrow);
  }
}

// The only code that reads TaskDto's fields. When the backend renames one,
// the compiler points here and the UI stays untouched.
Task _toTask(TaskDto dto) =>
    (id: dto.id, title: dto.title, completedAt: dto.completedAt);
