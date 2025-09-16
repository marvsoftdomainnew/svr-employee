// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import 'package:svr_employe/roots/app_routes.dart';
// import 'package:svr_employe/roots/route_generator.dart';
// import 'package:svr_employe/services/sharedpreferences_service.dart';
// import 'package:svr_employe/utils/thems/app_theme.dart';
// import 'package:svr_employe/viewmodels/app_state_provider.dart';
// import 'package:svr_employe/viewmodels/employee_profile_controller.dart';
// import 'package:svr_employe/viewmodels/login_provider.dart';
// import 'package:svr_employe/viewmodels/service%20viewmodels/assigned_service_controller.dart';
// import 'package:svr_employe/viewmodels/service%20viewmodels/verify_service_send_otp_controller.dart';
// import 'package:svr_employe/viewmodels/service%20viewmodels/complete_service_controller.dart';
// import 'package:svr_employe/viewmodels/service%20viewmodels/verify_service_verify_otp_controller.dart';
// import 'package:svr_employe/viewmodels/delivery%20viewmodels/assigned_delivery_controller.dart';
// import 'Constants/app_keys.dart';
// import 'repositories/service repo/service_placeorder_repo.dart';
// import 'viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
// import 'viewmodels/delivery viewmodels/delivery_compelition_controller.dart';
// import 'viewmodels/delivery viewmodels/send_deliveryotp_controller.dart';
// import 'viewmodels/create_lead_controller.dart';
// import 'viewmodels/delivery viewmodels/warretny_registration_controller.dart';
// import 'viewmodels/lead_detail_controller.dart';
// import 'viewmodels/lead_list_controller.dart';
// import 'viewmodels/service viewmodels/cart_spare_parts_controller.dart';
// import 'viewmodels/delivery viewmodels/pickup_delivery_controller.dart';
// import 'viewmodels/service viewmodels/remove_cartitem_provider.dart';
// import 'viewmodels/service viewmodels/service_placeorder_controller.dart';
// import 'viewmodels/service viewmodels/spare_part_addtocart_controller.dart';
// import 'viewmodels/service viewmodels/spare_parts_controller.dart';
// import 'viewmodels/service viewmodels/update_quantity_controller.dart';
// import 'views/service veiw/dashboard/dashboard_screen.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       systemNavigationBarColor: Colors.transparent,
//       systemNavigationBarDividerColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//       systemNavigationBarIconBrightness: Brightness.dark,
//     ),
//   );
//   final prefsService = await SharedPreferencesService.getInstance();
//   final isLoggedIn = prefsService.getBool(AppKeys.isLoggedIn) ?? false;
//   final role = prefsService.getString(AppKeys.role) ?? 'employee';

//   final appStateProvider = await AppStateProvider.create();

//   runApp(
//     MultiProvider(
//       providers: [
//         Provider<SharedPreferencesService>.value(value: prefsService),
//         ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
//         ChangeNotifierProvider(create: (_) => AssignedServiceController()),
//         ChangeNotifierProvider(create: (_) => VerifyServiceSendOtpController()),
//         ChangeNotifierProvider(
//           create: (_) => VerifyServiceVerifyOtpController(),
//         ),
//         ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider()),
//         ChangeNotifierProvider(
//           create: (_) => ProfileProvider()..fetchProfile(),
//         ),
//         // ChangeNotifierProvider(create: (_) => AppStateProvider()),
//         ChangeNotifierProvider(create: (_) => AssignedDeliveryController()),
//         ChangeNotifierProvider(create: (_) => PickupDeliveryController()),
//         ChangeNotifierProvider(create: (_) => SparePartsProvider()),
//         ChangeNotifierProvider(create: (_) => SparePartAddToCartProvider()),
//         ChangeNotifierProvider(create: (_) => CartSparePartsController()),
//         ChangeNotifierProvider(create: (_) => UpdateCartQuantityController()),
//         ChangeNotifierProvider(create: (_) => RemoveCartItemController()),
//         ChangeNotifierProvider(create: (_) => DeliveryDetailsController()),
//         ChangeNotifierProvider(create: (_) => SendDeliveryotpController()),
//         ChangeNotifierProvider(create: (_) => DeliveryCompletionController()),
//         ChangeNotifierProvider(create: (_) => CompleteServiceController()),
//         ChangeNotifierProvider(create: (_) => CreateLeadController()),
//         ChangeNotifierProvider(create: (_) => LeadListController()),
//         ChangeNotifierProvider(create: (_) => LeadDetailController()),
//         ChangeNotifierProvider(create: (_) => WarrantyRegistrationProvider()),
//         ChangeNotifierProvider(
//           create: (_) =>
//               ServicePlaceOrderController(ServicePlaceOrderRepository()),
//         ),
//       ],
//       child: MyApp(isLoggedIn: isLoggedIn, role: role),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   final bool isLoggedIn;
//   final String role;

