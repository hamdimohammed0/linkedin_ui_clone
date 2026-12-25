
import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/home/data/model/post_model.dart';

class PostContent extends StatelessWidget {
  final PostModel post;

  const PostContent({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          post.postText,
          style: const TextStyle(
            fontSize: 14,
            height: 1.4,
          ),
        ),
        if (post.postImage != null) ...[
          const SizedBox(height: 12),
          Image.asset(
            post.postImage!,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ],
      ],
    );
  }
}
