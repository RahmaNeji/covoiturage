import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges;

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNavItem(
              icon: Icons.home_outlined,
              label: "Accueil",
              index: 0,
            ),
            _buildBottomNavItem(
              icon: Icons.search,
              label: "Recherche",
              index: 1,
            ),
            _buildBottomNavItem(
              icon: Icons.history,
              label: "Trajets",
              index: 2,
            ),
            _buildBottomNavItem(
              icon: Icons.message_outlined,
              label: "Messages",
              index: 3,
              badge: true,
            ),
            _buildBottomNavItem(
              icon: Icons.person_outline,
              label: "Profil",
              index: 4,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required int index,
    bool badge = false,
  }) {
    const primaryColor = Color(0xFF008955);
    const greyTextColor = Color(0xFF9FA5C0);

    return IconButton(
      icon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          badge
              ? badges.Badge(
                  badgeStyle: const badges.BadgeStyle(
                    badgeColor: Color(0xFFFF5842),
                    padding: EdgeInsets.all(5),
                  ),
                  badgeContent: const Text(
                    '3',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  position: badges.BadgePosition.topEnd(top: -5, end: -12),
                  child: Icon(
                    icon,
                    color: currentIndex == index ? primaryColor : greyTextColor,
                  ),
                )
              : Icon(
                  icon,
                  color: currentIndex == index ? primaryColor : greyTextColor,
                ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 8,
              color: currentIndex == index ? primaryColor : greyTextColor,
            ),
          ),
        ],
      ),
      onPressed: () => onTap(index),
    );
  }
}