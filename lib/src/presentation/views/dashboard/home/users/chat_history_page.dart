import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mysivi_ai/src/presentation/providers/user/user_provider.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/widgets/chat_tile.dart';

class ChatHistoryPage extends ConsumerWidget {
  const ChatHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userProvider)
        .when(
          data: (users) {
            return ListView.builder(
              key: const PageStorageKey('chat_history_list'),
              itemCount: users.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                return ChatTile(user: users[index]);
              },
            );
          },
          error: (error, stacktrace) => SizedBox(),
          loading: () => Center(child: CircularProgressIndicator.adaptive()),
        );
  }
}
