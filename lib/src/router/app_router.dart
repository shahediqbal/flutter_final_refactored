import 'package:flutter/material.dart';
import 'package:TradeZentrum/app/services/secure_storage_instance.dart';
import 'package:go_router/go_router.dart';
import 'package:TradeZentrum/app/screens/splash_page.dart';
import 'package:TradeZentrum/app/screens/login_page.dart';
import 'package:TradeZentrum/app/screens/home/home_page.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';

import 'package:TradeZentrum/app/screens/down_activity_task_page.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/up_activity_task_page.dart';
import 'package:TradeZentrum/app/screens/update_password_page.dart';
import 'package:TradeZentrum/app/screens/mobile_number_verify_page.dart';
import 'package:TradeZentrum/app/screens/checklist_page.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

// Global key for navigation
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// GoRouter configuration
final goRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    // === ROOT ===
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => const InternetConnectivity(
        child: SplashPage(),
      ),
    ),

    // === ROUTES ===
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) {
        final reload = state.uri.queryParameters['reload'] == 'true';
        return HomePage(reload: reload);
      },
    ),
    GoRoute(
      path: '/update_password',
      name: 'update_password',
      builder: (context, state) {
        // Extract title param or default
        final title = state.uri.queryParameters['title'] ?? "Change Password";
        return UpdatePasswordPage(title: title);
      },
    ),
    GoRoute(
      path: '/task_details',
      name: 'task_details',
      builder: (context, state) {
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        final pageTitle =
            state.uri.queryParameters['pageTitle'] ?? "Task Details";

        return InternetConnectivity(
          child: UpActivityTaskPage(
            pageTitle: pageTitle,
            taskId: taskId,
          ),
        );
      },
    ),
    GoRoute(
      path: '/down_activity',
      name: 'down_activity',
      builder: (context, state) {
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        final pageTitle =
            state.uri.queryParameters['pageTitle'] ?? "Down Activity";

        return InternetConnectivity(
          child: DownActivityTaskPage(
            pageTitle: pageTitle,
            taskId: taskId,
          ),
        );
      },
    ),
    GoRoute(
      path: '/mobile_verify',
      name: 'mobile_verify',
      builder: (context, state) {
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        return MobileNumberVerifyPage(taskId: taskId);
      },
    ),
    GoRoute(
      path: '/checklist',
      name: 'checklist',
      builder: (context, state) {
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        final pageTitle = state.uri.queryParameters['pageTitle'] ?? "Checklist";
        return InternetConnectivity(
          child: CheckListPage(
            pageTitle: pageTitle,
            taskId: taskId,
            activityType: 0,
          ),
        );
      },
    ),
  ],
  errorBuilder: (context, state) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    );
  },
  redirect: (context, state) async {
    final path = state.uri.path;
    debugPrint('=== ROUTER REDIRECT === path: $path');

    // Allow public paths without token check
    const publicPaths = {'/', '/login'};
    if (publicPaths.contains(path)) {
      debugPrint('=== PUBLIC/ALLOWED PATH - NO REDIRECT ===');
      return null;
    }

    // Read token from shared secure storage instance
    final token = await secureStorage.read(key: 'token');
    debugPrint('=== TOKEN CHECK === token length: ${token?.length ?? 0}');

    if (token == null || token.isEmpty) {
      debugPrint('=== NO TOKEN - REDIRECTING TO LOGIN ===');
      return '/login';
    }

    try {
      if (JwtDecoder.isExpired(token)) {
        debugPrint('=== TOKEN EXPIRED - REDIRECTING TO LOGIN ===');
        return '/login';
      }
    } catch (e) {
      debugPrint('=== JWT DECODE ERROR: $e ===');
      return '/login';
    }

    debugPrint('=== TOKEN VALID - ALLOWING NAVIGATION ===');
    return null;
  },
);
