import 'package:flutter/material.dart' hide CarouselController;
import 'package:carousel_slider/carousel_slider.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> bannerImages = [
      "https://romsnraks.com/cdn/shop/files/web_1_50c20a48-5271-45bd-8e68-b03657e8fc4d.jpg?v=1758372066&width=1920",
      "https://robspetfood.com.au/wp-content/uploads/2020/07/Robs-Pet-Food-Banner-Product-7-20-2.jpg",
      "https://thumbs.dreamstime.com/b/cute-dog-two-kittens-parrot-bird-white-background-pet-shop-banner-design-various-domestic-animals-perfect-ads-pet-cute-388601399.jpg",
    ];

    return CarouselSlider(
      items: bannerImages
          .map(
            (url) => ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            url,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Container(color: Colors.grey[300]),
          ),
        ),
      )
          .toList(),
      options: CarouselOptions(
        height: 180,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.9,
      ),
    );
  }
}
