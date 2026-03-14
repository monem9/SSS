import 'package:flutter/material.dart';

class CarouselIndicationDot {
  Row carouselDots(int currentIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: List.generate(2, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? 12 : 6,
          height: currentIndex == index ? 12 : 6,
          decoration: BoxDecoration(
            color: currentIndex == index ? Colors.blue : Colors.grey,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
