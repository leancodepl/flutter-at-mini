// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'tasks_api.swagger.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$TasksApi extends TasksApi {
  _$TasksApi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = TasksApi;

  @override
  Future<Response<List<TaskDto>>> _listTasks({
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: '',
      operationId: 'listTasks',
      consumes: [],
      produces: [],
      security: [],
      tags: ["Tasks"],
      deprecated: false,
    ),
  }) {
    final Uri $url = Uri.parse('/tasks');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      tag: swaggerMetaData,
    );
    return client.send<List<TaskDto>, TaskDto>($request);
  }

  @override
  Future<Response<TaskDto>> _createTask({
    required CreateTaskRequest? body,
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: '',
      operationId: 'createTask',
      consumes: [],
      produces: [],
      security: [],
      tags: ["Tasks"],
      deprecated: false,
    ),
  }) {
    final Uri $url = Uri.parse('/tasks');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
      tag: swaggerMetaData,
    );
    return client.send<TaskDto, TaskDto>($request);
  }

  @override
  Future<Response<TaskDto>> _getTask({
    required int? id,
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: '',
      operationId: 'getTask',
      consumes: [],
      produces: [],
      security: [],
      tags: ["Tasks"],
      deprecated: false,
    ),
  }) {
    final Uri $url = Uri.parse('/tasks/${id}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      tag: swaggerMetaData,
    );
    return client.send<TaskDto, TaskDto>($request);
  }

  @override
  Future<Response<TaskDto>> _completeTask({
    required int? id,
    SwaggerMetaData swaggerMetaData = const SwaggerMetaData(
      description: '',
      summary: '',
      operationId: 'completeTask',
      consumes: [],
      produces: [],
      security: [],
      tags: ["Tasks"],
      deprecated: false,
    ),
  }) {
    final Uri $url = Uri.parse('/tasks/${id}/complete');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      tag: swaggerMetaData,
    );
    return client.send<TaskDto, TaskDto>($request);
  }
}
