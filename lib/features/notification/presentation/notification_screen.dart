import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';

class NotificationsScreen extends StatelessWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const NotificationsScreen({
    super.key,
    required this.onNavigationVisibilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: onNavigationVisibilityChanged,
      child: const Center(child: Text('Notifications')),
    );
  }
}
