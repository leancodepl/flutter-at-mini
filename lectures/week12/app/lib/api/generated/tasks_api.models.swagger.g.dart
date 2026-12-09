// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tasks_api.models.swagger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTaskRequest _$CreateTaskRequestFromJson(Map<String, dynamic> json) =>
    CreateTaskRequest(title: json['title'] as String);

Map<String, dynamic> _$CreateTaskRequestToJson(CreateTaskRequest instance) =>
    <String, dynamic>{'title': instance.title};

TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => TaskDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  isDone: json['isDone'] as bool,
);

Map<String, dynamic> _$TaskDtoToJson(TaskDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'isDone': instance.isDone,
};
