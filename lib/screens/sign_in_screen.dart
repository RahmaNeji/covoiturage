import 'package:covoiturage_mobile/screens/create_account_screen.dart';
import 'package:covoiturage_mobile/screens/enable_location_screen.dart';
import 'package:covoiturage_mobile/screens/forgot_password_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'welcome_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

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
                const SizedBox(height: 25),
                _buildEmailField(),
                const SizedBox(height: 15),
                _buildPasswordField(),
                const SizedBox(height: 10),
                _buildRememberMeAndForgotPassword(),
                const SizedBox(height: 10),
                _buildSignInButton(),
                const SizedBox(height: 20),
                _buildDividerWithText(),
                const SizedBox(height: 20),
                _buildGoogleSignInButton(),
                const SizedBox(height: 20),
                _buildSignUpPrompt(),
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
          Navigator.push(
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
        "Sign in to your account",
        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.poppins(fontSize: 16, color: _greyTextColor),
        children: [
          const TextSpan(text: "Hi, Welcome back! Sign in to your "),
          TextSpan(
            text: "CovoitX",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const TextSpan(text: " account to continue your journey."),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: _inputTextStyle(),
      decoration: InputDecoration(
        labelText: "Email",
        labelStyle: _hintTextStyle(),
        floatingLabelStyle: _floatingLabelStyle(),
        prefixIcon: Icon(Icons.email_outlined, color: _primaryColor),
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
      validator: (value) => _validateEmail(value),
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: _inputTextStyle(),
      decoration: InputDecoration(
        labelText: "Password",
        labelStyle: _hintTextStyle(),
        floatingLabelStyle: _floatingLabelStyle(),
        prefixIcon: Icon(Icons.lock_outline, color: _primaryColor),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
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
      validator: (value) => _validatePassword(value),
    );
  }

  Widget _buildRememberMeAndForgotPassword() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
              value: _rememberMe,
              activeColor: _primaryColor,
              onChanged: (value) => setState(() => _rememberMe = value!),
            ),
            Text(
              "Remember me",
              style: GoogleFonts.poppins(
                color: _greyTextColor,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (context) => const ForgotPasswordScreen(isFromSignIn: true),
              ),
            );
          },
          child: Text(
            "Forgot Password?",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignInButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EnableLocationScreen(),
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
          "Sign In",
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

  Widget _buildGoogleSignInButton() {
  return SizedBox(
    width: double.infinity,
    child: OutlinedButton(
      onPressed: () {
        // Implémentez la connexion Google ici
      },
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
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: CustomPaint(
              painter: GoogleLogoPainter(size: 24),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            "Sign in with Google",
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget _buildSignUpPrompt() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: "Don't have an account? ",
          style: GoogleFonts.poppins(color: _textColor),
          children: [
            TextSpan(
              text: "Sign Up",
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
                          builder: (context) => const CreateAccountScreen(),
                        ),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Email is required";
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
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
}

class GoogleLogoPainter extends CustomPainter {
  final double size;

  const GoogleLogoPainter({required this.size});

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & Size.square(this.size);
    final center = bounds.center;
    final arcThickness = this.size / 4.5;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = arcThickness;

    // Dessiner les arcs avec les couleurs officielles de Google
    void drawArc(double startAngle, double sweepAngle, Color color) {
      canvas.drawArc(
        bounds,
        startAngle,
        sweepAngle,
        false,
        paint..color = color,
      );
    }

    drawArc(3.5, 1.9, const Color(0xFFEA4335)); // Rouge Google
    drawArc(2.5, 1.0, const Color(0xFFFBBC05)); // Jaune Google
    drawArc(0.9, 1.6, const Color(0xFF34A853)); // Vert Google
    drawArc(-0.18, 1.1, const Color(0xFF4285F4)); // Bleu Google

    // Dessiner le rectangle bleu (optimisé)
    canvas.drawRect(
      Rect.fromLTRB(
        center.dx,
        center.dy - (arcThickness / 2),
        bounds.centerRight.dx + (arcThickness / 2) - 4,
        bounds.centerRight.dy + (arcThickness / 2),
      ),
      paint
        ..color = const Color(0xFF4285F4)
        ..style = PaintingStyle.fill
        ..strokeWidth = 0, // Supprime les bordures parasites
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}