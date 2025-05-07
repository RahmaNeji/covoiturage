import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  AppAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,

        style: GoogleFonts.poppins(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2E3E5C),
        ),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}
