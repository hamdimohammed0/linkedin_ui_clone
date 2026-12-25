

import 'package:linkedin_ui_clone/features/home/data/model/post_model.dart';

const List<PostModel> mockPosts = [
  PostModel(
    userName: 'Ahmed Mohammed',
    userImage: 'assets/images/users/user_1.jpg',
    userTitle: 'Flutter Developer',
    postTime: '2h',
    postText:
        'I am excited to share my latest Flutter project! '
        'Building beautiful mobile applications is always a great experience.',
    postImage: 'assets/images/posts/post_1.jpg',
    likesCount: 125,
    commentsCount: 18,
    repostsCount: 7,
  ),
   PostModel(
    userName: 'Mohammed Khaled',
    userImage: 'assets/images/users/user_3.jpg',
    userTitle: 'Software Engineer',
    postTime: '1d',
    postText:
        'Learning something new every day is the key to becoming '
        'a better developer. Keep building and keep improving!',
    likesCount: 210,
    commentsCount: 32,
    repostsCount: 15,
  ),
  PostModel(
    userName: 'Sara Ali',
    userImage: 'assets/images/users/user_2.jpg',
    userTitle: 'UI/UX Designer',
    postTime: '4h',
    postText:
        'Great design is not just about appearance. '
        'It is about creating a simple and meaningful user experience.',
    postImage: 'assets/images/posts/post_2.jpg',
    likesCount: 86,
    commentsCount: 12,
    repostsCount: 4,
  ),
 
];
