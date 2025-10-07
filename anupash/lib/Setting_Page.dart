import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            leading: Icon(Icons.person),
            title: Text("Edit Profile"),
          ),
          const ListTile(
            leading: Icon(Icons.lock),
            title: Text("Security"),
          ),
          const ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notifications"),
          ),
          const ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text("Privacy"),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.subscriptions),
            title: Text("My Subscription"),
          ),
          const ListTile(
            leading: Icon(Icons.help),
            title: Text("Help & Support"),
          ),
          const ListTile(
            leading: Icon(Icons.policy),
            title: Text("Terms and Policies"),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.report),
            title: Text("Report a Problem"),
          ),
          const ListTile(
            leading: Icon(Icons.add),
            title: Text("Add Account"),
          ),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text("Log Out"),
          ),
        ],
      ),
    );
  }
}
