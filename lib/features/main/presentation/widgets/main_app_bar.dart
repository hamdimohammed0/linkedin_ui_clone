import 'package:flutter/material.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int currentIndex;

  const MainAppBar({super.key, required this.currentIndex});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  String get _searchHint {
    return currentIndex == 1 ? 'Search by job title' : 'Search';
  }

  @override
  Widget build(BuildContext context) {
    final isNotificationsPage = currentIndex == 3;

    return AppBar(
      automaticallyImplyLeading: false,
      //  titleSpacing: 12,
      backgroundColor: Colors.white,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 35,
              child: TextField(
                decoration: InputDecoration(
                  hintText: _searchHint,
                  prefixIcon: const Icon(Icons.search, size: 20),
                  contentPadding: EdgeInsets.zero,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    //  borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          if (isNotificationsPage)
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined),
            ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.add_outlined)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.message_outlined),
          ),
        ],
      ),
    );
  }
}
