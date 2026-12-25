import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/home/data/model/post_model.dart';
import 'package:linkedin_ui_clone/features/home/presentation/widgets/post_action.dart';
import 'post_header.dart';
import 'post_content.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PostHeader(post: post),
          const SizedBox(height: 12),
          PostContent(post: post),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 8),
           PostActions(post: post),
        ],
      ),
    );
  }
}
