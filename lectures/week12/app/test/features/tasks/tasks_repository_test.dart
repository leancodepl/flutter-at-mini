import 'dart:convert';

import 'package:chopper/chopper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tasks_app/api/generated/tasks_api.swagger.dart';
import 'package:tasks_app/features/tasks/tasks_repository.dart';

void main() {
  late http.Request sentRequest;

  TasksRepository repositoryReturning(http.Response response) {
    final api = TasksApi.create(
      baseUrl: Uri.parse('http://localhost:5080'),
      httpClient: MockClient((request) async {
        sentRequest = request;
        return response;
      }),
    );
    return TasksRepository(api);
  }

  test('getTasks maps the JSON list to tasks', () async {
    final repository = repositoryReturning(
      http.Response(
        jsonEncode([
          {'id': 1, 'title': 'Open Swagger UI', 'isDone': true},
        ]),
        200,
      ),
    );

    final tasks = await repository.getTasks();

    expect(sentRequest.method, 'GET');
    expect(sentRequest.url.path, '/tasks');
    expect(tasks, [(id: 1, title: 'Open Swagger UI', isDone: true)]);
  });

  test('addTask sends the title and returns the created task', () async {
    final repository = repositoryReturning(
      http.Response(
        jsonEncode({'id': 4, 'title': 'Write tests', 'isDone': false}),
        201,
      ),
    );

    final task = await repository.addTask('Write tests');

    expect(sentRequest.method, 'POST');
    expect(sentRequest.url.path, '/tasks');
    expect(jsonDecode(sentRequest.body), {'title': 'Write tests'});
    expect(task, (id: 4, title: 'Write tests', isDone: false));
  });

  test('completeTask throws when the task does not exist', () async {
    final repository = repositoryReturning(http.Response('', 404));

    await expectLater(
      repository.completeTask(99),
      throwsA(isA<ChopperHttpException>()),
    );
    expect(sentRequest.url.path, '/tasks/99/complete');
  });
}
