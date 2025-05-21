import 'package:covoiturage_mobile/features/auth/screens/sign_in_screen.dart';
import 'package:covoiturage_mobile/features/auth/screens/sign_up_screen.dart';
import 'package:covoiturage_mobile/features/home/screens/home_screen.dart';
import 'package:covoiturage_mobile/features/profile/screens/profile_screen.dart';
import 'package:covoiturage_mobile/features/splash/screens/onboarding_screen.dart';
import 'package:covoiturage_mobile/features/splash/screens/welcome_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String welcomeScreen = '/welcomeScreen';
  static const String signInScreen = '/signInScreen';
  static const String signUpScreen = '/signUpScreen';
  static const String onboardingScreen = '/onboardingScreen';
  static const String homeScreen = '/homeScreen';
  static const String profileScreen = '/profileScreen';
  static const String settingsScreen = '/settingsScreen';
  static const String rideDetailsScreen = '/rideDetailsScreen';


  static final List<GetPage> pages = [
    GetPage(name: welcomeScreen, page: () => WelcomeScreen()),
    GetPage(name: signInScreen, page: () => SignInScreen()),
    GetPage(name: signUpScreen, page: () => SignUpScreen()),
    GetPage(name: onboardingScreen, page: () => OnboardingScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: profileScreen, page: () => ProfileScreen()),
    
  ];
}
