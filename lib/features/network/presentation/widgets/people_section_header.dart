import 'package:flutter/material.dart';

class PeopleSectionHeader extends StatelessWidget {
  const PeopleSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'People you may know',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('See all is not available yet')),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF0A66C2),
            ),
            child: const Text('See all'),
          ),
        ],
      ),
    );
  }
}
