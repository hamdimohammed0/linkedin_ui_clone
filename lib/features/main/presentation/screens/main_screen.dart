import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/main/presentation/widgets/main_app_bar.dart';
import 'package:linkedin_ui_clone/features/main/presentation/widgets/main_navigation_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    setState(() {
      _currentIndex = index;
    });

    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MainAppBar(currentIndex: _currentIndex),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          Center(child: Text('Home')),
          Center(child: Text('Jobs')),
          Center(child: Text('Network')),
          Center(child: Text('Notifications')),
          Center(child: Text('More')),
        ],
      ),
      bottomNavigationBar: MainNavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onDestinationSelected,
      ),
    );
  }
}
