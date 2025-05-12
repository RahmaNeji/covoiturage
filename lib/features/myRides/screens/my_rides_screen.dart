import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:covoiturage_mobile/features/myRides/screens/cancelled_rides_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/past_rides_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/upcoming_rides_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:covoiturage_mobile/core/providers/user_role_provider.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';
import 'package:covoiturage_mobile/features/myRides/screens/driver_rides_screen.dart';
import 'package:covoiturage_mobile/features/myRides/screens/passenger_rides_screen.dart';

class MyRidesScreen extends StatelessWidget {
  const MyRidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userRole = context.watch<UserRoleProvider>().currentRole;

    return userRole == UserRole.conducteur
        ? const DriverRidesScreen()
        : const PassengerRidesScreen();
  }
}
