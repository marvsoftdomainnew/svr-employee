import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:svr_employe/services/sharedpreferences_service.dart';
import '../../../Constants/app_colors.dart';
import '../../delivery partner view/completed_order_list.dart';
import '../../delivery partner view/delivery_partner_home_screen.dart';
import 'accepted_screen.dart';
import 'complete_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'service_screen.dart';
import '../../../constants/app_keys.dart';

class DashboardScreen extends StatefulWidget {
  final String? role; // optional bana diya
  const DashboardScreen({super.key, this.role});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  List<_NavItem> _navItems = [];
  String role = "employee"; // default
  DateTime? _lastBackPressed; // ✅ double back timing

  @override
  void initState() {
    super.initState();
    _initRole();
  }

  Future<void> _initRole() async {
    String? role = widget.role;
    if (role == null) {
      final prefs = await SharedPreferencesService.getInstance();
      role = prefs.getString(AppKeys.role) ?? "employee";
    }

    setState(() {
      role = role!;
      print("📌 Final role in dashboard: $role");

      if (role == "Delivery Partner") {
        _navItems = [
          _NavItem("Home", Icons.home, const DeliveryPartnerHomeScreen()),
          _NavItem(
            "Completed",
            Icons.list_alt_outlined,
            const CompletedOrdersScreen(),
          ),
          _NavItem("Profile", Icons.person, const ProfileScreen()),
        ];
      } else {
        _navItems = [
          _NavItem("Home", Icons.home, const HomeScreen()),
          _NavItem("Service", Icons.book_sharp, const ServiceScreen()),
          _NavItem("Accepted", Icons.checklist, const AcceptedScreen()),
          _NavItem("Completed", Icons.done_all, const CompletedScreen()),
        ];
      }
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // ✅ WillPopScope handler
  Future<bool> _onWillPop() async {
    DateTime now = DateTime.now();
    if (_lastBackPressed == null ||
        now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
      _lastBackPressed = now;
      Fluttertoast.showToast(
        msg: "Press back again to exit",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black87,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return false;
    }
    exit(0); 
  }

  @override
  Widget build(BuildContext context) {
    if (_navItems.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return WillPopScope(
      onWillPop: _onWillPop, // ✅ wrap Scaffold
      child: Scaffold(
        body: _navItems[_selectedIndex].screen,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: _navItems
              .map(
                (e) =>
                    BottomNavigationBarItem(icon: Icon(e.icon), label: e.label),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final Widget screen;

  _NavItem(this.label, this.icon, this.screen);
}
