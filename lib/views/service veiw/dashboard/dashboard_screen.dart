import 'package:flutter/material.dart';
import 'package:provider/provider.dart' show Provider;
import 'package:svr_employe/services/sharedpreferences_service.dart';
import '../../../Constants/app_colors.dart';
import '../../../viewmodels/app_state_provider.dart';
import '../../delivery partner view/completed_order_list.dart';
import '../../delivery partner view/delivery_partner_home_screen.dart';
import 'accepted_screen.dart';
import 'complete_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'service_screen.dart';
import '../../../constants/app_keys.dart';

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int _selectedIndex = 0;
//   List<_NavItem> _navItems = [];

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final role = Provider.of<AppStateProvider>(context).role;
//     _setNavItems(role);
//   }

//   void _setNavItems(String role) {
//     if (role == "Delivery Partner") {
//       _navItems = [
//         _NavItem("Home", Icons.home, const DeliveryPartnerHomeScreen()),
//         _NavItem("Completed", Icons.list_alt_outlined, const CompletedOrdersScreen()),
//         _NavItem("Profile", Icons.person, const ProfileScreen()),
//       ];
//     } else {
//       _navItems = [
//         _NavItem("Home", Icons.home, const HomeScreen()),
//         _NavItem("Service", Icons.book_sharp, const ServiceScreen()),
//         _NavItem("Accepted", Icons.checklist, const AcceptedScreen()),
//         _NavItem("Completed", Icons.done_all, const CompletedScreen()),
//       ];
//     }
//   }

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_navItems.isEmpty) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       body: _navItems[_selectedIndex].screen,
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         selectedItemColor: AppColors.primary,
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         items: _navItems
//             .map(
//               (e) => BottomNavigationBarItem(
//                 icon: Icon(e.icon),
//                 label: e.label,
//               ),
//             )
//             .toList(),
//       ),
//     );
//   }
// }
// class _NavItem {
//   final String label;
//   final IconData icon;
//   final Widget screen;

//   _NavItem(this.label, this.icon, this.screen);
// }


class DashboardScreen extends StatefulWidget {
  final String? role; // optional bana diya
  const DashboardScreen({super.key, this.role});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  List<_NavItem> _navItems = [];
  String _role = "employee"; // default

  @override
  void initState() {
    super.initState();
    _initRole();
  }

  Future<void> _initRole() async {
    // 1️⃣ Pehle constructor se lo
    String? role = widget.role;

    // 2️⃣ Agar null hai to SharedPreferences se lo
    if (role == null) {
      final prefs = await SharedPreferencesService.getInstance();
      role = prefs.getString(AppKeys.role) ?? "employee";
    }

    setState(() {
      _role = role!;
      print("📌 Final role in dashboard: $_role");

      if (_role == "Delivery Partner") {
        _navItems = [
          _NavItem("Home", Icons.home, const DeliveryPartnerHomeScreen()),
          _NavItem("Completed", Icons.list_alt_outlined, const CompletedOrdersScreen()),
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

  @override
  Widget build(BuildContext context) {
    if (_navItems.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: _navItems[_selectedIndex].screen,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: _navItems
            .map(
              (e) => BottomNavigationBarItem(
                icon: Icon(e.icon),
                label: e.label,
              ),
            )
            .toList(),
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
