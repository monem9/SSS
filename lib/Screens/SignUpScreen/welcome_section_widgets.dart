import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeSection {
  Column welcomeSection() {
    return Column(
      children: [
        Text(
          "Welcome!",
          style: GoogleFonts.poppins(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: Color(0XFF2B2B2C),
          ),
        ),
        const SizedBox(height: 15),
        Container(
          width: 309,
          child: Text.rich(
            TextSpan(
              text:
                  "Please complete the required information, and then press the ",
              style: GoogleFonts.poppins(
                color: Color(0XFF61636F),
                height: 2,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                // fontStyle: FontStyle.medium,
                letterSpacing: 0.9,
              ),

              children: [
                TextSpan(
                  text: "Next",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0XFF61636F),
                    letterSpacing: 0.9,
                  ),
                ),
                TextSpan(
                  text: " button",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0XFF61636F),
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
