import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/app_colors.dart';
import '../../../utils/helpers/orientation_lock.dart';
import '../../../viewmodels/login_provider.dart';
import '../../Constants/app_keys.dart';
import '../../models/request/loginorsignup_request.dart';
import '../../roots/app_routes.dart';
import '../../services/sharedpreferences_service.dart';
import '../../viewmodels/employee_profile_controller.dart';

class LoginOrSignupScreen extends StatefulWidget {
  const LoginOrSignupScreen({super.key});

  @override
  State<LoginOrSignupScreen> createState() => _LoginOrSignupScreenState();
}

class _LoginOrSignupScreenState extends State<LoginOrSignupScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLoginButtonEnabled = false;
  bool isPasswordVisible = false;

  void _updateLoginButtonState() {
    setState(() {
      isLoginButtonEnabled =
          _usernameController.text.isNotEmpty &&
          _passwordController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);

    return OrientationLock(
      child: Scaffold(
        body: Stack(
          children: [
            // Gradient background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF0D47A1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),

            // Glassmorphic card
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo / Icon
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.2),
                          ),
                          child: const Icon(
                            Icons.lock,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 20),

                        const Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Login to continue",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        const SizedBox(height: 30),

                        // Username field
                        _buildInputField(
                          hint: "Username",
                          controller: _usernameController,
                          icon: Icons.person_outline,
                          onChanged: (_) => _updateLoginButtonState(),
                        ),
                        const SizedBox(height: 20),

                        // Password field
                        _buildInputField(
                          hint: "Password",
                          controller: _passwordController,
                          icon: Icons.lock_outline,
                          obscureText: !isPasswordVisible,
                          suffix: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white70,
                            ),
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                          ),
                          onChanged: (_) => _updateLoginButtonState(),
                        ),
                        const SizedBox(height: 30),

                        // Gradient Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoginButtonEnabled
                                ? () async {
                                    FocusScope.of(context).unfocus();

                                    final loginRequest = LoginRequest(
                                      username: _usernameController.text.trim(),
                                      password: _passwordController.text.trim(),
                                    );

                                    try {
                                      // 1️⃣ Login
                                      final success = await loginProvider.login(
                                        loginRequest,
                                      );

                                      if (!success) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              loginProvider.errorMessage ??
                                                  "Login failed",
                                            ),
                                          ),
                                        );
                                        return;
                                      }

                                      // 2️⃣ Profile fetch
                                      final profileProvider =
                                          Provider.of<ProfileProvider>(
                                            context,
                                            listen: false,
                                          );
                                      await profileProvider.fetchProfile();

                                      final role =
                                          profileProvider
                                              .profile
                                              ?.designation
                                              .name ??
                                          "employee";
                                      final prefsService =
                                          await SharedPreferencesService.getInstance();
                                      await prefsService.setString(
                                        AppKeys.role,
                                        role,
                                      );

                                      // 3️⃣ Navigate to Dashboard with role
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppRoutes.dashboard,
                                        arguments: role,
                                      );
                                      print('Role sent to dashboard: ${role}');
                                    } catch (e) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Unexpected error occurred",
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                : null,
                            style:
                                ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                ).copyWith(
                                  backgroundColor:
                                      MaterialStateProperty.resolveWith((
                                        states,
                                      ) {
                                        if (states.contains(
                                          MaterialState.disabled,
                                        )) {
                                          return Colors.white24;
                                        }
                                        return null;
                                      }),
                                  elevation: MaterialStateProperty.all(0),
                                ),
                            child: Ink(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: loginProvider.isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.primary,
                                      ),
                                    )
                                  : const Text(
                                      "Login",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    bool obscureText = false,
    Widget? suffix,
    void Function(String)? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      cursorColor: AppColors.white,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        prefixIcon: Icon(icon, color: Colors.white70),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 1.5),
        ),
      ),
    );
  }
}
