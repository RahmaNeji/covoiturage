import 'package:flutter/material.dart';
import 'package:covoiturage_mobile/features/home/screens/home_screen.dart';
import 'package:covoiturage_mobile/features/search/screens/search_ride_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/my_rides_screen.dart';
import 'package:covoiturage_mobile/features/messages/screens/messages_screen.dart';
import 'package:covoiturage_mobile/features/profile/screens/profile_screen.dart';
import 'package:covoiturage_mobile/core/widgets/bottom_navigation_bar.dart'; // Importez votre custom bar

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
      HomeScreen(
        onTabChanged: _onTabChanged,
        onOfferRide: () {
          // Logique pour proposer un trajet
        },
      ),
      const SearchRideScreen(),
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

  void _onTabChanged(int index) {
    if (index != _currentIndex) {
      setState(() {
        _currentIndex = index;
      });
      _pageController.jumpToPage(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: _screens.length,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) => _screens[index],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabChanged,
        messageCount: 3, // Vous pouvez passer le nombre de messages non lus ici
        unreadMessagesCount: 0, // Ajoutez ici le nombre de messages non lus
      ),
    );
  }
}