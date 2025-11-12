import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pet_store/controller/favourites_controller.dart';
import 'package:pet_store/views/product_detail_screen.dart';
import '../models/product.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class FavoritesScreen extends StatelessWidget {
  FavoritesScreen({super.key});

  final FavouritesController favController = Get.find<FavouritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites",
        style: TextStyle(
          color: Colors.orange
        ),),
      ),
      body: Obx(() {
        if (favController.favouriteProducts.isEmpty) {
          return const Center(
            child: Text(
              "No favorites added yet!",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemCount: favController.favouriteProducts.length,
          itemBuilder: (_, index) {
            final Product product = favController.favouriteProducts[index];
            return GestureDetector(
              onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                clipBehavior: Clip.hardEdge,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Image.network(
                          product.image,
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 140,
                            color: Colors.grey[200],
                            child: const Icon(Icons.image, size: 40),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () => favController.toggleFavourite(product),
                            child: Obx(() => CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Icon(
                                favController.isFavourite(product)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.red,
                              ),
                            )),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '₹${product.price.toStringAsFixed(0)}',
                            style: TextStyle(
                                color: Colors.green[700],
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              RatingBarIndicator(
                                rating: product.rating,
                                itemBuilder: (_, __) =>
                                const Icon(Icons.star, color: Colors.amber),
                                itemCount: 5,
                                itemSize: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(product.rating.toString(),
                                  style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
