import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CancelledRidesScreen extends StatelessWidget {
  const CancelledRidesScreen({super.key, required Color primaryColor, required Color textColor});

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _textColor = Color(0xFF2E3E5C);
  static const _greyTextColor = Color(0xFF9FA5C0);
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'assets/no_rides.svg',
          height: 150,
          // ignore: deprecated_member_use
          color: _greyTextColor.withOpacity(0.5),
        ),
        const SizedBox(height: 20),
        Text(
          "Aucun trajet annulé",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            "Vous n'avez annulé aucun trajet récemment",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 14, color: _greyTextColor),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            // Naviguer vers l'écran de recherche
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            "Rechercher un trajet",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}