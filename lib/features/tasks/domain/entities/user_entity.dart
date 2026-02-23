import 'package:education/features/tasks/data/models/user/user_model.dart';
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String firstName;
  final String? lastName;
  final String username;
  final String? bio;
  final UserRole role;
  final String? avatar;
  final DateTime created;
  final DateTime updated;
  final DateTime? deleted;

  const UserEntity({
    this.lastName,
    this.bio,
    this.avatar,
    this.deleted,
    required this.created,
    required this.firstName,
    required this.id,
    required this.role,
    required this.updated,
    required this.username,
  });

  @override
  List<Object?> get props => [id, firstName, lastName, username, bio, role, avatar, created, updated, deleted];
}
