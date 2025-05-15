import 'package:flutter/material.dart';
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
