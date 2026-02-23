import 'package:education/features/tasks/data/models/user/user_model.dart';
import 'package:hive_ce/hive_ce.dart';

abstract class UsersLocalService {
  Future<void> cacheUsers(List<UserModel> users);
  Future<List<UserModel>> getCachedUsers();
  Future<void> clearCachedUsers();
}

class UsersLocalServiceImpl implements UsersLocalService {
  static const String _boxName = "users_box";
  Future<Box<UserModel>> openBox() async {
    return await Hive.openBox(_boxName);
  }

  @override
  Future<void> cacheUsers(List<UserModel> users) async {
    final box = await openBox();
    await box.clear();
    await box.addAll(users);
  }

  @override
  Future<void> clearCachedUsers() async {
    final box = await openBox();
    await box.clear();
  }

  @override
  Future<List<UserModel>> getCachedUsers() async {
    final box = await openBox();
    return box.values.toList();
  }
}
