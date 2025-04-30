import 'dart:async';
import 'package:covoiturage_mobile/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  double _previousPageProgress = 0.0;
  Timer? _timer;

  final List<_OnboardingData> onboardingData = [
    _OnboardingData(
      title: "Anywhere you are",
      subtitle:
          "No matter where you are, our service is designed to be with you everywhere, ensuring a smooth experience tailored to your location.",
      imagePath: "assets/Anywhere_you_are.svg",
    ),
    _OnboardingData(
      title: "At anytime",
      subtitle:
          "No matter the time — early morning, late at night, or anywhere in between — our service is available 24/7, making it easy to book a ride whenever you need one.",
      imagePath: "assets/At_anytime.svg",
    ),
    _OnboardingData(
      title: "Easy Booking",
      subtitle:
          "Booking a ride has never been this simple. With just a few taps, you can find a driver, choose your destination, confirm your trip, and be on your way — no waiting, no complications. Get a ride in seconds — it’s that easy.",
      imagePath: "assets/easy_booking.svg",
    ),
    _OnboardingData(
      title: "Realtime Tracking",
      subtitle:
          "Know exactly where your driver is at every moment. Track your ride live, get real-time updates, and view the driver's current location directly on the map.",
      imagePath: "assets/realtime_tracking.svg",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPage < onboardingData.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      } else {
        _stopAutoPlay(); // Do not navigate anymore
      }
    });
  }

  void _stopAutoPlay() {
    _timer?.cancel();
  }

  void _navigateToWelcome() {
    _stopAutoPlay();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const WelcomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double targetProgress = (_currentPage + 1) / onboardingData.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading:
            _currentPage > 0
                ? IconButton(
                  onPressed: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 30,
                  ),
                )
                : null,
        actions:
            _currentPage < onboardingData.length - 1
                ? [
                  TextButton(
                    onPressed: () {
                      _stopAutoPlay(); // optionnel : arrêter le timer
                      _pageController.jumpToPage(onboardingData.length - 1);
                    },
                    child: Text(
                      "Skip",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ]
                : [],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) {
                setState(() {
                  _previousPageProgress =
                      (_currentPage + 1) / onboardingData.length;
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final data = onboardingData[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.04),
                      SvgPicture.asset(
                        data.imagePath,
                        height: size.height * 0.35,
                      ),
                      SizedBox(height: size.height * 0.02),
                      Text(
                        data.title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 27,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: size.width * 0.8,
                        child: Text(
                          data.subtitle,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: size.height * 0.05),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: _previousPageProgress,
                    end: targetProgress,
                  ),
                  duration: const Duration(milliseconds: 500),
                  builder: (context, value, child) {
                    return CircularProgressIndicator(
                      value: value,
                      backgroundColor: Colors.green.shade100,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF08B783),
                      ),
                      strokeWidth: 5,
                    );
                  },
                ),
              ),
              InkWell(
                onTap: () {
                  if (_currentPage < onboardingData.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  } else {
                    _navigateToWelcome(); // ✅ redirige vers WelcomeScreen
                  }
                },
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF08B783),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder:
                        (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                    child:
                        _currentPage == onboardingData.length - 1
                            ? Text(
                              "Go",
                              key: const ValueKey("GoText"),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                            : Icon(
                              Icons.arrow_forward,
                              key: const ValueKey("ArrowIcon"),
                              color: Colors.white,
                              size: 30,
                            ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String title;
  final String subtitle;
  final String imagePath;

  const _OnboardingData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
}
