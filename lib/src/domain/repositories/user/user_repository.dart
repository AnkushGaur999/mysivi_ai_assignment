
import 'package:mysivi_ai/src/data/models/user_model.dart';

abstract class UserRepository {


  Future<void> addUser(UserModel user);

  Future<List<UserModel>> getUsers();

}