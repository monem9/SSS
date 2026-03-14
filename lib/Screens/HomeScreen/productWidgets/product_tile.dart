import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductTils {
  ClipRRect productTile(String image, String price, String name) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Stack(
        children: [
          Image.asset(image, fit: BoxFit.cover),
          Positioned(
            bottom: 12,
            left: 12,
            child: Row(
              children: [
                Container(
                  width: 19,
                  height: 19,
                  child: Image.asset(
                    'assets/images/brandLogo.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  name,
                  style: GoogleFonts.dmSans(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 4),
                Text(
                  price,
                  style: GoogleFonts.dmSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
