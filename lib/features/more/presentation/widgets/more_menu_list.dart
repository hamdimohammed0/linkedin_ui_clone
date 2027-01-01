import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/more/presentation/widgets/more_menu_item.dart';

class MoreMenuList extends StatelessWidget {
  final ValueChanged<String> onItemTap;

  const MoreMenuList({super.key, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      (icon: Icons.extension_outlined, title: 'Puzzle Games'),
      (icon: Icons.trending_up, title: 'Admin Center'),
      (icon: Icons.groups_outlined, title: 'Groups'),
      (icon: Icons.calendar_today_outlined, title: 'Events'),
      (icon: Icons.article_outlined, title: 'Newsletters'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) {
        return const SizedBox(height: 10);
      },
      itemBuilder: (context, index) {
        final item = items[index];

        return MoreMenuItem(
          icon: item.icon,
          title: item.title,
          onTap: () => onItemTap(item.title),
        );
      },
    );
  }
}