//   const MyApp({super.key, required this.isLoggedIn, required this.role});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppStateProvider>(
//       builder: (context, appState, _) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'SVR Employee',
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.lightTheme,
//           themeMode: appState.themeMode,
//           // ✅ conditionally initial route
//           initialRoute: isLoggedIn ? AppRoutes.dashboard : AppRoutes.login,
//           onGenerateRoute: (settings) {
//             if (settings.name == AppRoutes.dashboard) {
//               return MaterialPageRoute(
//                 builder: (_) => DashboardScreen(role: role),
//               );
//             }
//             // fallback to default route generator
//             return RouteGenerator.generateRoute(settings);
//           },
//         );
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/roots/app_routes.dart';
import 'package:svr_employe/roots/route_generator.dart';
import 'package:svr_employe/services/sharedpreferences_service.dart';
import 'package:svr_employe/utils/thems/app_theme.dart';
import 'package:svr_employe/viewmodels/app_state_provider.dart';
import 'package:svr_employe/viewmodels/employee_profile_controller.dart';
import 'package:svr_employe/viewmodels/login_provider.dart';
import 'package:svr_employe/viewmodels/service%20viewmodels/assigned_service_controller.dart';
import 'package:svr_employe/viewmodels/service%20viewmodels/verify_service_send_otp_controller.dart';
import 'package:svr_employe/viewmodels/service%20viewmodels/complete_service_controller.dart';
import 'package:svr_employe/viewmodels/service%20viewmodels/verify_service_verify_otp_controller.dart';
import 'package:svr_employe/viewmodels/delivery%20viewmodels/assigned_delivery_controller.dart';
import 'Constants/app_keys.dart';
import 'repositories/service repo/service_placeorder_repo.dart';
import 'viewmodels/delivery viewmodels/assigned_delivery_details_controller.dart';
import 'viewmodels/delivery viewmodels/delivery_compelition_controller.dart';
import 'viewmodels/delivery viewmodels/send_deliveryotp_controller.dart';
import 'viewmodels/create_lead_controller.dart';
import 'viewmodels/delivery viewmodels/warretny_registration_controller.dart';
import 'viewmodels/lead_detail_controller.dart';
import 'viewmodels/lead_list_controller.dart';
import 'viewmodels/service viewmodels/cart_spare_parts_controller.dart';
import 'viewmodels/delivery viewmodels/pickup_delivery_controller.dart';
import 'viewmodels/service viewmodels/remove_cartitem_provider.dart';
import 'viewmodels/service viewmodels/service_placeorder_controller.dart';
import 'viewmodels/service viewmodels/spare_part_addtocart_controller.dart';
import 'viewmodels/service viewmodels/spare_parts_controller.dart';
import 'viewmodels/service viewmodels/update_quantity_controller.dart';
import 'views/service veiw/dashboard/dashboard_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  final prefsService = await SharedPreferencesService.getInstance();
  final isLoggedIn = prefsService.getBool(AppKeys.isLoggedIn) ?? false;
  final savedRole = prefsService.getString(AppKeys.role) ?? 'employee';

  // Provider create
  final appStateProvider = await AppStateProvider.create();
  // 🔑 शुरू में saved role सेट करें
  appStateProvider.setUserRole(savedRole);

  runApp(
    MultiProvider(
      providers: [
        Provider<SharedPreferencesService>.value(value: prefsService),
        ChangeNotifierProvider<AppStateProvider>.value(value: appStateProvider),
        ChangeNotifierProvider(create: (_) => AssignedServiceController()),
        ChangeNotifierProvider(create: (_) => VerifyServiceSendOtpController()),
        ChangeNotifierProvider(create: (_) => VerifyServiceVerifyOtpController()),
        ChangeNotifierProvider<LoginProvider>(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()..fetchProfile()),
        ChangeNotifierProvider(create: (_) => AssignedDeliveryController()),
        ChangeNotifierProvider(create: (_) => PickupDeliveryController()),
        ChangeNotifierProvider(create: (_) => SparePartsProvider()),
        ChangeNotifierProvider(create: (_) => SparePartAddToCartProvider()),
        ChangeNotifierProvider(create: (_) => CartSparePartsController()),
        ChangeNotifierProvider(create: (_) => UpdateCartQuantityController()),
        ChangeNotifierProvider(create: (_) => RemoveCartItemController()),
        ChangeNotifierProvider(create: (_) => DeliveryDetailsController()),
        ChangeNotifierProvider(create: (_) => SendDeliveryotpController()),
        ChangeNotifierProvider(create: (_) => DeliveryCompletionController()),
        ChangeNotifierProvider(create: (_) => CompleteServiceController()),
        ChangeNotifierProvider(create: (_) => CreateLeadController()),
        ChangeNotifierProvider(create: (_) => LeadListController()),
        ChangeNotifierProvider(create: (_) => LeadDetailController()),
        ChangeNotifierProvider(create: (_) => WarrantyRegistrationProvider()),
        ChangeNotifierProvider(
          create: (_) =>
              ServicePlaceOrderController(ServicePlaceOrderRepository()),
        ),
      ],
      child: MyApp(isLoggedIn: isLoggedIn),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SVR Employee',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.lightTheme,
          themeMode: appState.themeMode,
          // ✅ अब सिर्फ login state fix है, role Provider से मिलेगा
          initialRoute: isLoggedIn ? AppRoutes.dashboard : AppRoutes.login,
          onGenerateRoute: (settings) {
            if (settings.name == AppRoutes.dashboard) {
              // 🔑 हमेशा current provider role से dashboard बनायें
              return MaterialPageRoute(
                builder: (_) => DashboardScreen(role: appState.userRole),
              );
            }
            return RouteGenerator.generateRoute(settings);
          },
        );
      },
    );
  }
}
