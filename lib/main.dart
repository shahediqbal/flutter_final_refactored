import 'package:TradeZentrum/app/utils/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/src/router/app_router.dart';

import 'app/utils/color_const.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // We use GetMaterialApp.router to maintain backward compatibility with GetX
    // while enabling the new GoRouter architecture.
    return GetMaterialApp.router(
      routeInformationParser: goRouter.routeInformationParser,
      routerDelegate: goRouter.routerDelegate,
      routeInformationProvider: goRouter.routeInformationProvider,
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
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            padding: MaterialStateProperty.all<EdgeInsets>(
                const EdgeInsets.symmetric(horizontal: 15, vertical: 3)),
            backgroundColor:
                MaterialStatePropertyAll(ColorConstant().baseColor),
            surfaceTintColor: MaterialStateProperty.all<Color>(
                ColorConstant.secondaryThemeColor),
            foregroundColor: MaterialStateProperty.all<Color>(
                ColorConstant.secondaryThemeColor),
            textStyle: MaterialStateProperty.all<TextStyle>(defaultTextTheme
                .titleMedium!
                .copyWith(color: ColorConstant.secondaryThemeColor)),
          ),
        ),
      ),
      builder: EasyLoading.init(),
    );
  }
}
