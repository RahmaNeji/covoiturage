// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:covoiturage_mobile/core/controllers/user_role_controller.dart';
import 'package:covoiturage_mobile/features/auth/screens/set_new_password_screen.dart';
import 'package:covoiturage_mobile/core/widgets/app_navigation.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';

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

class _VerificationCodeScreenState extends State<VerificationCodeScreen>
    with SingleTickerProviderStateMixin {
  static const _primaryColor = Color(0xFF008955);
  static const _borderColor = Color(0xFFB8B8B8);
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  bool _isResendEnabled = false;
  int _resendCountdown = 30;
  Timer? _timer;
  final UserRoleController _userRoleCtrl = Get.find();
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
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

  void _handleVerificationSuccess() {
    if (widget.selectedRole != null) {
      _userRoleCtrl.setRole(widget.selectedRole!);
    }
    Get.offAll(() => const AppNavigation());
  }

  void _showSuccessDialog() {
    _animationController.forward();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(24),
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icône animée
                ScaleTransition(
                  scale: CurvedAnimation(
                    parent: _animationController,
                    curve: Curves.easeOutBack,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFE5F8F0),
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      color: Color(0xFF008955),
                      size: 50,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Titre
                Text(
                  "Account Verified!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF008955),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),

                // Description
                Text(
                  widget.isFromSignIn
                      ? "Your account has been successfully verified. You can now reset your password and log in."
                      : "Your account has been successfully verified. You can now enjoy all the features of CovoitX.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),

                // Bouton "Continue"
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _handleVerificationSuccess,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008955),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 5,
                      shadowColor: const Color(0xFF008955).withOpacity(0.4),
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
        );
      },
    );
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
            const SizedBox(height: 30),
            _buildResendCodeSection(),
            const Spacer(),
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
        onPressed: () => Get.back(),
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
          height: 55,
          width: 55,
        ),
        focusedPinTheme: defaultPinTheme.copyWith(
          height: 55,
          width: 55,
          decoration: defaultPinTheme.decoration!.copyWith(
            border: Border.all(color: _primaryColor, width: 2.5),
          ),
        ),
        separatorBuilder: (index) => const SizedBox(width: 15),
        onCompleted: (pin) {
          debugPrint("Code entered: $pin");
          // Simulate verification success after code entry
          if (pin.length == 5) {
            _showSuccessDialog();
          }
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
              backgroundColor: _isResendEnabled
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
            Get.off(() => const SetNewPasswordScreen());
          } else {
            _showSuccessDialog();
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