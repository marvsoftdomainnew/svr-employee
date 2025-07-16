import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/roots/app_routes.dart';
import 'package:svr_employe/services/sharedpreferences_service.dart';
import 'package:svr_employe/utils/thems/app_theme.dart';
import 'package:svr_employe/viewmodels/app_state_provider.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefsService = await SharedPreferencesService.getInstance();


  runApp(MultiProvider(providers: [],
  child: MyApp(initialRoute: AppRoutes.login,),));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(builder: (context, appState, _) {
      return MaterialApp(
debugShowCheckedModeBanner: false,
title: "svr employe",
theme: AppTheme.lightTheme,
      )
    });
  }
}

