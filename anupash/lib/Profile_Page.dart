import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("assets/profile.jpg"),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.camera_alt, color: Colors.black),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: const InputDecoration(labelText: "Name"),
              controller: TextEditingController(text: "Vedant"),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Email"),
              controller:
              TextEditingController(text: "123@gmail.com"),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
              controller: TextEditingController(text: "********"),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Date of Birth"),
              controller: TextEditingController(text: "09-03-2006"),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Country/Region"),
              controller: TextEditingController(text: "India"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade100
              ),
              child: const Text("Save Changes",style: TextStyle(color: Colors.black),),
            )
          ],
        ),
      ),
    );
  }
}
