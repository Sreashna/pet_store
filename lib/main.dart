import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_store/views/moj.dart';
import 'package:pet_store/views/splash_screen.dart';

import 'controller/cart_controller.dart';
import 'controller/favourites_controller.dart';
import 'controller/location_controller.dart';
import 'controller/product_controller.dart';


void main() {
  Get.put(ProductController());
  Get.put(CartController());
  Get.put(LocationController());
  Get.put(FavouritesController());
  runApp(const PetStoreApp());
}

class PetStoreApp extends StatelessWidget {
  const PetStoreApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Store',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const SplashScreen(),
      // home: ChatScreen(),
    );
  }
}
