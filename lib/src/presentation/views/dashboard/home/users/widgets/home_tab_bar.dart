import 'package:flutter/material.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/home/users/widgets/tab_bar_item.dart';

class HomeTabBar extends StatelessWidget
    implements PreferredSizeWidget {
  final TabController controller;

  const HomeTabBar({super.key, required this.controller});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(32),
        ),
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TabBarItem(
                  label: 'Users',
                  isSelected: controller.index == 0,
                  onTap: () => controller.animateTo(0),
                ),
                TabBarItem(
                  label: 'Chat History',
                  isSelected: controller.index == 1,
                  onTap: () => controller.animateTo(1),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
