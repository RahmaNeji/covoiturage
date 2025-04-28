import 'package:covoiturage_mobile/screens/onboarding2_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:covoiturage_mobile/screens/splash_screen.dart'; // ou autre écran de suite

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        leading:  IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, size: 30,)),
        actions: [
          TextButton(
            onPressed: () {
            },
            child: Text(
              "Skip",
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.green, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
               SizedBox(height: size.height * 0.09), 
              SvgPicture.asset(
                'assets/Anywhere you are.svg',
          
              ),
               SizedBox(height: size.height * 0.09),
              Text(
                "Anywhere you are",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 27,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: size.width * 0.6,
                child: Text(
                  "No matter where you are, our service is designed to be with you everywhere , our platform stays accessible and reliable, ensuring a smooth experience tailored to your location.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ),
                 SizedBox(height: size.height * 0.09),
                
              GestureDetector(
                onTap: () {
                   Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Onboarding2Screen()),
            );
                },
                child:   Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 75,
                          height: 75,
                          child: CircularProgressIndicator(
                            value: 0.35, // progression 0.6,,,,,0.8,,,,,,1
                            backgroundColor: Color(0xFFB9E5C1),
                            valueColor: const AlwaysStoppedAnimation<Color>  (Color(0xFF08B783)),
                            strokeWidth: 4,
                          ),
                        ),
                        Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                     color: Color(0xFF08B783)
                    ),
                    child: const Icon(Icons.arrow_forward, color: Colors.grey),
                  ),
                                               
                           
                      ],
                    ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
    
    );
  }
}
