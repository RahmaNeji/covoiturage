import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:covoiturage_mobile/core/providers/user_role_provider.dart';
import 'package:covoiturage_mobile/features/splash/screens/welcome_screen.dart';

void main() {
  runApp(const CovoitXApp());
}

class CovoitXApp extends StatelessWidget {
  const CovoitXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserRoleProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CovoitX',
        theme: ThemeData(
          primaryColor: const Color(0xFF008955),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF008955)),
        ),
        home: const WelcomeScreen(),
      ),
    );
  }
}
