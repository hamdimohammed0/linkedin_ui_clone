import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const HomeScreen({super.key, required this.onNavigationVisibilityChanged});

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: onNavigationVisibilityChanged,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: 15,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(child: Icon(Icons.person)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User ${index + 1}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Flutter Developer',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.more_horiz),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'This is a sample LinkedIn post ${index + 1}. '
                    'Learning Flutter and building professional mobile applications.',
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.image_outlined,
                        size: 50,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.thumb_up_outlined),
                      Icon(Icons.comment_outlined),
                      Icon(Icons.repeat),
                      Icon(Icons.send_outlined),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
