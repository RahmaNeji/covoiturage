import 'package:covoiturage_mobile/screens/verification_code_screen.dart';
import 'package:covoiturage_mobile/screens/sign_in_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'welcome_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _password1Controller = TextEditingController();
  final _password2Controller = TextEditingController();
  final _phoneController = TextEditingController();

  bool _obscurePassword1 = true;
  bool _obscurePassword2 = true;
  bool _isPhoneInvalid = false;

  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFF1ADE31);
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
                _buildLogo(),
                const SizedBox(height: 10),
                _buildTitle(),
                const SizedBox(height: 15),
                _buildDescriptionText(),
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
                const SizedBox(height: 20),
                _buildDividerWithText(),
                const SizedBox(height: 20),
                _buildGoogleSignUpButton(),
                const SizedBox(height: 20),
                _buildSignInPrompt(),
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
            text: "Let's get started! Enter your phone number\nto create your ",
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
    final focusNode = FocusNode();
    Color dividerColor = _borderColor;
    double dividerWidth = 1.5;

    return StatefulBuilder(
      builder: (context, setStateLocal) {
        focusNode.addListener(() {
          setStateLocal(() {
            if (_isPhoneInvalid) {
              dividerColor = _errorColor;
              dividerWidth = 1.5;
            } else if (focusNode.hasFocus) {
              dividerColor = _primaryColor;
              dividerWidth = 2.0;
            } else {
              dividerColor = _borderColor;
              dividerWidth = 1.5;
            }
          });
        });

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              focusNode: focusNode,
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
                prefixIcon: _buildPhonePrefixIcon(dividerColor, dividerWidth),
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
      },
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          side: const BorderSide(
            color: Color(0xFFB8B8B8),
            width: 1.5,
          ),
          backgroundColor: Colors.white,
          foregroundColor: _textColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CustomPaint(
                painter: GoogleLogoPainter(size: 24, thickness: 5.0),
              ),
            ),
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
                      Navigator.push(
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
    if (value == null || value.isEmpty) return "$label is required";
    if (isEmail &&
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) return "Phone number is required";
    if (value.length < 8) return "Enter a valid phone number";
    return null;
  }

  String? _validatePassword(String? value, String label) {
    if (value == null || value.isEmpty) return "Password is required";
    if (label.contains("Confirm") && value != _password1Controller.text) {
      return "Passwords do not match";
    }
    return null;
  }

  void _handleSignUp() {
    final isValid = _formKey.currentState!.validate();
    setState(() {
      _isPhoneInvalid =
          _phoneController.text.isEmpty || _phoneController.text.length < 8;
    });

    if (isValid && !_isPhoneInvalid) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (context) => const VerificationCodeScreen(isFromSignIn: false),
        ),
      );
    }
  }
}

class GoogleLogoPainter extends CustomPainter {
  final double size;
  final double thickness;

  GoogleLogoPainter({required this.size, this.thickness = 5.0});

  @override
  bool shouldRepaint(_) => true;

  @override
  void paint(Canvas canvas, Size size) {
    final length = this.size;
    final bounds = Offset.zero & Size.square(length);
    final center = bounds.center;
    final arcThickness = length / 4.5;
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = arcThickness;

    void drawArc(double startAngle, double sweepAngle, Color color) {
      final paint0 = paint..color = color;
      canvas.drawArc(bounds, startAngle, sweepAngle, false, paint0);
    }

    drawArc(3.5, 1.9, Colors.red);
    drawArc(2.5, 1.0, Colors.amber);
    drawArc(0.9, 1.6, Colors.green.shade600);
    drawArc(-0.18, 1.1, Colors.blue.shade600);

    canvas.drawRect(
      Rect.fromLTRB(
        center.dx,
        center.dy - (arcThickness / 2),
        bounds.centerRight.dx + (arcThickness / 2) - 4,
        bounds.centerRight.dy + (arcThickness / 2),
      ),
      paint
        ..color = Colors.blue.shade600
        ..style = PaintingStyle.fill
        ..strokeWidth = 0,
    );
  }
}
