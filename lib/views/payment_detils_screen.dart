import 'package:flutter/material.dart';

import 'order_success.dart';

class PaymentDetailsScreen extends StatelessWidget {
  final String productName;
  final double price;
  final String imageUrl;

  const PaymentDetailsScreen({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _couponCard(),
            const SizedBox(height: 16),
            _paymentMethods(),
            const SizedBox(height: 16),
            _orderSummary(context),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderSuccessScreen(
                      productName: productName,
                      price: price,
                      imageUrl: imageUrl,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                "Pay ₹${price.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- UI Helper Widgets ----------------

  Widget _couponCard() {
    return Card(
      child: ListTile(
        title: const Text("Offer & Coupons"),
        subtitle: const Text("MULTIKART10 — Save ₹200!"),
        trailing: const Icon(Icons.local_offer, color: Colors.redAccent),
      ),
    );
  }

  Widget _paymentMethods() {
    final methods = ["Cash On Delivery", "Debit/Credit Card", "Wallets", "Net Banking"];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Payment Method", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...methods.map(
              (m) => Card(
            child: ListTile(
              leading: const Icon(Icons.payment),
              title: Text(m),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _orderSummary(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                height: 60,
                width: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  const Text("Subtotal (incl. tax):"),
                  Text(
                    "₹${price.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
