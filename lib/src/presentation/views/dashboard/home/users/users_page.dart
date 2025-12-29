import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mysivi_ai/src/presentation/providers/user/user_provider.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/widgets/user_tile.dart';

class UsersPage extends ConsumerWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController controller = TextEditingController();
    final usersProvider = ref.watch(userProvider);

    return usersProvider.when(
      data: (users) {
        return Scaffold(
          body: users.isEmpty
              ? Center(child: Text("No users found!"))
              : ListView.builder(
                  key: const PageStorageKey('users_list'),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return UserTile(user: users[index]);
                  },
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      20,
                    ), // Matches your chat list corners
                  ),
                  title: Text("Add User"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    // Keeps the dialog compact
                    children: [
                      TextFormField(
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: "Enter User Name",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please Enter Name.";
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                  actions: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                        backgroundColor: Colors.blue.shade900,
                        minimumSize: Size(240, 54),
                      ),
                      onPressed: () {
                        if (controller.text.isEmpty) {
                          return;
                        }

                        ref
                            .read(userProvider.notifier)
                            .addUser(name: controller.text);

                        ref.read(userProvider.notifier).updateList();

                        Navigator.pop(context);
                      },
                      child: Text("Add", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            },
            shape: CircleBorder(),
            backgroundColor: Colors.blue.shade900,
            child: Icon(Icons.add, color: Colors.white),
          ),
        );
      },
      error: (error, stacktrace) => SizedBox(),
      loading: () => Center(child: CircularProgressIndicator.adaptive()),
    );
  }
}
