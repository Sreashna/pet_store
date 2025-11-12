import 'package:flutter/material.dart';
import 'dart:math';

class PaymentScreen extends StatefulWidget {
  final String productName;
  final double price;
  final String imageUrl;
  final String address;

  const PaymentScreen({
    super.key,
    required this.productName,
    required this.price,
    required this.imageUrl,
    required this.address,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isProcessing = false;

  Future<void> _simulatePayment() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 3));

    bool success = Random().nextBool();
    setState(() => _isProcessing = false);

    _showDialog(
      title: success ? "Payment Successful 🎉" : "Payment Failed ❌",
      message: success
          ? "Order confirmed for ${widget.productName}\nAmount: ₹${widget.price.toStringAsFixed(2)}"
          : "Transaction failed. Please try again.",
      color: success ? Colors.green : Colors.red,
    );
  }

  void _showDialog({required String title, required String message, required Color color}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Show product image & info
            Card(
              elevation: 3,
              child: Column(
                children: [
                  Image.network(widget.imageUrl, height: 180, width: double.infinity, fit: BoxFit.cover),
                  ListTile(
                    title: Text(widget.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Price: ₹${widget.price.toStringAsFixed(2)}"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _isProcessing
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
              onPressed: _simulatePayment,
              icon: const Icon(Icons.payment),
              label: Text("Proceed to Pay ₹${widget.price.toStringAsFixed(2)}"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
