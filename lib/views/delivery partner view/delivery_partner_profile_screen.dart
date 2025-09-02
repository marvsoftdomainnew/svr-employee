import 'package:flutter/material.dart';

class DeliveryPartnerProfileScreen extends StatelessWidget {
  const DeliveryPartnerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade100,
              child: const Icon(Icons.person, size: 60, color: Colors.blue),
            ),
          ),
          const SizedBox(height: 20),
          const Center(child: Text("Ravi Kumar", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          const Center(child: Text("Delivery Partner")),
          const Divider(height: 40),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.blue),
            title: const Text("Phone"),
            subtitle: const Text("+91 98765 43210"),
          ),
          ListTile(
            leading: const Icon(Icons.directions_bike, color: Colors.blue),
            title: const Text("Vehicle"),
            subtitle: const Text("Bike - UP14 AB 1234"),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
