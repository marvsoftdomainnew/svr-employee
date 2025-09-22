import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/services/sharedpreferences_service.dart';
import 'package:svr_employe/utils/logger.dart';
import 'package:svr_employe/viewmodels/login_provider.dart';
import '../Constants/app_keys.dart';
import '../constants/api_constants.dart';
import '../roots/app_routes.dart';
import '../main.dart';

class ApiService {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
            },
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              // Load token from SharedPreferences
              final prefs = await SharedPreferencesService.getInstance();
              final token = prefs.getString(AppKeys.token);

              // Log Request
              appLog("📤 REQUEST → ${options.method} ${options.uri}");
              appLog("🔸 Headers: ${options.headers}");
              appLog("🔸 Data: ${options.data}");

              // Add Bearer token if available
              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
                appLog("🔐 Bearer Token attached   $token");
              }

              return handler.next(options);
            },

            onResponse: (response, handler) {
              appLog("✅ RESPONSE ← ${response.statusCode}");
              appLog("📦 Response Data: ${response.data}");
              return handler.next(response);
            },

            onError: (DioError e, handler) async {
              appLog(
                "❌ ERROR ← ${e.response?.statusCode} ${e.requestOptions.uri}",
              );
              appLog("🧯 Message: ${e.message}");
              appLog("📦 Error Data: ${e.response?.data}");

              if (e.response?.statusCode == 401) {
                final prefs = await SharedPreferencesService.getInstance();
                await prefs.clear();

                navigatorKey.currentState?.pushNamedAndRemoveUntil(
                  AppRoutes.login,
                  (route) => false,
                );
              }

              return handler.next(e);
            },
          ),
        );
}
