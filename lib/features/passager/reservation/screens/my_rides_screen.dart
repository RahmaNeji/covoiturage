import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:covoiturage_mobile/core/controllers/user_role_controller.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';
import 'package:covoiturage_mobile/features/conducteur/trajet/screens/driver_rides_screen.dart';
import 'package:covoiturage_mobile/features/passager/reservation/screens/passenger_rides_screen.dart';

class MyRidesScreen extends StatelessWidget {
  const MyRidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final UserRoleController userRoleController = Get.find();

    return Obx(() {
      return userRoleController.currentRole == UserRole.conducteur
          ? const DriverRidesScreen()
          : const PassengerRidesScreen();
    });
  }
}