import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/home/data/model/post_model.dart';

class PostActions extends StatelessWidget {
  final PostModel post;
  const PostActions({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildAction(Icons.thumb_up_outlined, post.likesCount),
        _buildAction(Icons.comment_outlined, post.commentsCount),
        _buildAction(Icons.repeat, post.repostsCount),
        Icon(Icons.send_outlined, size: 22, color: Colors.grey.shade700),
      ],
    );
  }

  Widget _buildAction(IconData icon, int count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: Colors.grey.shade700),
        const SizedBox(width: 5),
        Text(
          "$count",
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
