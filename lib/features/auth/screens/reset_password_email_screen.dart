import 'package:covoiturage_mobile/features/auth/screens/verification_code_screen.dart';
import 'package:covoiturage_mobile/features/auth/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResetPasswordEmailScreen extends StatefulWidget {
  final bool isFromSignIn;
  const ResetPasswordEmailScreen({super.key, required this.isFromSignIn});

  @override
  State<ResetPasswordEmailScreen> createState() =>
      _ResetPasswordEmailScreenState();
}

class _ResetPasswordEmailScreenState extends State<ResetPasswordEmailScreen> {
  final TextEditingController _emailController = TextEditingController();

  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFF008955);
  static const _borderColor = Color(0xFFB8B8B8);
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            _buildTitle(),
            const SizedBox(height: 15),
            _buildDescriptionText(),
            const SizedBox(height: 30),
            _buildEmailField(),
            const SizedBox(height: 10),
            _buildRememberPasswordText(),
            const Spacer(),
            _buildSendResetLinkButton(),
            const SizedBox(height: 40),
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
        onPressed: () => Navigator.pop(context),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: _textColor,
    );
  }

  Widget _buildTitle() {
    return Center(
      child: Text(
        "Reset Password",
        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return Text(
      "Don't worry! Please enter the email registered with your account. "
      "We'll send you a link to reset your password.",
      style: GoogleFonts.poppins(fontSize: 15, color: _greyTextColor),
    );
  }

  Widget _buildEmailField() {
    return Container(
      height: 60, // Changé de 55 à 60 pour matcher password
      width: 350, // Ajouté pour matcher password
      decoration: BoxDecoration(
        border: Border.all(color: _borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Icon(
              Icons.email_outlined,
              color: _primaryLightColor,
              size: 19,
            ),
          ),
          Expanded(
            child: TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: 'votre.email',
                hintStyle: GoogleFonts.poppins(
                  color: _greyTextColor,
                  fontSize: 13,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 20, // Augmenté de 18 à 20 pour matcher password
                ),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),
          Container(
            width: 1.5,
            height: 24,
            color: _borderColor,
          ), // Changé de 22 à 24
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Text(
              '@gmail.com',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRememberPasswordText() {
    return Center(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SignInScreen()),
          );
        },
        child: RichText(
          text: TextSpan(
            text: "Remembered password? ",
            style: GoogleFonts.poppins(fontSize: 13, color: _greyTextColor),
            children: [
              TextSpan(
                text: "Login to your account",
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: _primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSendResetLinkButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      VerificationCodeScreen(isFromSignIn: widget.isFromSignIn),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor, // Même couleur que le premier bouton
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          "Send Reset Link",
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
