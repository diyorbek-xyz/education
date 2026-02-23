import 'package:education/features/tasks/domain/entities/task_entity.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'task_model.g.dart';

@JsonSerializable(createJsonSchema: true)
@HiveType(typeId: 0)
class TaskModel extends TaskEntity {
  @HiveField(0)
  get id => super.id;

  @HiveField(1)
  get title => super.title;

  @HiveField(2)
  @JsonKey(required: false)
  get description => super.description;

  @HiveField(3)
  get completed => super.completed;

  @HiveField(4)
  get created => super.created;

  @HiveField(5)
  get updated => super.updated;

  const TaskModel({
    super.description,
    required super.id,
    required super.title,
    required super.completed,
    required super.created,
    required super.updated,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);
  Map<String, dynamic> toJson() => _$TaskModelToJson(this);

  static const jsonSchema = _$TaskModelJsonSchema;
}
