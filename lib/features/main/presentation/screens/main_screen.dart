import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/home/presentation/screens/home_screen.dart';
import 'package:linkedin_ui_clone/features/jobs/presentation/screens/jobs_screen.dart';
import 'package:linkedin_ui_clone/features/main/presentation/widgets/main_app_bar.dart';
import 'package:linkedin_ui_clone/features/main/presentation/widgets/main_navigation_bar.dart';
import 'package:linkedin_ui_clone/features/more/presentation/screens/more_screen.dart';
import 'package:linkedin_ui_clone/features/network/presentation/screens/network_screen.dart';
import 'package:linkedin_ui_clone/features/notification/presentation/screens/notification_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  bool _isNavigationVisible = true;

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

  void _toggleNavigation(bool isVisible) {
    if (_isNavigationVisible == isVisible) return;

    setState(() {
      _isNavigationVisible = isVisible;
    });
  }

  void _onDestinationSelected(int index) {
    setState(() {
      _currentIndex = index;
      _isNavigationVisible = true;
    });

    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: ClipRect(
                child: SizedBox(
                  height: _isNavigationVisible ? kToolbarHeight : 0,
                  child: MainAppBar(currentIndex: _currentIndex),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  HomeScreen(onNavigationVisibilityChanged: _toggleNavigation),
                  JobsScreen(onNavigationVisibilityChanged: _toggleNavigation),
                  NetworkScreen(
                    onNavigationVisibilityChanged: _toggleNavigation,
                  ),
                  NotificationScreen(
                    onNavigationVisibilityChanged: _toggleNavigation,
                  ),
                  MoreScreen(onNavigationVisibilityChanged: _toggleNavigation),
                ],
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.bottomCenter,
              child: ClipRect(
                child: SizedBox(
                  height: _isNavigationVisible ? null : 0,
                  child: MainNavigationBar(
                    selectedIndex: _currentIndex,
                    onDestinationSelected: _onDestinationSelected,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
