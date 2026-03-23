import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CarouselWidget extends StatelessWidget {
  const CarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(height: 180, autoPlay: true),
      items: ["assets/images/banner1.jpg", "assets/images/banner2.jpg"].map((
        image,
      ) {
        return Image.asset(image, fit: BoxFit.cover, width: double.infinity);
      }).toList(),
    );
  }
}
