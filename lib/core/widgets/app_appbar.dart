import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onActionPressed;
  
  const AppAppbar({
    super.key, 
    required this.title,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2, // Ombre plus prononcée pour créer de la profondeur
      // ignore: deprecated_member_use
      shadowColor: Colors.black.withOpacity(0.05), // Ombre plus douce
      leadingWidth: 100,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Row(
          children: [
            SvgPicture.asset(
              'assets/logo_covoitX.svg',
              height: 36,
              colorFilter: const ColorFilter.mode(
                Color(0xFF00C853), 
                BlendMode.srcIn
              ),
            ),
            const SizedBox(width: 4),
          ],
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF2E3E5C),
          letterSpacing: 0.2,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: IconButton(
            icon: const Icon(Icons.notifications_outlined),
            color: Colors.black87,
            onPressed: onActionPressed ?? () {},
          ),
        ),
      ],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(16),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0); // Légèrement plus grande
}