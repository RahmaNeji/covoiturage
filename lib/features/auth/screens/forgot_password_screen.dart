import 'package:covoiturage_mobile/core/constants/app_colors.dart';
import 'package:covoiturage_mobile/features/auth/screens/reset_password_phone_screen.dart';
import 'package:covoiturage_mobile/features/auth/screens/reset_password_email_screen.dart';
import 'package:covoiturage_mobile/features/auth/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final bool isFromSignIn;
  const ForgotPasswordScreen({super.key, required this.isFromSignIn});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String? _selectedOption; // 'email' or 'phone'

  static const _borderColor = Color(0xFFB8B8B8);
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // <-- fond blanc ici
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLogo(),
            const SizedBox(height: 10),
            _buildTitle(),
            const SizedBox(height: 15),
            _buildDescriptionText(),
            const SizedBox(height: 32),
            _buildOptionTile(
              optionKey: 'email',
              icon: Icons.email_outlined,
              label: "Email",
              subtitle: "********@mail.com",
              onTap: _handleEmailOptionTap,
            ),
            const SizedBox(height: 16),
            _buildOptionTile(
              optionKey: 'phone',
              icon: Icons.phone_outlined,
              label: "Phone Number",
              subtitle: "+216  ** *** ***",
              onTap: _handlePhoneOptionTap,
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(""),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          setState(() => _selectedOption = null);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const SignInScreen()),
          );
        },
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: _textColor,
    );
  }

  Widget _buildLogo() {
    return Center(
      child: SvgPicture.asset(
        'assets/logo_covoitX.svg',
        height: 80,
        colorFilter: const ColorFilter.mode(
          AppColors.primaryLightColor,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Center(
      child: Text(
        "Forgot Password",
        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return Center(
      child: Text(
        "Select which contact details we should use to reset your password",
        style: GoogleFonts.poppins(fontSize: 15, color: _greyTextColor),
        textAlign: TextAlign.left,
      ),
    );
  }

  Widget _buildOptionTile({
    required String optionKey,
    required IconData icon,
    required String label,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final bool isSelected = _selectedOption == optionKey;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : _borderColor,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.primaryColor,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _greyTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleEmailOptionTap() async {
    setState(() => _selectedOption = 'email');
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder:
            (context) =>
                ResetPasswordEmailScreen(isFromSignIn: widget.isFromSignIn),
      ),
    );
    setState(() => _selectedOption = null);
  }

  Future<void> _handlePhoneOptionTap() async {
    setState(() => _selectedOption = 'phone');
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder:
            (context) =>
                ResetPasswordPhoneScreen(isFromSignIn: widget.isFromSignIn),
      ),
    );
    setState(() => _selectedOption = null);
  }
}
