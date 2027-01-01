import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/notification/data/model/notification_model.dart';
import 'package:linkedin_ui_clone/features/notification/presentation/widgets/notification_card.dart';

class NotificationList extends StatelessWidget {
  final List<NotificationModel> notifications;
  final ValueChanged<NotificationModel> onMore;
  final ValueChanged<NotificationModel> onAction;

  const NotificationList({
    super.key,
    required this.notifications,
    required this.onMore,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return NotificationCard(
          notification: notification,
          onMore: () => onMore(notification),
          onAction: notification.actionLabel == null
              ? null
              : () => onAction(notification),
        );
      },
      separatorBuilder: (context, index) {
        return const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE));
      },
    );
  }
}
