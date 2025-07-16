import 'package:flutter/material.dart';
import 'package:svr_employe/views/dashboard/profile_screen.dart';
import 'package:svr_employe/views/dashboard/rejected_screen.dart';
import 'accepted_screen.dart';
import 'complete_screen.dart';
import 'orders_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<DashboardScreen> {
  int _selectedIndex = 2;

  final List<Widget> _screens = const [
    AcceptedScreen(),
    RejectedScreen(),
    OrdersScreen(),
    CompletedScreen(),
    ProfileScreen(),
  ];

  final List<IconData> _icons = [
    Icons.check_circle_outline,
    Icons.cancel_outlined,
    Icons.receipt_long_outlined,
    Icons.done_all,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_selectedIndex],
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.pink[50],
              borderRadius: BorderRadius.circular(35),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_icons.length, (index) {
                bool isSelected = index == _selectedIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: isSelected
                        ? const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                    )
                        : null,
                    child: Icon(
                      _icons[index],
                      color: isSelected ? Colors.white : Colors.black,
                      size: 24,
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}