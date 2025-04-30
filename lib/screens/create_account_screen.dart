import 'package:covoiturage_mobile/screens/phone_verification_screen.dart';
import 'package:covoiturage_mobile/screens/sign_in_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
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
                    "Create an Account",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    children: [
                      const TextSpan(
                        text:
                            "Let’s get started! Enter your phone number\nto create your ",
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
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: "Full Name",
                  icon: Icons.person_outline,
                  controller: _nameController,
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  label: "Email",
                  icon: Icons.email_outlined,
                  controller: _emailController,
                  email: true,
                ),
                const SizedBox(height: 15),
                _buildPhoneField(),
                const SizedBox(height: 15),
                _buildPasswordField(
                  label: "Enter Your Password",
                  obscure: _obscurePassword1,
                  toggle:
                      () => setState(
                        () => _obscurePassword1 = !_obscurePassword1,
                      ),
                  controller: _password1Controller,
                ),
                const SizedBox(height: 15),
                _buildPasswordField(
                  label: "Confirm Your Password",
                  obscure: _obscurePassword2,
                  toggle:
                      () => setState(
                        () => _obscurePassword2 = !_obscurePassword2,
                      ),
                  controller: _password2Controller,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => const PhoneVerificationScreen(),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008955),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("or", style: GoogleFonts.poppins()),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.google, size: 20),
                    label: Text(
                      "Sign up with Gmail",
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: const BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account ? ",
                      style: GoogleFonts.poppins(color: Colors.black87),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF008955),
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => const SignInScreen(),
                                    ),
                                  );
                                },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool email = false,
  }) {
    return TextFormField(
      controller: controller,
      style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(
          color: const Color(0xFFA0A0A0),
          fontSize: 15,
        ),
        floatingLabelStyle: GoogleFonts.poppins(
          color: const Color(0xFF008955),
          fontWeight: FontWeight.w600,
        ),
        prefixIcon: Icon(icon, color: Colors.green),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFB8B8B8), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF008955), width: 2),
        ),
        errorStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.red),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "$label is required";
        if (email &&
            !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value)) {
          return "Enter a valid email";
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField({
    required String label,
    required bool obscure,
    required VoidCallback toggle,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(
          color: const Color(0xFFA0A0A0),
          fontSize: 15,
        ),
        floatingLabelStyle: GoogleFonts.poppins(
          color: const Color(0xFF008955),
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.green),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: toggle,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFB8B8B8), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF008955), width: 2),
        ),
        errorStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.red),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Password is required";
        if (label.contains("Confirm") && value != _password1Controller.text) {
          return "Passwords do not match";
        }
        return null;
      },
    );
  }

  Widget _buildPhoneField() {
    final focusNode = FocusNode();
    Color dividerColor = const Color(0xFFB8B8B8);

    return StatefulBuilder(
      builder: (context, setState) {
        focusNode.addListener(() {
          setState(() {
            dividerColor =
                focusNode.hasFocus
                    ? const Color(0xFF008955)
                    : const Color(0xFFB8B8B8);
          });
        });

        return TextFormField(
          focusNode: focusNode,
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: 'Phone Number',
            hintStyle: GoogleFonts.poppins(
              color: const Color(0xFFA0A0A0),
              fontSize: 15,
            ),
            prefixIcon: Padding(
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
                  SvgPicture.asset(
                    'assets/arrow_down.svg',
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(width: 8),
                  Container(height: 35, width: 2, color: dividerColor),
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
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: Color(0xFFB8B8B8),
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF008955), width: 2),
            ),
            errorStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.red),
          ),
          validator: (value) {
            if (value == null || value.isEmpty)
              // ignore: curly_braces_in_flow_control_structures
              return "Phone number is required";
            if (value.length < 8) return "Enter a valid phone number";
            return null;
          },
        );
      },
    );
  }
}
