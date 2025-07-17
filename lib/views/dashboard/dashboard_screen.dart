import 'package:flutter/material.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import 'package:svr_employe/views/dashboard/profile_screen.dart';
import 'package:svr_employe/views/dashboard/rejected_screen.dart';
import 'accepted_screen.dart';
import 'complete_screen.dart';
import 'orders_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 2;

  final List<Widget> _screens = const [
    AcceptedScreen(),
    RejectedScreen(),
    OrdersScreen(),
    CompletedScreen(),
    ProfileScreen(),
  ];

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.check_circle_outline, label: 'Accepted'),
    _NavItem(icon: Icons.cancel_outlined, label: 'Rejected'),
    _NavItem(icon: Icons.receipt_long_outlined, label: 'Services'),
    _NavItem(icon: Icons.done_all, label: 'Completed'),
    _NavItem(icon: Icons.person_outline, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_selectedIndex],
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: height*0.06,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(60),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_navItems.length, (index) {
              final isSelected = index == _selectedIndex;
              final item = _navItems[index];

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(2000),
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 0),
                    curve: Curves.easeInOut,
                    width: isSelected ? 40 : 36, // smaller size
                    height: isSelected ? 40 : 36,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(200),
                    ),
                    child: Icon(
                      item.icon,
                      color: isSelected
                          ? AppColors.white
                          : Colors.grey[600],
                      size: isSelected ? 24 : 20,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}
