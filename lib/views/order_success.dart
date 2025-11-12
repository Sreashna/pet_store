import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String productName;
  final double price;
  final String imageUrl;

  const OrderSuccessScreen({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100),
              const SizedBox(height: 20),
              const Text(
                "Order Placed Successfully!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your order is processed and will be shipped soon.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(imageUrl, height: 120, fit: BoxFit.cover),
              ),
              const SizedBox(height: 12),
              Text(productName, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text("Total Paid: ₹${price.toStringAsFixed(2)}"),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                ),
                child: const Text("Track Order"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
