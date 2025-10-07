import 'package:flutter/material.dart';

class BreedDetailPage extends StatelessWidget {
  const BreedDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: const [
                    Text("ANUPASH",
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold)),
                    Text("Know the Breed, Empower the Field",
                        style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.pets, size: 80),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: const [
                    Text("Breed Name: Murrah Buffalo",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Text("Description: High milk yielding buffalo breed."),
                    SizedBox(height: 10),
                    Text("Identification: Jet black color, curled horns."),
                    SizedBox(height: 10),
                    Text("Location: Haryana, Punjab."),
                    SizedBox(height: 10),
                    Text("Milk Quantity: 25 liters/day"),
                    SizedBox(height: 10),
                    Text("Lifespan: 18 years"),
                    SizedBox(height: 10),
                    Text("Price: ₹80,000 - ₹1,20,000"),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
