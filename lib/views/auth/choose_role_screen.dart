import 'package:flutter/material.dart';
import 'package:svr_employe/views/auth/delivery_partener_login_screen.dart';
import 'package:svr_employe/views/auth/login_screen.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  String? selectedRole;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Top illustration / icon
                Icon(Icons.supervised_user_circle,
                    size: 100, color: Colors.blueGrey[700]),


                Text(
                  "Choose Your Role",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[900],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Continue as a Service Engineer or Delivery Partner",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.blueGrey[600],
                  ),
                ),

                const SizedBox(height: 50),

                _buildRoleButton(
                  title: "Service Engineer",
                  gradientColors: [Colors.blue.shade600, Colors.blueAccent],
                  icon: Icons.build_circle_rounded,
                  onTap: () {
                     Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginOrSignupScreen()),
                );
                  },
                ),

                const SizedBox(height: 25),

                _buildRoleButton(
                  title: "Delivery Partner",
                  gradientColors: [Colors.green.shade600, Colors.teal],
                  icon: Icons.delivery_dining_rounded,
                  onTap: () {
                     Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DeliveryPartenerLoginScreen()),
                );
                  },
                ),

                const SizedBox(height: 40),

                if (selectedRole != null)
                  AnimatedOpacity(
                    opacity: 1,
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      "You selected: $selectedRole",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Colors.indigo,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton({
    required String title,
    required List<Color> gradientColors,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: gradientColors.first.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: Icon(icon, size: 28, color: Colors.white),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
