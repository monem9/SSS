import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrandsTile {
  ListTile brandsItem(String image, String name, String description) {
    return ListTile(
      contentPadding: EdgeInsets.all(0),
      leading: CircleAvatar(radius: 30, backgroundImage: AssetImage(image)),
      title: Text(
        name,
        style: GoogleFonts.dmSans(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
      subtitle: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            description,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              color: Color(0XFF8F8F8F),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              'More',
              style: GoogleFonts.poppins(
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: Color(0XFF0079FF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
