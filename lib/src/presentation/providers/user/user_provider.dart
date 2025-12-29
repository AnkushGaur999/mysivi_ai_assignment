import 'dart:math';
import 'package:mysivi_ai/src/core/storage/app_database.dart';
import 'package:mysivi_ai/src/data/models/user_model.dart';
import 'package:mysivi_ai/src/data/respositories/user/user_repository_impl.dart';
import 'package:mysivi_ai/src/domain/repositories/user/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
AppDatabaseHelper databaseHelper(Ref ref) {
  return AppDatabaseHelper();
}

@riverpod
UserRepository userRepository(Ref ref) {
  final databaseHelper = ref.watch(databaseHelperProvider);
  return UserRepositoryImpl(databaseHelper: databaseHelper);
}

@riverpod
class User extends _$User {
  @override
  Future<List<UserModel>> build() async {
    final result = await ref.watch(userRepositoryProvider).getUsers();

    print("Result: $result");

    return result;
  }

  void addUser({required String name}) {
    final random = Random();
    final number = random.nextInt(4);

    final newUser = UserModel(
      name: name,
      isOnline: number % 2 == 0,
      lastSeen: DateTime.now(),
      lastMessage: "Hey buddy!",
      uncount: number,
    );

    ref.read(userRepositoryProvider).addUser(newUser);
  }

  Future<void> updateList() async {
    state = AsyncLoading();
    final user = await ref.read(userRepositoryProvider).getUsers();
    state = AsyncData(user);
  }
}
