import 'package:flutter/material.dart';

class ChooseSlotPage extends StatelessWidget {
  const ChooseSlotPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> times = [
      "09:00 AM",
      "10:00 AM",
      "12:00 PM",
      "02:00 PM",
      "04:00 PM",
      "06:00 PM",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Choose Your Slot")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Choose Your Time",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: times.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(times[index]),
                      trailing: ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/payment'),
                        child: const Text("Book Now"),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
