import 'package:flutter/material.dart';
import 'complete_order_list.dart';
import 'delivery_partner_home_screen.dart';
import 'delivery_partner_profile_screen.dart';


class DeliveryPartnerDashboard extends StatefulWidget {
  const DeliveryPartnerDashboard({super.key});

  @override
  State<DeliveryPartnerDashboard> createState() => _DeliveryPartnerDashboardState();
}

class _DeliveryPartnerDashboardState extends State<DeliveryPartnerDashboard> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DeliveryPartnerHomeScreen(),
    CompletedOrdersScreen(),
    DeliveryPartnerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // edge-to-edge
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: "Deliverd"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
