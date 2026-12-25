
class PostModel {
  final String userName;
  final String userImage;
  final String userTitle;
  final String postTime;
  final String postText;
  final String? postImage;
  final int likesCount;
  final int commentsCount;
  final int repostsCount;

  const PostModel({
    required this.userName,
    required this.userImage,
    required this.userTitle,
    required this.postTime,
    required this.postText,
    this.postImage,
    required this.likesCount,
    required this.commentsCount,
    required this.repostsCount,
  });
}
