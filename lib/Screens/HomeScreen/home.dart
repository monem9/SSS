import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:sss/Screens/HomeScreen/brandsWidgets/trending_brands_widget.dart';
import 'package:sss/Screens/HomeScreen/homeWidgets/banner_widget.dart';
import 'package:sss/Screens/HomeScreen/homeWidgets/carousel_dots.dart';
import 'package:sss/Screens/HomeScreen/homeWidgets/search_widget.dart';
import 'package:sss/Screens/HomeScreen/homeWidgets/section_buttons.dart';
import 'package:sss/Screens/homeScreen/productWidgets/products_widget.dart';

class HomeScreen extends StatelessWidget {
  int currentIndex = 0;

  HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionButtons().sectionButtonWidget(context),
                SizedBox(height: 12),
                SearchAndFilterBar().searchWidget(),
                SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CarouselSlider.builder(
                      itemCount: 2,
                      options: CarouselOptions(
                        onPageChanged: (index, carouselPageView) {
                          currentIndex = index;
                        },
                        height: 522,
                        viewportFraction: 1,
                        autoPlay: false,
                      ),
                      itemBuilder: (context, index, realIndex) {
                        if (index == 0) {
                          return HomeBanner();
                        }
                        return TrenDingBrandes().trendingBrandsWidget();
                      },
                    ),
                  ],
                ),

                CarouselIndicationDot().carouselDots(currentIndex),
                SizedBox(height: 16),
                Text(
                  'For You:',
                  style: GoogleFonts.dmSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0XFF2B2B2C),
                  ),
                ),
                SizedBox(height: 8),
                ProductWidgets(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
