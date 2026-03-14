import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sss/Providers/signInProvider.dart';
import 'package:sss/Screens/SignUpScreen/mail_phone_buttons.dart';
import 'package:sss/Screens/SignUpScreen/text_field.dart';
import 'package:sss/Screens/SignUpScreen/welcome_section_widgets.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 17,
                    height: 22,
                    child: Icon(Icons.arrow_back_ios, color: Colors.black),
                  ),
                ),

                const SizedBox(height: 20),

                WelcomeSection().welcomeSection(),
                const SizedBox(height: 25),
                MailPhoneButtons().mailPhoneButtonWidget(),

                const SizedBox(height: 30),

                textField(
                  icon: 'assets/icons/mail.svg',
                  hint: "E-mail\nemail@example.com",
                  controller: emailController,
                  iconHeight: 16.2,
                  iconWidth: 18,
                ),
                textField(
                  icon: 'assets/icons/lock.svg',
                  hint: "Password\n**********",
                  controller: passwordController,
                  obscure: hidePassword,
                  iconHeight: 18,
                  iconWidth: 15.3,
                  suffix: IconButton(
                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 14,
                    ),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  width: 285,
                  child: Text(
                    "Password must include a number, a letter, and a special character.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Color(0XFF61636F),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.8,
                      height: 1.7,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                GestureDetector(
                  onTap:
                      emailController.text.isEmpty ||
                          passwordController.text.isEmpty
                      ? null
                      : () {
                          SignInMethods().loginMethod(
                            emailController.text,
                            passwordController.text,
                            context,
                          );
                        },
                  child: Container(
                    width: 297,
                    height: 75,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors:
                            emailController.text.isEmpty ||
                                passwordController.text.isEmpty
                            ? [Color(0XFFE4E4E4), Color(0XFF808080)]
                            : [Color(0XFF5AB0FF), Color(0XFF0079FF)],
                      ),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Center(
                      child: Text(
                        "Next",
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color:
                              emailController.text.isEmpty ||
                                  passwordController.text.isEmpty
                              ? Color(0XFF5D5D5D)
                              : Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Text.rich(
                  TextSpan(
                    text: "Don't have an account? ",
                    style: GoogleFonts.poppins(
                      color: Color(0XFF61636F),
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),

                    children: [
                      TextSpan(
                        text: "SignUp",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          color: Color(0XFF61636F),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textField({
    required String icon,
    required String hint,
    required double iconHeight,
    required double iconWidth,
    required TextEditingController controller,
    bool obscure = false,
    Widget? suffix,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        width: 299,
        height: 67,
        child: TextField(
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          onChanged: (v) {
            setState(() {});
          },
          controller: controller,
          obscureText: obscure,
          readOnly: onTap != null,
          onTap: onTap,
          decoration: InputDecoration(
            hintStyle: GoogleFonts.poppins(
              color: Color(0XFFC7C7C7),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            hintText: hint,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(60),
              borderSide: BorderSide(color: Color(0xFF737373).withOpacity(0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(60),
              borderSide: BorderSide(color: Color(0xFF737373).withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(60),
              borderSide: BorderSide(color: Color(0xFF737373).withOpacity(0.1)),
            ),
            prefixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: 16),
                TweenAnimationBuilder<Color?>(
                  tween: ColorTween(
                    begin: Colors.grey,
                    end: controller.text.isEmpty
                        ? Color(0XFF797979)
                        // ? Color(0XFF797979).withOpacity(0.5)
                        : const Color(0XFF0079FF),
                  ),
                  duration: const Duration(seconds: 2),
                  builder: (context, color, child) {
                    return SvgPicture.asset(
                      icon,
                      width: iconWidth,
                      height: iconHeight,
                      colorFilter: ColorFilter.mode(color!, BlendMode.srcIn),
                    );
                  },
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  height: 17,
                  width: 1,
                  color: Color(0XFFDDDDDD),
                ),
              ],
            ),
            suffixIcon: suffix,
          ),
        ),
      ),
    );
  }
}
