import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';
import 'package:linkedin_ui_clone/features/notification/data/mock/mock_notifications.dart';
import 'package:linkedin_ui_clone/features/notification/data/model/notification_model.dart';
import 'package:linkedin_ui_clone/features/notification/presentation/widgets/notification_filter.dart';
import 'package:linkedin_ui_clone/features/notification/presentation/widgets/notification_list.dart';

class NotificationScreen extends StatefulWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const NotificationScreen({
    super.key,
    required this.onNavigationVisibilityChanged,
  });

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  NotificationType? _selectedType;

  List<NotificationModel> get _filteredNotifications {
    if (_selectedType == null) {
      return mockNotifications;
    }

    return mockNotifications
        .where((notification) => notification.type == _selectedType)
        .toList();
  }

  void _changeFilter(NotificationType? type) {
    setState(() {
      _selectedType = type;
    });
  }

  void _showMoreOptions(NotificationModel notification) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_none),
                title: const Text(
                  'Change notification preferences',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_outlined),
                title: const Text('delete notification'),
              ),
              ListTile(
                leading: const Icon(Icons.thumb_down_off_alt_outlined),
                title: const Text('delete notification'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _viewAction(NotificationModel notification) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${notification.actionLabel} is not available yet'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: widget.onNavigationVisibilityChanged,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NotificationFilter(
            selectedType: _selectedType,
            onFilterChanged: _changeFilter,
          ),
          Expanded(
            child: NotificationList(
              notifications: _filteredNotifications,
              onMore: _showMoreOptions,
              onAction: _viewAction,
            ),
          ),
        ],
      ),
    );
  }
}
