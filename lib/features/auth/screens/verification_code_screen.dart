// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:covoiturage_mobile/features/auth/screens/set_new_password_screen.dart';
import 'package:covoiturage_mobile/core/widgets/app_navigation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';
import 'package:covoiturage_mobile/core/providers/user_role_provider.dart';
import 'package:provider/provider.dart';

class VerificationCodeScreen extends StatefulWidget {
  final bool isFromSignIn;
  final UserRole? selectedRole;

  const VerificationCodeScreen({
    super.key,
    required this.isFromSignIn,
    this.selectedRole,
  });

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  static const _primaryColor = Color(0xFF008955);
  static const _borderColor = Color(0xFFB8B8B8);
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  bool _isResendEnabled = false;
  int _resendCountdown = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startResendTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() {
          _resendCountdown--;
          _isResendEnabled = false;
        });
      } else {
        _timer?.cancel();
        setState(() => _isResendEnabled = true);
      }
    });
  }

  void _handleResendCode() {
    setState(() {
      _isResendEnabled = false;
      _resendCountdown = 30;
    });
    _startResendTimer();
    debugPrint("Code resent");
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        border: Border.all(color: _borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
    );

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
            _buildPinInput(defaultPinTheme),
            const SizedBox(height: 30), // Espace après les cases de code
            _buildResendCodeSection(), // Section "Didn't receive..." placée ici
            const Spacer(), // Pousse le bouton Verify en bas
            _buildVerifyButton(),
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
        icon: const Icon(Icons.arrow_back, color: _textColor),
        onPressed: () => Navigator.pop(context),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildTitle() {
    return Center(
      child: Text(
        "Verification Code",
        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return Text(
      "Let's verify your account!\n"
      "We've sent you a 5-digit code. "
      "Please enter it below to complete your verification.",
      style: GoogleFonts.poppins(fontSize: 15, color: _greyTextColor),
      textAlign: TextAlign.left,
    );
  }

  Widget _buildPinInput(PinTheme defaultPinTheme) {
    return Center(
      child: Pinput(
        length: 5,
        defaultPinTheme: defaultPinTheme.copyWith(
          height: 55, // Réduit de 60 à 55 (-8%)
          width: 55, // Réduit de 60 à 55 (-8%)
        ),
        focusedPinTheme: defaultPinTheme.copyWith(
          height: 55, // Même hauteur réduite
          width: 55, // Même largeur réduite
          decoration: defaultPinTheme.decoration!.copyWith(
            border: Border.all(color: _primaryColor, width: 2.5),
          ),
        ),
        separatorBuilder:
            (index) => const SizedBox(width: 15), // Réduit de 15 à 13
        onCompleted: (pin) {
          debugPrint("Code entered: $pin");
        },
      ),
    );
  }

  Widget _buildResendCodeSection() {
    return Center(
      child: Column(
        children: [
          Text(
            "Didn't receive the code?",
            style: GoogleFonts.poppins(fontSize: 14, color: _greyTextColor),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _isResendEnabled ? _handleResendCode : null,
            style: OutlinedButton.styleFrom(
              foregroundColor: _primaryColor,
              side: BorderSide(
                color: _isResendEnabled ? _primaryColor : Colors.grey.shade300,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              backgroundColor:
                  _isResendEnabled
                      // ignore: duplicate_ignore
                      // ignore: deprecated_member_use
                      ? _primaryColor.withOpacity(0.05)
                      : Colors.transparent,
            ),
            icon: Icon(
              Icons.refresh,
              size: 18,
              color: _isResendEnabled ? _primaryColor : _greyTextColor,
            ),
            label: Text(
              _isResendEnabled
                  ? "Resend Code"
                  : "Resend in $_resendCountdown s",
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifyButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (widget.isFromSignIn) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SetNewPasswordScreen()),
            );
          } else {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder:
                  (context) => Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFE5F8F0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.verified,
                              color: Color(0xFF008955),
                              size: 60,
                            ),
                          ),
                          const SizedBox(height: 24),

                          Text(
                            "Account Verified!",
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF008955),
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 16),

                          Text(
                            "Your account has been successfully verified. You can now book rides or share your car with confidence. Enjoy!",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 24),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                Navigator.of(context).pop();
                                if (widget.selectedRole != null) {
                                  context.read<UserRoleProvider>().setRole(
                                    widget.selectedRole!,
                                  );
                                }
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const AppNavigation(),
                                  ),
                                  (route) => false,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF008955),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                elevation: 5,
                                shadowColor: const Color(
                                  0xFF008955,
                                ).withOpacity(0.4),
                              ),
                              child: Text(
                                "Continue",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          "Verify Code",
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
