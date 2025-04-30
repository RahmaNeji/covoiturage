import 'package:covoiturage_mobile/screens/reset_password_email_screen.dart';
import 'package:covoiturage_mobile/screens/reset_password_phone_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  String? _selectedOption; // 'email' or 'phone'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _selectedOption = null;
            });
            Navigator.pop(context);
          },
        ),
        elevation: 0,
        backgroundColor: const Color.fromARGB(0, 255, 255, 255),
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SvgPicture.asset(
                'assets/logo_covoitX.svg',
                height: 80,
                // ignore: deprecated_member_use
                color: const Color(0xFF1ADE31),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                "Forgot Password",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: Text(
                "Select which contact details we should use to reset your password",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            _buildOptionTile(
              optionKey: 'email',
              icon: Icons.email_outlined,
              label: "Email",
              subtitle: "********@mail.com",
              onTap: () async {
                setState(() {
                  _selectedOption = 'email';
                });
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ResetPasswordEmailScreen(),
                  ),
                );
                setState(() {
                  _selectedOption = null;
                });
              },
            ),
            const SizedBox(height: 16),
            _buildOptionTile(
              optionKey: 'phone',
              icon: Icons.phone_outlined,
              label: "Phone Number",
              subtitle: "**** **** 2345",
              onTap: () async {
                setState(() {
                  _selectedOption = 'phone';
                });
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ResetPasswordPhoneScreen(),
                  ),
                );
                setState(() {
                  _selectedOption = null;
                });
              },
            ),
          ],
        ),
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
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF008955) : Colors.grey.shade300,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
          color: const Color.fromARGB(255, 255, 255, 255),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: const Color(0xFF008955),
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
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
