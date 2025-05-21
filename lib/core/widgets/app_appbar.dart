import 'package:covoiturage_mobile/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onActionPressed;
  final bool isNotification;

  const AppAppbar({
    super.key,
    required this.title,
    this.isNotification = true,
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
              height: 40,
              colorFilter: const ColorFilter.mode(
                Color(0xFF00C853),
                BlendMode.srcIn,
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
        isNotification
            ? Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: onActionPressed ?? () {},
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: AppColors.primaryLightColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Color(0xFF008955),
                        size: 24,
                      ),
                    ),
                    Positioned(
                      top: -4,
                      right: -4,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '3',
                            style: TextStyle(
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
              ),
            )
            : Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: onActionPressed ?? () {},
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: AppColors.primaryLightColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.settings,
                    color: Color(0xFF008955),
                    size: 24,
                  ),
                ),
              ),
            ),
      ],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}
