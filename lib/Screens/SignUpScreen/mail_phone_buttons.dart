import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MailPhoneButtons {
  Row mailPhoneButtonWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            Text(
              "Email Address",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Container(height: 3, width: 40, color: Color(0XFF0079FF)),
          ],
        ),
        const SizedBox(width: 30),
        Column(
          children: [
            Text(
              "Phone Number",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Color(0XFF2B2B2C),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 3,
              width: 40,
              // color: Color(0XFF0079FF),
            ),
          ],
        ),
      ],
    );
  }
}
