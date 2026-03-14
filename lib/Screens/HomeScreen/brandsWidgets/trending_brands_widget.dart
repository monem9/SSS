import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sss/Screens/homeScreen/brandsWidgets/brands_widget.dart';
import 'package:sss/Utiles/lists.dart';

class TrenDingBrandes {
  Column trendingBrandsWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 5),
        Text(
          'Trending Brands',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 30,
            fontWeight: FontWeight.w900,
          ),
        ),
        // SizedBox(height: 4),
        Text(
          'Loved by the community, picked by us — these brands are changing the game from the ground up.',

          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0XFF3F3636),
          ),
        ),
        SizedBox(height: 12),
        BrandsWidget(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 60,
              width: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: countryIcons.length,
                itemBuilder: (context, index) {
                  return ClipOval(
                    child: Image.asset(
                      countryIcons[index],
                      width: 30,
                      height: 30,
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),

            Text(
              "Explore the Global Scene",
              style: GoogleFonts.poppins(
                color: Colors.blue,
                fontSize: 12,
                fontWeight: FontWeight.w300,
                decoration: TextDecoration.underline,
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 12, color: Color(0XFF656565)),
          ],
        ),
      ],
    );
  }
}
