import 'package:education/features/tasks/domain/entities/user_entity.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
enum UserRole {
  @HiveField(0)
  admin,
  @HiveField(1)
  user;

  factory UserRole.fromString(String string) {
    switch (string) {
      case "ADMIN":
        return UserRole.admin;
      case "USER":
        return UserRole.user;
      default:
        return UserRole.user;
    }
  }
}

@JsonSerializable(createJsonSchema: true)
@HiveType(typeId: 2)
class UserModel extends UserEntity {
  @HiveField(0)
  get id => super.id;
  @HiveField(1)
  get firstName => super.firstName;
  @HiveField(2)
  get lastName => super.lastName;
  @HiveField(3)
  get username => super.username;
  @HiveField(4)
  get bio => super.bio;
  @HiveField(5)
  get role => super.role;
  @HiveField(6)
  get avatar => super.avatar;
  @HiveField(7)
  get created => super.created;
  @HiveField(8)
  get updated => super.updated;
  @HiveField(9)
  get deleted => super.deleted;

  const UserModel({
    super.lastName,
    super.bio,
    super.avatar,
    super.deleted,
    required super.created,
    required super.firstName,
    required super.id,
    required super.role,
    required super.updated,
    required super.username,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  static const jsonSchema = _$UserModelJsonSchema;
}
