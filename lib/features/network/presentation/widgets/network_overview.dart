import 'package:flutter/material.dart';

class NetworkOverview extends StatelessWidget {
  const NetworkOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Network overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          const _NetworkStat(count: '120', label: 'Connections'),
          const Divider(height: 24),
          const _NetworkStat(count: '90', label: 'Following'),
          const Divider(height: 24),
          const _NetworkStat(count: '5', label: 'Invitations sent'),
        ],
      ),
    );
  }
}

class _NetworkStat extends StatelessWidget {
  final String count;
  final String label;

  const _NetworkStat({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0A66C2),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
