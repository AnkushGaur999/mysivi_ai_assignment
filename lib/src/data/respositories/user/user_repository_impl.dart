import 'package:mysivi_ai/src/core/storage/app_database.dart';
import 'package:mysivi_ai/src/data/models/user_model.dart';
import 'package:mysivi_ai/src/domain/repositories/user/user_repository.dart';

class UserRepositoryImpl extends UserRepository {
  final AppDatabaseHelper databaseHelper;

  UserRepositoryImpl({required this.databaseHelper});

  @override
  Future<List<UserModel>> getUsers() async {
    return await databaseHelper.getUsers();
  }

  @override
  Future<void> addUser(UserModel user) async {
    await databaseHelper.insert(
      user.name,
      user.isOnline,
      user.lastMessage,
      user.lastSeen,
      user.uncount,
    );
  }
}
