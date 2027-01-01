import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';
import 'package:linkedin_ui_clone/features/more/presentation/widgets/more_menu_list.dart';

class MoreScreen extends StatelessWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const MoreScreen({super.key, required this.onNavigationVisibilityChanged});

  void _onItemTap(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title is not available yet'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ScrollVisibilityListener(
        onVisibilityChanged: onNavigationVisibilityChanged,
        child: MoreMenuList(onItemTap: (title) => _onItemTap(context, title)),
      ),
    );
  }
}
