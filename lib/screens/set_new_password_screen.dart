import 'package:covoiturage_mobile/screens/success_update_password_screen.dart';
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

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  static const _primaryColor = Color(0xFF008955);
  static const _borderColor = Color(0xFFB8B8B8);
  static const _hintTextColor = Color(0xFFA0A0A0);
  static const _errorColor = Colors.red;
  static const _textColor = Colors.black87;
  static const _greyTextColor = Color(0xFF707070);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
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
                const SizedBox(height: 15),
                _buildConfirmPasswordField(),
                const SizedBox(height: 30),
                _buildUpdatePasswordButton(),
                const SizedBox(height: 30),
              ],
            ),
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
        onPressed: () {
          Navigator.pop(context); // Retour simple à l'écran précédent
        },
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
      "Please set a strong password that is different from any passwords you have used before.",
      style: GoogleFonts.poppins(
        fontSize: 15,
        color: _greyTextColor,
        height: 1.5,
      ),
      textAlign: TextAlign.left,
    );
  }

  Widget _buildNewPasswordField() {
    return TextFormField(
      controller: _newPasswordController,
      obscureText: _obscureNewPassword,
      style: _inputTextStyle(),
      decoration: InputDecoration(
        labelText: "New password",
        labelStyle: _hintTextStyle(),
        floatingLabelStyle: _floatingLabelStyle(),
        prefixIcon: Icon(Icons.lock_outline, color: _primaryColor, size: 20),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureNewPassword ? Icons.visibility_off : Icons.visibility,
            color: _hintTextColor,
            size: 20,
          ),
          onPressed:
              () => setState(() => _obscureNewPassword = !_obscureNewPassword),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        border: _inputBorder(),
        enabledBorder: _enabledBorder(),
        focusedBorder: _focusedBorder(),
        errorBorder: _errorBorder(),
        focusedErrorBorder: _errorFocusedBorder(),
        errorStyle: _errorTextStyle(),
        hintText: "Enter at least 6 characters",
        hintStyle: _hintTextStyle(),
      ),
      validator: (value) => _validatePassword(value, "New password"),
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      style: _inputTextStyle(),
      decoration: InputDecoration(
        labelText: "Confirm new password",
        labelStyle: _hintTextStyle(),
        floatingLabelStyle: _floatingLabelStyle(),
        prefixIcon: Icon(Icons.lock_outline, color: _primaryColor, size: 20),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
            color: _hintTextColor,
            size: 20,
          ),
          onPressed:
              () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword,
              ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        border: _inputBorder(),
        enabledBorder: _enabledBorder(),
        focusedBorder: _focusedBorder(),
        errorBorder: _errorBorder(),
        focusedErrorBorder: _errorFocusedBorder(),
        errorStyle: _errorTextStyle(),
        hintText: "Re-enter your new password",
        hintStyle: _hintTextStyle(),
      ),
      validator: (value) => _validateConfirmPassword(value),
    );
  }

  Widget _buildUpdatePasswordButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.push(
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

  TextStyle _inputTextStyle() => GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: _textColor,
  );

  TextStyle _hintTextStyle() =>
      GoogleFonts.poppins(color: _hintTextColor, fontSize: 15);

  TextStyle _floatingLabelStyle() => GoogleFonts.poppins(
    color: _primaryColor,
    fontWeight: FontWeight.w600,
    fontSize: 15,
  );

  TextStyle _errorTextStyle() =>
      GoogleFonts.poppins(fontSize: 13, color: _errorColor);

  OutlineInputBorder _inputBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: _borderColor, width: 1.5),
  );

  OutlineInputBorder _enabledBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: _borderColor, width: 1.5),
  );

  OutlineInputBorder _focusedBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: _primaryColor, width: 2),
  );

  OutlineInputBorder _errorBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: _errorColor, width: 1.5),
  );

  OutlineInputBorder _errorFocusedBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: _errorColor, width: 2),
  );
}
