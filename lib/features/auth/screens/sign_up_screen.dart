import 'package:covoiturage_mobile/features/auth/screens/verification_code_screen.dart';
import 'package:covoiturage_mobile/features/auth/screens/sign_in_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:covoiturage_mobile/features/splash/screens/welcome_screen.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _password1Controller = TextEditingController();
  final _password2Controller = TextEditingController();
  final _phoneController = TextEditingController();

  UserRole _selectedRole = UserRole.passager;
  bool _obscurePassword1 = true;
  bool _obscurePassword2 = true;
  bool _isPhoneInvalid = false;

  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFF00C853);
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLogo(),
                _buildTitle(),
                const SizedBox(height: 15),
                _buildDescriptionText(),
                const SizedBox(height: 20),
                _buildRoleSelection(),
                const SizedBox(height: 20),
                _buildStyledField(
                  label: "Full Name",
                  icon: Icons.person_outline,
                  controller: _nameController,
                ),
                const SizedBox(height: 15),
                _buildStyledField(
                  label: "Email",
                  icon: Icons.email_outlined,
                  controller: _emailController,
                  isEmail: true,
                ),
                const SizedBox(height: 15),
                _buildPhoneField(),
                const SizedBox(height: 15),
                _buildStyledField(
                  label: "Enter Your Password",
                  icon: Icons.lock_outline,
                  controller: _password1Controller,
                  obscureText: _obscurePassword1,
                  toggleObscure:
                      () => setState(
                        () => _obscurePassword1 = !_obscurePassword1,
                      ),
                ),
                const SizedBox(height: 15),
                _buildStyledField(
                  label: "Confirm Your Password",
                  icon: Icons.lock_outline,
                  controller: _password2Controller,
                  obscureText: _obscurePassword2,
                  toggleObscure:
                      () => setState(
                        () => _obscurePassword2 = !_obscurePassword2,
                      ),
                ),
                const SizedBox(height: 20),
                _buildSignUpButton(),
                const SizedBox(height: 15),
                _buildDividerWithText(),
                const SizedBox(height: 15),
                _buildGoogleSignUpButton(),
                const SizedBox(height: 20), // Space before sign-in prompt
                _buildSignInPrompt(),
                const SizedBox(height: 15), // Bottom padding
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
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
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
          _primaryLightColor,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Center(
      child: Text(
        "Create an Account",
        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.poppins(fontSize: 16, color: _greyTextColor),
        children: [
          const TextSpan(
            text:
                "Let's get started! Please enter your details to set up your ",
          ),
          TextSpan(
            text: "CovoitX",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const TextSpan(text: " account"),
        ],
      ),
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              // Mettre à jour l'état seulement si le numéro est invalide
              if (_isPhoneInvalid) {
                _isPhoneInvalid =
                    _phoneController.text.isEmpty ||
                    _phoneController.text.length < 8;
              }
            });
          },
          child: TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            onChanged: (value) {
              setState(() {
                _isPhoneInvalid = value.isEmpty || value.length < 8;
              });
            },
            style: _inputTextStyle(),
            decoration: InputDecoration(
              hintText: 'Phone Number',
              hintStyle: _hintTextStyle(),
              prefixIcon: _buildPhonePrefixIcon(
                _isPhoneInvalid
                    ? _errorColor
                    : (_phoneController.text.isNotEmpty
                        ? _primaryColor
                        : _borderColor),
                _isPhoneInvalid ? 1.5 : 2.0,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              border: _inputBorder(),
              enabledBorder:
                  _isPhoneInvalid ? _errorBorder() : _enabledBorder(),
              focusedBorder:
                  _isPhoneInvalid ? _errorFocusedBorder() : _focusedBorder(),
              errorStyle: const TextStyle(height: 0, fontSize: 0),
              errorBorder: _errorBorder(),
              focusedErrorBorder: _errorFocusedBorder(),
              isDense: true,
            ),
            validator: _validatePhoneNumber,
          ),
        ),
        if (_isPhoneInvalid)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 4),
            child: Text(
              _validatePhoneNumber(_phoneController.text) ?? '',
              style: _errorTextStyle(),
            ),
          ),
      ],
    );
  }

  Widget _buildPhonePrefixIcon(Color dividerColor, double dividerWidth) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SvgPicture.asset(
              'assets/flag_tunisia.svg',
              width: 32,
              height: 24,
            ),
          ),
          const SizedBox(width: 10),
          SvgPicture.asset('assets/arrow_down.svg', width: 20, height: 20),
          const SizedBox(width: 8),
          Container(height: 35, width: dividerWidth, color: dividerColor),
          const SizedBox(width: 8),
          Text(
            "+216",
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildStyledField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool isEmail = false,
    bool obscureText = false,
    VoidCallback? toggleObscure,
  }) {
    return Focus(
      child: Builder(
        builder: (context) {
          Focus.of(context);
          return TextFormField(
            controller: controller,
            obscureText: obscureText,
            style: _inputTextStyle(),
            decoration: InputDecoration(
              labelText: label,
              labelStyle: _hintTextStyle(),
              floatingLabelStyle: _floatingLabelStyle(),
              prefixIcon: Icon(icon, color: _primaryColor),
              suffixIcon:
                  toggleObscure != null
                      ? IconButton(
                        icon: Icon(
                          obscureText ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: toggleObscure,
                      )
                      : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),
              border: _inputBorder(),
              enabledBorder: _enabledBorder(),
              focusedBorder: _focusedBorder(),
              errorBorder: _errorBorder(),
              focusedErrorBorder: _errorFocusedBorder(),
              errorStyle: _errorTextStyle(),
            ),
            validator: (value) {
              if (label.contains("Password") && label.contains("Confirm")) {
                return _validatePassword(value, label);
              }
              return _validateTextField(value, label, isEmail);
            },
          );
        },
      ),
    );
  }

  Widget _buildSignUpButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _handleSignUp,
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide.none,
          ),
          elevation: 0,
        ),
        child: Text(
          "Sign Up",
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildDividerWithText() {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text("or", style: GoogleFonts.poppins()),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }

  Widget _buildGoogleSignUpButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: const BorderSide(color: Color(0xFFB8B8B8), width: 1.5),
          backgroundColor: Colors.white,
          foregroundColor: _textColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/logo_google.png', width: 25, height: 25),
            const SizedBox(width: 12),
            Text(
              "Sign up with Google",
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: _textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignInPrompt() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: "Already have an account? ",
          style: GoogleFonts.poppins(color: _textColor),
          children: [
            TextSpan(
              text: "Sign In",
              style: GoogleFonts.poppins(
                color: _primaryColor,
                fontWeight: FontWeight.w600,
              ),
              recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Choisissez votre rôle",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildRoleOption(
                role: UserRole.passager,
                icon: Icons.person,
                label: "Passager",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildRoleOption(
                role: UserRole.conducteur,
                icon: Icons.drive_eta,
                label: "Conducteur",
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRoleOption({
    required UserRole role,
    required IconData icon,
    required String label,
  }) {
    final isSelected = _selectedRole == role;
    return InkWell(
      onTap: () => setState(() => _selectedRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: isSelected ? _primaryColor.withOpacity(0.1) : Colors.white,
          border: Border.all(
            color: isSelected ? _primaryColor : _borderColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? _primaryColor : _greyTextColor,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? _primaryColor : _greyTextColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _inputTextStyle() =>
      GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500);
  TextStyle _hintTextStyle() =>
      GoogleFonts.poppins(color: _hintTextColor, fontSize: 15);
  TextStyle _floatingLabelStyle() =>
      GoogleFonts.poppins(color: _primaryColor, fontWeight: FontWeight.w600);
  TextStyle _errorTextStyle() =>
      GoogleFonts.poppins(fontSize: 13, color: _errorColor);

  OutlineInputBorder _inputBorder() =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(8));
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

  String? _validateTextField(String? value, String label, bool isEmail) {
    // if (value == null || value.isEmpty) return "$label is required";
    // if (isEmail &&
    //     !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value)) {
    //   return "Enter a valid email";
    // }
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    // if (value == null || value.isEmpty) return "Phone number is required";
    // if (value.length < 8) return "Enter a valid phone number";
    return null;
  }

  String? _validatePassword(String? value, String label) {
    // if (value == null || value.isEmpty) return "Password is required";
    // if (label.contains("Confirm") && value != _password1Controller.text) {
    //   return "Passwords do not match";
    // }
    return null;
  }

  void _handleSignUp() {
    final isValid = _formKey.currentState!.validate();
    setState(() {
      _isPhoneInvalid =
          _phoneController.text.isEmpty || _phoneController.text.length < 8;
    });

    if (isValid && !_isPhoneInvalid) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (context) => VerificationCodeScreen(
                isFromSignIn: false,
                selectedRole: _selectedRole,
              ),
        ),
      );
    }
  }
}
