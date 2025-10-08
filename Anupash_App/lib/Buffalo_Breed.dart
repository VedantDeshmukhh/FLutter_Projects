import 'package:flutter/material.dart';

class BuffaloBreedPage extends StatelessWidget {
  const BuffaloBreedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> buffaloBreeds = [
      {
        "name": "Murrah",
        "image": "assets/buffalos/murrah.jpg",
        "description":
        "High milk yielding buffalo breed.",
        "identification": "Jet black color, curled horns.",
        "location": "Haryana, Punjab.",
        "milkQuantity": "25 liters/day",
        "lifespan": "18 years",
        "price": "₹80,000 - ₹1,20,000",
      },
      {
        "name": "Jaffarabadi",
        "image": "assets/buffalos/jaffarabadi.jpg",
        "description": "Heavy built buffalo breed.",
        "identification": "Brownish black color, long horns.",
        "location": "Gujarat.",
        "milkQuantity": "15 liters/day",
        "lifespan": "15 years",
        "price": "₹70,000 - ₹1,00,000",
      },
      // Add other breeds similarly...
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextField(
          decoration: InputDecoration(
            hintText: "Search Buffalo Breed",
            prefixIcon: const Icon(Icons.search),
            suffixIcon: const Icon(Icons.filter_list),
            filled: true,
            fillColor: Colors.grey.shade200,
            contentPadding: const EdgeInsets.symmetric(vertical: 0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemCount: buffaloBreeds.length,
        itemBuilder: (context, index) {
          final breed = buffaloBreeds[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BuffaloDetailPage(
                    name: breed['name']!,
                    image: breed['image']!,
                    description: breed['description']!,
                    identification: breed['identification']!,
                    location: breed['location']!,
                    milkQuantity: breed['milkQuantity']!,
                    lifespan: breed['lifespan']!,
                    price: breed['price']!,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.asset(
                        breed['image']!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(16)),
                    ),
                    child: Text(
                      breed['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class BuffaloDetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final String identification;
  final String location;
  final String milkQuantity;
  final String lifespan;
  final String price;

  const BuffaloDetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.identification,
    required this.location,
    required this.milkQuantity,
    required this.lifespan,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.green.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(image),
              const SizedBox(height: 20),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              // Details with bold labels
              detailText('Description:', description),
              detailText('Identification:', identification),
              detailText('Location:', location),
              detailText('Milk Quantity:', milkQuantity),
              detailText('Lifespan:', lifespan),
              detailText('Price:', price),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 16, color: Colors.black),
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
