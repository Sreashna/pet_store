import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_store/views/product_detail_screen.dart';
import '../controller/cart_controller.dart';
import '../controller/location_controller.dart';
import '../controller/product_controller.dart';
import '../widgets/banner_widget.dart';
import '../widgets/category_tile.dart';
import '../widgets/product_card.dart';
import 'category_product_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProductController>();
    final cc = Get.find<CartController>();
    final lc = Get.find<LocationController>();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Happy Tails',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 23,
                color: Colors.orange[900],
              ),
            ),
            Obx(() => Text(
              lc.currentLocation.value,
              style: const TextStyle(fontSize: 12),
            )),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔍 Search Box
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search...',
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: pc.searchProducts,
              ),
            ),

            // 🧠 Show search results only when user types
            Obx(() {
              if (pc.searchResults.isEmpty) {
                return const SizedBox(); // 🔕 Hide list if nothing typed
              }

              return ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: pc.searchResults.length,
                itemBuilder: (context, index) {
                  final p = pc.searchResults[index];
                  return ListTile(
                    leading: Image.network(
                      p.image,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(p.name),
                    subtitle: Text("₹${p.price}"),
                    onTap: () {
                      // 🧭 Navigate to product details
                      Get.to(() => ProductDetailsScreen(product: p));
                    },
                  );
                },
              );
            }),

            const SizedBox(height: 13),

            const BannerWidget(),
            const SizedBox(height: 10),

            // 🐾 Categories
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Categories',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            SizedBox(
              height: 130,
              child: Obx(() => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: pc.categories.length,
                itemBuilder: (context, i) {
                  final c = pc.categories[i];
                  return CategoryTile(
                    category: c,
                    onTap: () {
                      Get.to(() => CategoryProductsScreen(category: c));
                    },
                  );
                },
              )),
            ),

            // 💥 Special Deals
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Special Deals',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Obx(() {
              final deals = pc.specialDeals;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: deals.length,
                itemBuilder: (context, idx) {
                  final p = deals[idx];
                  return ProductCard(product: p, onAdd: () => cc.addToCart(p));
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}


