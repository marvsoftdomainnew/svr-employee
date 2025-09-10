import 'package:flutter/material.dart';
import 'package:svr_employe/views/auth/login_screen.dart';
import 'package:svr_employe/views/service%20veiw/dashboard/dashboard_screen.dart';
import 'package:svr_employe/views/service%20veiw/dashboard/profile_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return _buildPageRoute(LoginOrSignupScreen(), settings);
      // case AppRoutes.deliverylogin:
      //   return _buildPageRoute(DeliveryPartenerLoginScreen(), settings);
      case AppRoutes.dashboard:
        final role = settings.arguments as String? ?? "service_engineer";
        return _buildPageRoute(DashboardScreen(role: role), settings);

      case AppRoutes.profile:
        return _buildPageRoute(ProfileScreen(), settings);
      // case AppRoutes.chooserole:
      //   return _buildPageRoute(ChooseRoleScreen(), settings);
      default:
        return _buildPageRoute(LoginOrSignupScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(
    Widget screen,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Right to left
        const end = Offset.zero;
        const curve = Curves.ease;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
