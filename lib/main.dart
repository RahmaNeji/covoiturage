import 'package:covoiturage_mobile/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const CovoitXApp());

class CovoitXApp extends StatelessWidget {
  const CovoitXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
