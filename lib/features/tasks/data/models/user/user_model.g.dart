// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final typeId = 2;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      lastName: fields[2] as String?,
      bio: fields[4] as String?,
      avatar: fields[6] as String?,
      deleted: fields[9] as DateTime?,
      created: fields[7] as DateTime,
      firstName: fields[1] as String,
      id: fields[0] as String,
      role: fields[5] as UserRole,
      updated: fields[8] as DateTime,
      username: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.firstName)
      ..writeByte(2)
      ..write(obj.lastName)
      ..writeByte(3)
      ..write(obj.username)
      ..writeByte(4)
      ..write(obj.bio)
      ..writeByte(5)
      ..write(obj.role)
      ..writeByte(6)
      ..write(obj.avatar)
      ..writeByte(7)
      ..write(obj.created)
      ..writeByte(8)
      ..write(obj.updated)
      ..writeByte(9)
      ..write(obj.deleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserRoleAdapter extends TypeAdapter<UserRole> {
  @override
  final typeId = 1;

  @override
  UserRole read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return UserRole.admin;
      case 1:
        return UserRole.user;
      default:
        return UserRole.admin;
    }
  }

  @override
  void write(BinaryWriter writer, UserRole obj) {
    switch (obj) {
      case UserRole.admin:
        writer.writeByte(0);
      case UserRole.user:
        writer.writeByte(1);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserRoleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  lastName: json['lastName'] as String?,
  bio: json['bio'] as String?,
  avatar: json['avatar'] as String?,
  deleted: json['deleted'] == null
      ? null
      : DateTime.parse(json['deleted'] as String),
  created: DateTime.parse(json['created'] as String),
  firstName: json['firstName'] as String,
  id: json['id'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  updated: DateTime.parse(json['updated'] as String),
  username: json['username'] as String,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'username': instance.username,
  'bio': instance.bio,
  'role': _$UserRoleEnumMap[instance.role]!,
  'avatar': instance.avatar,
  'created': instance.created.toIso8601String(),
  'updated': instance.updated.toIso8601String(),
  'deleted': instance.deleted?.toIso8601String(),
};

const _$UserModelJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'id': {'type': 'string'},
    'firstName': {'type': 'string'},
    'lastName': {'type': 'string'},
    'username': {'type': 'string'},
    'bio': {'type': 'string'},
    'role': {'type': 'object'},
    'avatar': {'type': 'string'},
    'created': {'type': 'string', 'format': 'date-time'},
    'updated': {'type': 'string', 'format': 'date-time'},
    'deleted': {'type': 'string', 'format': 'date-time'},
  },
  'required': ['id', 'firstName', 'username', 'role', 'created', 'updated'],
};

const _$UserRoleEnumMap = {UserRole.admin: 'admin', UserRole.user: 'user'};
