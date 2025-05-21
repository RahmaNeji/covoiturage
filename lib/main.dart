// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:covoiturage_mobile/core/controllers/user_role_controller.dart';
import 'package:covoiturage_mobile/features/splash/screens/splash_screen.dart';

void main() {
  runApp(const CovoitXApp());
}

class CovoitXApp extends StatelessWidget {
  const CovoitXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CovoitX',
      theme: ThemeData(
        primaryColor: const Color(0xFF008955),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF008955)),
      ),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut(() => UserRoleController(), fenix: true);
      }),
      home: const SplashScreen(),
    );
  }
}