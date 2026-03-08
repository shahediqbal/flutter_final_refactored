import 'package:TradeZentrum/app/utils/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:TradeZentrum/src/core/offline/sync_service.dart';

import 'app/utils/color_const.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize offline sync service
  await SyncService().initialize();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: goRouter,
      debugShowCheckedModeBanner: false,
      title: 'Trade Zentrum',
      theme: ThemeData(
        useMaterial3: true,
        textTheme: defaultTextTheme,
        cardTheme: CardTheme(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            padding: WidgetStateProperty.all<EdgeInsets>(
                const EdgeInsets.symmetric(horizontal: 15, vertical: 3)),
            backgroundColor: WidgetStatePropertyAll(ColorConstant().baseColor),
            surfaceTintColor: WidgetStateProperty.all<Color>(
                ColorConstant.secondaryThemeColor),
            foregroundColor: WidgetStateProperty.all<Color>(
                ColorConstant.secondaryThemeColor),
            textStyle: WidgetStateProperty.all<TextStyle>(defaultTextTheme
                .titleMedium!
                .copyWith(color: ColorConstant.secondaryThemeColor)),
          ),
        ),
      ),
      builder: EasyLoading.init(),
    );
  }
}
