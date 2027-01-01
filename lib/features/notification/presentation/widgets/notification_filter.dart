import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/notification/data/model/notification_model.dart';

class NotificationFilter extends StatelessWidget {
  final NotificationType? selectedType;
  final ValueChanged<NotificationType?> onFilterChanged;

  const NotificationFilter({
    super.key,
    required this.selectedType,
    required this.onFilterChanged,
  });

  static const List<_FilterItem> _filters = [
    _FilterItem(label: 'All', type: null),
    _FilterItem(label: 'Jobs', type: NotificationType.jobs),
    _FilterItem(label: 'My posts', type: NotificationType.myPosts),
    _FilterItem(label: 'Mentions', type: NotificationType.mentions),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: _filters.map((filter) {
            final isSelected = selectedType == filter.type;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(filter.label),
                selected: isSelected,
                onSelected: (_) {
                  onFilterChanged(filter.type);
                },
                selectedColor: const Color(0xFF057642),
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
                shape: StadiumBorder(
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFF057642)
                        : Colors.black26,
                  ),
                ),
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _FilterItem {
  final String label;
  final NotificationType? type;

  const _FilterItem({required this.label, required this.type});
}
