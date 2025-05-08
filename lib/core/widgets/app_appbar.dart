import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges;

class AppAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onActionPressed;
  final Color _primaryColor = const Color(0xFF00C853); // Couleur verte de votre logo
  //final Color _errorColor = const Color(0xFFF44336); // Couleur rouge pour le badge
  
  const AppAppbar({
    super.key, 
    required this.title,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      // ignore: deprecated_member_use
      shadowColor: Colors.black.withOpacity(0.05),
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
          fontSize: 18,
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
            icon: badges.Badge(
              badgeStyle: const badges.BadgeStyle(
                badgeColor: Color(0xFFF44336),
                padding: EdgeInsets.all(5),
              ),
              badgeContent: const Text(
                '3',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
              position: badges.BadgePosition.topEnd(top: -5, end: -5),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  color: Color(0xFF008955),
                ),
              ),
            ),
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
  Size get preferredSize => const Size.fromHeight(60.0);
}