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
import 'Constants/app_keys.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefsService = await SharedPreferencesService.getInstance();

  final isLoggedIn = prefsService.getBool(AppKeys.isLoggedIn) ?? false;
  final initialRoute = isLoggedIn ? AppRoutes.dashboard : AppRoutes.chooserole;

  final appStateProvider = await AppStateProvider.create();

  runApp(
    MultiProvider(
      providers: [
        Provider<SharedPreferencesService>.value(value: prefsService),
        ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
        ChangeNotifierProvider(create: (_) => OrderController(),),
        ChangeNotifierProvider(create: (_) => SendOtpController()),
        ChangeNotifierProvider(create: (_) => VerifyOtpController()),
        ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider(),),
        ChangeNotifierProvider(create: (_) => ProfileProvider()..fetchProfile()),
      ],
      child: MyApp(initialRoute: initialRoute),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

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
          initialRoute: initialRoute,
          onGenerateRoute: RouteGenerator.generateRoute,
        );
      },
    );
  }
}
