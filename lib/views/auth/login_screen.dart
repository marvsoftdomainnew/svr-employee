import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../constants/app_colors.dart';
import '../../../utils/helpers/orientation_lock.dart';
import '../../../viewmodels/login_provider.dart';
import '../../Constants/app_keys.dart';
import '../../models/request/loginorsignup_request.dart';
import '../../roots/app_routes.dart';
import '../../services/sharedpreferences_service.dart';
import '../../viewmodels/app_state_provider.dart';
import '../../viewmodels/employee_profile_controller.dart';
import '../service veiw/dashboard/dashboard_screen.dart';

class LoginOrSignupScreen extends StatefulWidget {
  const LoginOrSignupScreen({super.key});

  @override
  State<LoginOrSignupScreen> createState() => _LoginOrSignupScreenState();
}

class _LoginOrSignupScreenState extends State<LoginOrSignupScreen>
    with SingleTickerProviderStateMixin {
  // Controllers
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Animation
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // State variables
  bool isLoginButtonEnabled = false;
  bool isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  late Animation<double> _scaleAnimation;

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.fastOutSlowIn,
          ),
        );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _animationController.forward();
  }

  void _updateLoginButtonState() {
    final isEnabled =
        _usernameController.text.trim().isNotEmpty &&
        _passwordController.text.trim().isNotEmpty;

    if (isEnabled != isLoginButtonEnabled) {
      setState(() => isLoginButtonEnabled = isEnabled);
    }
  }

  void _togglePasswordVisibility() {
    setState(() => isPasswordVisible = !isPasswordVisible);
  }

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);

    return OrientationLock(
      child: Scaffold(
        resizeToAvoidBottomInset:
            true, // 🔹 Allows scrolling when keyboard opens
        body: _buildBody(loginProvider),
      ),
    );
  }

  Widget _buildBody(LoginProvider loginProvider) {
    return Stack(
      children: [
        // Background image + gradient
        buildBackground(),

        // Foreground content
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            physics: const BouncingScrollPhysics(),
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // Important for scrolling
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        _buildHeader(),
                        const SizedBox(height: 50),
                        _buildLoginCard(loginProvider),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 Reusable background widget
  Widget buildBackground() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('lib/assets/bg.jpeg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.black.withOpacity(0.65),
              AppColors.black.withOpacity(0.55),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    );
  }

  Widget _buildContent(LoginProvider loginProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        _buildHeader(),
        const SizedBox(height: 50),
        _buildLoginCard(loginProvider),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Logo with glass effect
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              "lib/assets/images/svrlogo.png", // 🔹 apni image ka path yahan do
              fit: BoxFit.fill,
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Welcome text
        const Text(
          "Welcome Back",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Login to continue your journey",
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginCard(LoginProvider loginProvider) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildUsernameField(),
          const SizedBox(height: 20),
          _buildPasswordField(),
          const SizedBox(height: 32),
          _buildLoginButton(loginProvider),
        ],
      ),
    );
  }

  Widget _buildUsernameField() {
    return _buildInputField(
      hint: "Username",
      controller: _usernameController,
      icon: Icons.person_outline_rounded,
      keyboardType: TextInputType.text,
      onChanged: (_) => _updateLoginButtonState(),
    );
  }

  Widget _buildPasswordField() {
    return _buildInputField(
      hint: "Password",
      controller: _passwordController,
      icon: Icons.lock_outline_rounded,
      obscureText: !isPasswordVisible,
      keyboardType: TextInputType.visiblePassword,
      suffix: IconButton(
        icon: Icon(
          isPasswordVisible
              ? Icons.visibility_off_rounded
              : Icons.visibility_rounded,
          color: Colors.grey.shade600,
        ),
        onPressed: _togglePasswordVisibility,
      ),
      onChanged: (_) => _updateLoginButtonState(),
    );
  }

  Widget _buildInputField({
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffix,
    void Function(String)? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.grey.shade500,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: Icon(icon, color: Colors.grey.shade600, size: 22),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildLoginButton(LoginProvider loginProvider) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: isLoginButtonEnabled && !loginProvider.isLoading
            ? () => _handleLogin(loginProvider)
            : null,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.resolveWith<Color>((states) {
            if (states.contains(MaterialState.disabled)) {
              return AppColors.lightPrimary; // 🔹 Disabled color
            }
            return AppColors.primary; // 🔹 Enabled color
          }),
          foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          elevation: MaterialStateProperty.resolveWith<double>(
            (states) => states.contains(MaterialState.disabled) ? 0 : 8,
          ),
          shadowColor: MaterialStateProperty.all(
            AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: loginProvider.isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : const Text(
                "Login",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
      ),
    );
  }

  Future<void> _handleLogin(LoginProvider loginProvider) async {
    FocusScope.of(context).unfocus();

    final loginRequest = LoginRequest(
      username: _usernameController.text.trim(),
      password: _passwordController.text.trim(),
    );

    try {
      final success = await loginProvider.login(loginRequest);

      if (!mounted) return;

      if (!success) {
        _showErrorSnackBar(
          loginProvider.errorMessage ?? "Login failed. Please try again.",
        );
        return;
      }

      await _handleSuccessfulLogin();
    } catch (e) {
      if (!mounted) return;
      _showErrorSnackBar("An unexpected error occurred. Please try again.");
    }
  }

Future<void> _handleSuccessfulLogin() async {
  final profileProvider = Provider.of<ProfileProvider>(
    context,
    listen: false,
  );
  await profileProvider.fetchProfile();

  final role = profileProvider.profile?.designation.name ?? "employee";

  final prefsService = await SharedPreferencesService.getInstance();
  await prefsService.setBool(AppKeys.isLoggedIn, true);
  await prefsService.setString(AppKeys.role, role);

  context.read<AppStateProvider>().setUserRole(role);

  if (!mounted) return;

Navigator.of(context).pushAndRemoveUntil(
  MaterialPageRoute(builder: (_) => DashboardScreen(role: role)),
  (Route<dynamic> route) => false, // puri stack clear
);

}


  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}
