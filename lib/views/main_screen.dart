import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_store/controller/cart_controller.dart';
import 'package:pet_store/controller/location_controller.dart';
import 'package:pet_store/controller/product_controller.dart';
import 'package:pet_store/views/cart_screen.dart';
import 'package:pet_store/views/favourite_screen.dart';
import 'package:pet_store/views/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final productCtrl = Get.find<ProductController>();
  final cartCtrl = Get.find<CartController>();
  final locCtrl = Get.find<LocationController>();

  int _currentIndex = 0;
  final pages = [
    const HomeScreen(),
    FavoritesScreen(),
    CartScreen(),
    // Center(child: Text("Cart"),),
    Center(child: Text("Profile"),)
  ];


  @override
  void initState(){
    super.initState();
    locCtrl.requestAndFetchLocation();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.orange[900],
        unselectedItemColor: Colors.orange[200],
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: const Icon(Icons.favorite), label: 'Favourites'),
          BottomNavigationBarItem(icon: Stack(children: [ const Icon(Icons.shopping_cart), if (cartCtrl.count > 0) Positioned(right:0, child: CircleAvatar(radius:8, child: Text(cartCtrl.count.toString(), style: const TextStyle(fontSize:10)))) ]), label: 'Cart'),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (i) => setState(() => _currentIndex = i),
      )),
    );
  }
}

