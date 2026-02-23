import 'package:education/features/tasks/data/models/task/task_model.dart';
import 'package:hive_ce/hive_ce.dart';

abstract class TasksLocalService {
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<List<TaskModel>> getCachedTasks();
  Future<void> clearCachedTasks();
}

class TasksLocalServiceImpl implements TasksLocalService {
  static const String _boxName = "tasks_box";
  Future<Box<TaskModel>> openBox() async {
    return await Hive.openBox<TaskModel>(_boxName);
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    final box = await openBox();
    await box.clear();
    await box.addAll(tasks);
  }

  @override
  Future<void> clearCachedTasks() async {
    final box = await openBox();
    await box.clear();
  }

  @override
  Future<List<TaskModel>> getCachedTasks() async {
    final box = await openBox();
    return box.values.toList();
  }
}
