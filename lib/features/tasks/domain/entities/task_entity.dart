import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {
  final String id;
  final String title;
  final String? description;
  final bool completed;
  final DateTime created;
  final DateTime updated;
  const TaskEntity({
    this.description,
    required this.id,
    required this.title,
    required this.completed,
    required this.created,
    required this.updated,
  });

  @override
  List<Object?> get props => [id, title, description, completed, updated, created];
}
