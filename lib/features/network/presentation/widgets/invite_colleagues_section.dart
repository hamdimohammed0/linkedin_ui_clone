import 'package:flutter/material.dart';

class InviteColleaguesSection extends StatelessWidget {
  const InviteColleaguesSection({super.key});

  static const List<String> _avatars = [
    'assets/images/users/user_1.jpg',
    'assets/images/users/user_2.jpg',
    'assets/images/users/user_3.jpg',
    'assets/images/users/user_1.jpg',
    'assets/images/users/user_2.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Invite your colleagues to connect',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Grow your professional network by connecting with colleagues and friends.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _avatars.map((image) {
              return CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(image),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Import contacts is not available yet'),
                  ),
                );
              },
              icon: const Icon(Icons.contacts_outlined),
              label: const Text('Import contacts'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0A66C2),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: const StadiumBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
