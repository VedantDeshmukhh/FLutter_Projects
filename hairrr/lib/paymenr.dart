import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text("Pay with Card",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(decoration: const InputDecoration(labelText: 'Card Number')),
            const SizedBox(height: 12),
            TextField(decoration: const InputDecoration(labelText: 'Expiry Date')),
            const SizedBox(height: 12),
            TextField(decoration: const InputDecoration(labelText: 'CVC')),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/booking'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding:
                const EdgeInsets.symmetric(horizontal: 80, vertical: 14),
              ),
              child: const Text("Pay Now"),
            )
          ],
        ),
      ),
    );
  }
}
