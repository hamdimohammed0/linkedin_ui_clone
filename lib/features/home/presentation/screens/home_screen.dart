import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';
import 'package:linkedin_ui_clone/features/home/data/mock/mock_post.dart';
import '../widgets/post_card.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const HomeScreen({super.key, required this.onNavigationVisibilityChanged});

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: onNavigationVisibilityChanged,
      child: Container(
         color: const Color(0xFFF3F2EF),
        child: ListView.separated(
          itemCount: mockPosts.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            return PostCard(post: mockPosts[index]);
          },
        ),
      ),
    );
  }
}
