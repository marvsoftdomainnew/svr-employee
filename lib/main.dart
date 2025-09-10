import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/roots/app_routes.dart';
import 'package:svr_employe/roots/route_generator.dart';
import 'package:svr_employe/services/sharedpreferences_service.dart';
import 'package:svr_employe/utils/thems/app_theme.dart';
import 'package:svr_employe/viewmodels/app_state_provider.dart';
import 'package:svr_employe/viewmodels/employee_profile_controller.dart';
import 'package:svr_employe/viewmodels/login_provider.dart';
import 'package:svr_employe/viewmodels/order_controller.dart';
import 'package:svr_employe/viewmodels/send_otp_controller.dart';
import 'package:svr_employe/viewmodels/verify_otp_controller.dart';
import 'package:svr_employe/viewmodels/assigned_delivery_controller.dart';
import 'package:svr_employe/views/dashboard/dashboard_screen.dart';
import 'Constants/app_keys.dart';
import 'viewmodels/cart_spare_parts_controller.dart';
import 'viewmodels/pickup_delivery_controller.dart';
import 'viewmodels/spare_part_addtocart_controller.dart';
import 'viewmodels/spare_parts_controller.dart';
import 'viewmodels/update_quantity_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefsService = await SharedPreferencesService.getInstance();
  final isLoggedIn = prefsService.getBool(AppKeys.isLoggedIn) ?? false;
final role = prefsService.getString(AppKeys.role) ?? 'employee';

  final appStateProvider = await AppStateProvider.create();

  runApp(
    MultiProvider(
      providers: [
        Provider<SharedPreferencesService>.value(value: prefsService),
        ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
        ChangeNotifierProvider(create: (_) => OrderController()),
        ChangeNotifierProvider(create: (_) => SendOtpController()),
        ChangeNotifierProvider(create: (_) => VerifyOtpController()),
        ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()..fetchProfile()),
        ChangeNotifierProvider(create: (_) => AssignedDeliveryController()),
        ChangeNotifierProvider(create: (_) => PickupDeliveryController()),
        ChangeNotifierProvider(create:  (_) => SparePartsProvider()),
        ChangeNotifierProvider(create: (_) => SparePartAddToCartProvider()),
        ChangeNotifierProvider(create: (_) => CartSparePartsController()),
        ChangeNotifierProvider(create:  (_) => UpdateCartQuantityController()),
      ],
      child: MyApp(
        isLoggedIn: isLoggedIn,
        role: role,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String role;

  const MyApp({super.key, required this.isLoggedIn, required this.role});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SVR Employee',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: appState.themeMode,
          // ✅ conditionally initial route
          initialRoute: isLoggedIn ? AppRoutes.dashboard : AppRoutes.login,
          onGenerateRoute: (settings) {
            if (settings.name == AppRoutes.dashboard) {
              return MaterialPageRoute(
                builder: (_) => DashboardScreen(role: role),
              );
            }
            // fallback to default route generator
            return RouteGenerator.generateRoute(settings);
          },
        );
      },
    );
  }
}
