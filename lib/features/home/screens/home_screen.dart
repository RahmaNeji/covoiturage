import 'package:flutter/material.dart';
import 'package:covoiturage_mobile/features/search/screens/search_ride_screen.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onTabChanged;
  final Function() onOfferRide;

  const HomeScreen({
    super.key,
    required this.onTabChanged,
    required this.onOfferRide,
  });

  @override
  Widget build(BuildContext context) {
    return const SearchRideScreen();
  }
}
