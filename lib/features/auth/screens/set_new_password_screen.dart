import 'package:covoiturage_mobile/features/auth/screens/success_update_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;
  bool _isNewPasswordInvalid = false;
  bool _isConfirmPasswordInvalid = false;

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFF008955);
  static const _borderColor = Color(0xFFB8B8B8);
  static const _errorColor = Colors.red;
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildTitle(),
              const SizedBox(height: 15),
              _buildDescriptionText(),
              const SizedBox(height: 30),
              _buildNewPasswordField(),
              if (_isNewPasswordInvalid)
                _buildErrorText(
                  _validatePassword(
                        _newPasswordController.text,
                        "New password",
                      ) ??
                      '',
                ),
              const SizedBox(height: 15),
              _buildConfirmPasswordField(),
              if (_isConfirmPasswordInvalid)
                _buildErrorText(
                  _validateConfirmPassword(_confirmPasswordController.text) ??
                      '',
                ),
              const Spacer(),
              _buildUpdatePasswordButton(),
              const SizedBox(height: 40),
            ],
          ),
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
        "Create New Password",
        style: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: _textColor,
        ),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return Text(
      "Please set a strong password that you haven't used before, making sure it's different from your previous passwords.",
      style: GoogleFonts.poppins(fontSize: 15, color: _greyTextColor),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required bool obscureText,
    required String hintText,
    required VoidCallback onToggleVisibility,
    required bool isInvalid,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 60,
      width: 350,
      decoration: BoxDecoration(
        border: Border.all(
          color: isInvalid ? _errorColor : _borderColor,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Icon(
              Icons.lock_outlined,
              color: _primaryLightColor,
              size: 20,
            ),
          ),
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: obscureText,
              onChanged: onChanged,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: GoogleFonts.poppins(
                  color: _greyTextColor,
                  fontSize: 14,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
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
            color: isInvalid ? _errorColor : _borderColor,
          ),
          SizedBox(
            width: 60,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: _greyTextColor,
                size: 20,
              ),
              onPressed: onToggleVisibility,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorText(String error) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, top: 4),
      child: Text(
        error,
        style: GoogleFonts.poppins(fontSize: 13, color: _errorColor),
      ),
    );
  }

  Widget _buildNewPasswordField() {
    return _buildPasswordField(
      controller: _newPasswordController,
      obscureText: _obscureNewPassword,
      hintText: 'Enter new password',
      onToggleVisibility:
          () => setState(() => _obscureNewPassword = !_obscureNewPassword),
      isInvalid: _isNewPasswordInvalid,
      onChanged: (value) {
        setState(() {
          _isNewPasswordInvalid =
              _validatePassword(value, "New password") != null;
        });
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return _buildPasswordField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      hintText: 'Confirm new password',
      onToggleVisibility:
          () => setState(
            () => _obscureConfirmPassword = !_obscureConfirmPassword,
          ),
      isInvalid: _isConfirmPasswordInvalid,
      onChanged: (value) {
        setState(() {
          _isConfirmPasswordInvalid = _validateConfirmPassword(value) != null;
        });
      },
    );
  }

  Widget _buildUpdatePasswordButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _isNewPasswordInvalid =
                _validatePassword(
                  _newPasswordController.text,
                  "New password",
                ) !=
                null;
            _isConfirmPasswordInvalid =
                _validateConfirmPassword(_confirmPasswordController.text) !=
                null;
          });

          if (!_isNewPasswordInvalid && !_isConfirmPasswordInvalid) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SuccessUpdatePasswordScreen(),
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
          elevation: 0,
        ),
        child: Text(
          "Update Password",
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  String? _validatePassword(String? value, String fieldName) {
    if (value == null || value.isEmpty) return "Please enter your new password";
    if (value.length < 6) {
      return "Password should be at least 6 characters long";
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please confirm your new password";
    }
    if (value != _newPasswordController.text) {
      return "Passwords don't match. Please try again.";
    }
    return null;
  }
}
