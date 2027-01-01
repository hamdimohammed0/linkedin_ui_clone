enum NotificationType { jobs, myPosts, mentions, other }

class NotificationModel {
  final int id;
  final String image;
  final String message;
  final String time;
  final NotificationType type;
  final String? actionLabel;

  const NotificationModel({
    required this.id,
    required this.image,
    required this.message,
    required this.time,
    required this.type,
    this.actionLabel,
  });
}
