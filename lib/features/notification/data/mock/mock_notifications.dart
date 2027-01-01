import 'package:linkedin_ui_clone/features/notification/data/model/notification_model.dart';

const List<NotificationModel> mockNotifications = [
  NotificationModel(
    id: 1,
    image: 'assets/images/users/user_1.jpg',
    message: 'A new job opportunity matching your profile is available.',
    time: '3h',
    type: NotificationType.jobs,
    actionLabel: 'View job',
  ),
  NotificationModel(
    id: 2,
    image: 'assets/images/companies/company_1.png',
    message: 'A new job has been posted that matches your interests.',
    time: '3h',
    type: NotificationType.jobs,
    actionLabel: 'View job',
  ),
  NotificationModel(
    id: 3,
    image: 'assets/images/companies/company_2.png',
    message: 'NAPHORA is hiring a Senior Backend Engineer.',
    time: '6h',
    type: NotificationType.jobs,
    actionLabel: 'View job',
  ),
  NotificationModel(
    id: 4,
    image: 'assets/images/companies/company_3.png',
    message: 'Airbnb Host: Check out new opportunities at Airbnb.',
    time: '8h',
    type: NotificationType.jobs,
  ),
  NotificationModel(
    id: 5,
    image: 'assets/images/users/user_2.jpg',
    message: 'Your post received new engagement from your network.',
    time: '1d',
    type: NotificationType.myPosts,
  ),
  NotificationModel(
    id: 6,
    image: 'assets/images/users/user_3.jpg',
    message: 'Ahmed Ali mentioned you in a post.',
    time: '2d',
    type: NotificationType.mentions,
  ),
  NotificationModel(
    id: 7,
    image: 'assets/images/users/user_1.jpg',
    message: 'Sara Ahmed commented on a post you are following.',
    time: '2d',
    type: NotificationType.other,
  ),
];
