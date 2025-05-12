import 'package:flutter/material.dart';
import 'package:covoiturage_mobile/features/home/screens/home_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/my_rides_screen.dart';
import 'package:covoiturage_mobile/features/messages/screens/messages_screen.dart';
import 'package:covoiturage_mobile/features/profile/screens/profile_screen.dart';
import 'package:covoiturage_mobile/core/widgets/bottom_navigation_bar.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _currentIndex = 0;
  late final PageController _pageController;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
    _screens = [
      HomeScreen(onTabChanged: _changePage, onOfferRide: () => _changePage(1)),
      const MyRidesScreen(),
      const MessagesScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _changePage(int index) {
    setState(() {
      _currentIndex = index;
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _changePage,
        unreadMessagesCount: 0,
      ),
    );
  }
}
