import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final int? messageCount;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.messageCount,
    required int unreadMessagesCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 5),
          ),
        ],
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Stack(
            children: [
              // Navigation items
              Row(
                children: [
                  _buildNavItem(
                    context,
                    icon: Icons.home_outlined,
                    activeIcon: Icons.home_rounded,
                    label: "Accueil",
                    index: 0,
                    isActive: currentIndex == 0,
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.search_outlined,
                    activeIcon: Icons.search_rounded,
                    label: "Recherche",
                    index: 1,
                    isActive: currentIndex == 1,
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.route_outlined,
                    activeIcon: Icons.route_rounded,
                    label: "Trajets",
                    index: 2,
                    isActive: currentIndex == 2,
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.chat_outlined,
                    activeIcon: Icons.chat,
                    label: "Messages",
                    index: 3,
                    isActive: currentIndex == 3,
                    badgeCount: messageCount,
                  ),
                  _buildNavItem(
                    context,
                    icon:
                        Icons
                            .account_circle_outlined, // Nouvelle icône inactive
                    activeIcon: Icons.account_circle_rounded, // Nouvelle icône active
                    label: "Profil",
                    index: 4,
                    isActive: currentIndex == 4,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required bool isActive,
    int? badgeCount,
  }) {
    final activeColor = const Color(0xFF008955);
    final inactiveColor = Colors.grey.shade600;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(0),
          onTap: () => onTap(index),
          // ignore: deprecated_member_use
          splashColor: activeColor.withOpacity(0.1),
          // ignore: deprecated_member_use
          highlightColor: activeColor.withOpacity(0.05),
          child: SizedBox(
            height: 85,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // ignore: deprecated_member_use
                        color:
                            isActive
                                // ignore: deprecated_member_use
                                ? activeColor.withOpacity(0.1)
                                : Colors.transparent,
                      ),
                      child: Icon(
                        isActive ? activeIcon : icon,
                        color: isActive ? activeColor : inactiveColor,
                        size: 26,
                      ),
                    ),
                    if (badgeCount != null && badgeCount > 0 && index == 3)
                      Positioned(
                        top: -8,
                        right: -8,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 20,
                            minHeight: 20,
                          ),
                          child: Center(
                            child: Text(
                              badgeCount > 9 ? '9+' : badgeCount.toString(),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Column(
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight:
                            isActive ? FontWeight.w600 : FontWeight.w500,
                        color: isActive ? activeColor : inactiveColor,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (isActive)
                      Container(
                        width: getTextWidth(label),
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF008955), Color(0xFF00C853)],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double getTextWidth(String text) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,

          height: 1.2,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.width + 3;
  }
}
