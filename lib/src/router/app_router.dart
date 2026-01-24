import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/app/controller/up_activity_task_controller.dart';
import 'package:TradeZentrum/app/screens/splash_page.dart';
import 'package:TradeZentrum/app/screens/login_page.dart';
import 'package:TradeZentrum/app/screens/home/home_page.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';

import 'package:TradeZentrum/app/controller/down_Activity_controller.dart';
import 'package:TradeZentrum/app/screens/down_activity_task_page.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/up_activity_task_page.dart';
import 'package:TradeZentrum/app/screens/checklist_page.dart';
import 'package:TradeZentrum/app/screens/update_password_page.dart';

// GLOBAL KEYS FOR NAVIGATION
// We expose this so we can share it with GetX (Legacy)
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

    // === LEGACY ROUTES (For GetX Compatibility) ===
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomePage(),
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
        // We use query params for simple data passing
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        final pageTitle =
            state.uri.queryParameters['pageTitle'] ?? "Task Details";

        // HYBRID COMPATIBILITY LAYER
        // 1. Reset the Legacy Controller to ensure fresh state
        if (Get.isRegistered<UpActivityTaskController>()) {
          Get.delete<UpActivityTaskController>();
        }

        // 2. Initialize the Controller
        final controller = Get.put(UpActivityTaskController());

        // 3. Manually inject data since Get.arguments is not available in GoRouter
        if (taskId.isNotEmpty) {
          controller.taskId.value = taskId;
          // Trigger the data fetch manually
          controller.getTaskDetails(
              endPoint: controller.apiUrl.getTaskDetails, taskId: taskId);
        }

        return InternetConnectivity(
          child: UpActivityTaskPage(
            pageTitle: pageTitle,
          ),
        );
      },
    ),
    GoRoute(
      path: '/checklist',
      name: 'checklist',
      builder: (context, state) {
        final pageTitle = state.uri.queryParameters['pageTitle'] ?? "Checklist";
        return CheckListPage(pageTitle: pageTitle);
      },
    ),
    GoRoute(
      path: '/down_activity',
      name: 'down_activity',
      builder: (context, state) {
        final taskId = state.uri.queryParameters['taskId'] ?? "";
        final pageTitle =
            state.uri.queryParameters['pageTitle'] ?? "Down Activity";

        // HYBRID COMPATIBILITY LAYER - Down Activity
        // 1. Reset the Legacy Controller to ensure fresh state
        if (Get.isRegistered<DownActivityTaskController>()) {
          Get.delete<DownActivityTaskController>();
        }

        // 2. Initialize the Controller
        final controller = Get.put(DownActivityTaskController());

        // 3. Manually inject data
        if (taskId.isNotEmpty) {
          controller.taskId.value = taskId;
          controller.getTaskDetails(
              endPoint: controller.apiUrl.getTaskDetails, taskId: taskId);
        }

        return InternetConnectivity(
          child: DownActivityTaskPage(
            pageTitle: pageTitle,
            taskId: taskId,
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
  // TODO: Implement Auth Guard in Phase 4 Step 2
  redirect: (context, state) {
    // Legacy AuthController handles its own redirection for now
    return null;
  },
);
