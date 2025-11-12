import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/cart_controller.dart';
import '../models/product.dart';

class CartScreen extends StatelessWidget {
  final CartController controller = Get.put(CartController());

  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CART",
        style: TextStyle(
          color: Colors.orange[900],
          fontWeight: FontWeight.bold
        ),),
      ),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return const Center(
            child: Text(
              "Your cart is empty 🛒",
              style: TextStyle(fontSize: 18),
            ),
          );
        }
        Spacer();

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final Product product = controller.items[index];
                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)
                    ),
                    child: ListTile(
                      leading: Image.network(
                        product.image,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (c, o, s) => const Icon(Icons.image),
                      ),
                      title: Text(product.name),
                      subtitle: Text("₹${product.price.toStringAsFixed(2)}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => controller.removeFromCart(product),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    offset: const Offset(0, -2),
                    blurRadius: 6,
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() => Text(
                    "Total: ₹${controller.total.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  )),
                  ElevatedButton.icon(
                    onPressed: () {
                      Get.snackbar(
                        "Checkout",
                        "You have to pay ₹${controller.total.toStringAsFixed(2)}",
                        backgroundColor: Colors.white70,
                        colorText: Colors.orange[900],
                      );
                    },
                    icon: const Icon(Icons.payment),
                    label: const Text("Checkout"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[900],
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

