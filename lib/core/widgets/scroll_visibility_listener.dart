import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ScrollVisibilityListener extends StatelessWidget {
  final Widget child;
  final ValueChanged<bool> onVisibilityChanged;

  const ScrollVisibilityListener({
    super.key,
    required this.onVisibilityChanged,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return NotificationListener<UserScrollNotification>(
      onNotification: (notification) {
        if (notification.direction == ScrollDirection.reverse) {
          onVisibilityChanged(false);
        } else if (notification.direction == ScrollDirection.forward) {
          onVisibilityChanged(true);
        }

        return false;
      },
      child: child,
    );
  }
}
