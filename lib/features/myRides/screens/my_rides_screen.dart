import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:covoiturage_mobile/features/myRides/screens/cancelled_rides_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/past_rides_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/upcoming_rides_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({super.key});

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _greyTextColor = Color(0xFF9FA5C0);
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppbar(title: "Mes réservations", actions: []),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: _primaryColor,
              unselectedLabelColor: _greyTextColor,
              indicatorColor: _primaryColor,
              indicatorWeight: 3,
              labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              tabs: const [
                Tab(text: "À venir"),
                Tab(text: "Passés"),
                Tab(text: "Annulés"),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: NeverScrollableScrollPhysics(), // Empêche le swipe
              children: [
                UpcomingRidesScreen(primaryColor: _primaryColor,),
                PastRidesScreen(primaryColor: _primaryColor,),
                CancelledRidesScreen(primaryColor: _primaryColor,
                textColor: _greyTextColor), 
              ],
            ),
          ),
        ],
      ),
    );
  }
}
