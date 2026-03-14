import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            'assets/images/model.png',
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Emerging Designers',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 33,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          'Explore small businesses and discover unique, one-of-a-kind looks.',

          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0XFF3F3636),
          ),
        ),
        SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0XFF001226),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Container(
            width: 160,
            height: 46,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shop Now',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),

                SizedBox(width: 4),
                Icon(Icons.arrow_forward, size: 22, color: Colors.white),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
