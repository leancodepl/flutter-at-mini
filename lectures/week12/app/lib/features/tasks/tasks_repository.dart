import 'package:tasks_app/api/generated/tasks_api.swagger.dart';

class TasksRepository(final TasksApi _api) {
  Future<List<TaskDto>> getTasks() async {
    final response = await _api.listTasks();
    return response.bodyOrThrow;
  }

  Future<TaskDto> addTask(String title) async {
    final response = await _api.createTask(
      body: CreateTaskRequest(title: title),
    );
    return response.bodyOrThrow;
  }

  Future<TaskDto> completeTask(int id) async {
    final response = await _api.completeTask(id: id);
    return response.bodyOrThrow;
  }
}
