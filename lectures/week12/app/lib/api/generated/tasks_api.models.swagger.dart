// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

import 'dart:convert';

part 'tasks_api.models.swagger.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateTaskRequest {
  const CreateTaskRequest({required this.title});

  factory CreateTaskRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskRequestFromJson(json);

  static const toJsonFactory = _$CreateTaskRequestToJson;
  Map<String, dynamic> toJson() => _$CreateTaskRequestToJson(this);

  @JsonKey(name: 'title')
  final String title;
  static const fromJsonFactory = _$CreateTaskRequestFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateTaskRequest &&
            (identical(other.title, title) ||
                const DeepCollectionEquality().equals(other.title, title)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(title) ^ runtimeType.hashCode;
}

extension $CreateTaskRequestExtension on CreateTaskRequest {
  CreateTaskRequest copyWith({String? title}) {
    return CreateTaskRequest(title: title ?? this.title);
  }

  CreateTaskRequest copyWithWrapped({Wrapped<String>? title}) {
    return CreateTaskRequest(title: (title != null ? title.value : this.title));
  }
}

@JsonSerializable(explicitToJson: true)
class TaskDto {
  const TaskDto({required this.id, required this.title, this.completedAt});

  factory TaskDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDtoFromJson(json);

  static const toJsonFactory = _$TaskDtoToJson;
  Map<String, dynamic> toJson() => _$TaskDtoToJson(this);

  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'title')
  final String title;
  @JsonKey(name: 'completedAt')
  final DateTime? completedAt;
  static const fromJsonFactory = _$TaskDtoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TaskDto &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.title, title) ||
                const DeepCollectionEquality().equals(other.title, title)) &&
            (identical(other.completedAt, completedAt) ||
                const DeepCollectionEquality().equals(
                  other.completedAt,
                  completedAt,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(title) ^
      const DeepCollectionEquality().hash(completedAt) ^
      runtimeType.hashCode;
}

extension $TaskDtoExtension on TaskDto {
  TaskDto copyWith({int? id, String? title, DateTime? completedAt}) {
    return TaskDto(
      id: id ?? this.id,
      title: title ?? this.title,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  TaskDto copyWithWrapped({
    Wrapped<int>? id,
    Wrapped<String>? title,
    Wrapped<DateTime?>? completedAt,
  }) {
    return TaskDto(
      id: (id != null ? id.value : this.id),
      title: (title != null ? title.value : this.title),
      completedAt: (completedAt != null ? completedAt.value : this.completedAt),
    );
  }
}

// ignore: unused_element
String? _dateToJson(DateTime? date) {
  if (date == null) {
    return null;
  }

  final year = date.year.toString();
  final month = date.month < 10 ? '0${date.month}' : date.month.toString();
  final day = date.day < 10 ? '0${date.day}' : date.day.toString();

  return '$year-$month-$day';
}

class Wrapped<T> {
  final T value;
  const Wrapped.value(this.value);
}
