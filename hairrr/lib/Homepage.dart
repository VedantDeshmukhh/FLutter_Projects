import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Good Morning, Albert'),
        actions: [
          IconButton(
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              icon: const Icon(Icons.person))
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          buildServiceCard(context, 'Hair Cut', 'Fresh fades, clean cuts.', '/slot'),
          buildServiceCard(context, 'Shaving', 'Smooth and sharp shaves.', '/slot'),
          buildServiceCard(context, 'Creambath', 'Relax and refresh your scalp.', '/slot'),
          buildServiceCard(context, 'Hair Coloring', 'Style your hair with colors.', '/slot'),
        ],
      ),
    );
  }

  Widget buildServiceCard(BuildContext context, String title, String desc, String route) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
