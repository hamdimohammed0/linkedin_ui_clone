import 'package:flutter/material.dart';

class JobOptions extends StatelessWidget {
  const JobOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildOption(label: 'Preferences', icon: Icons.tune),
          const SizedBox(width: 8),
          _buildOption(label: 'My jobs', icon: Icons.bookmark_border),
          const SizedBox(width: 8),
          _buildOption(label: 'Post a free job', icon: Icons.add),
          const SizedBox(width: 8),
          _buildOption(label: 'Job alerts', icon: Icons.notifications_none),
        ],
      ),
    );
  }

  Widget _buildOption({required String label, required IconData icon}) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black87,
        side: const BorderSide(color: Colors.black54),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
    );
  }
}
