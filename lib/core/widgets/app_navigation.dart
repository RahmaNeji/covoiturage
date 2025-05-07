import 'package:flutter/material.dart';
import 'package:covoiturage_mobile/features/home/screens/home_screen.dart';
import 'package:covoiturage_mobile/features/search/screens/search_ride_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/my_rides_screen.dart';
import 'package:covoiturage_mobile/features/messages/screens/messages_screen.dart';
import 'package:covoiturage_mobile/features/profile/screens/profile_screen.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(
        onTabChanged: _onTabChanged,
        onOfferRide: () {
          // Add your logic for offering a ride here
        },
      ),
      const SearchRideScreen(),
      const MyRidesScreen(),
      const MessagesScreen(),
      const ProfileScreen(),
    ];
  }

  void _onTabChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF008955), // _primaryColor
        unselectedItemColor: const Color(0xFF9FA5C0), // _greyTextColor
        selectedLabelStyle: const TextStyle(fontSize: 10),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Trajets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message_outlined),
            activeIcon: Icon(Icons.message),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}