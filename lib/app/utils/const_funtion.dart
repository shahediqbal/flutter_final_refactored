import 'dart:async';
// Removed unused developer and color imports
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:geolocator/geolocator.dart';

// Removed legacy imports and global listeners

void showSnackbar(BuildContext context, String content, Color color) {
  final snackBar = SnackBar(
    content: Text(content),
    backgroundColor: color,
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

startLoading() {
  EasyLoading.show(status: 'loading...');
}

endLoading() {
  EasyLoading.dismiss();
}

String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
String passwordPattern =
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_])[A-Za-z\d\W_]{8,}$';

void popUpStatus(
  context, {
  IconData? leadingIcon,
  Color? leadingIconColor,
  String? title,
  String? subtitle,
  bool twoButton = false,
  String? firstActionButtonTitle,
  Color? firstActionButtonColor,
  VoidCallback? firstActionButtonOnTap,
  String? secondActionButtonTitle,
  VoidCallback? secondActionButtonOnTap,
  Color? secondActionButtonColor,
  bool barrierDismissible = true,
}) {
  showDialog(
    barrierDismissible: barrierDismissible,
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8))),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              leadingIcon!,
              size: 80,
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              title!,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: !twoButton
            ? <Widget>[
                ElevatedButton(
                  onPressed:
                      firstActionButtonOnTap ?? () => Navigator.pop(context),
                  child: Text(
                    firstActionButtonTitle!,
                    textAlign: TextAlign.center,
                  ),
                )
              ]
            : <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: firstActionButtonOnTap ??
                          () => Navigator.pop(context),
                      style: ButtonStyle(
                          backgroundColor:
                              WidgetStatePropertyAll(Colors.red.shade900)),
                      child: const Text(
                        "NO",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    ElevatedButton(
                      onPressed: secondActionButtonOnTap,
                      child: const Text(
                        "YES",
                      ),
                    )
                  ],
                )
              ],
      );
    },
  );
}

// Removed legacy listenToLocationUpdates and global positionStream
// Logic moved to HomeNotifier

Future<void> enableLocationService() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await Geolocator.openLocationSettings();
  }

  // Not used anymore in reactive way here
  // locationServiceEnabled.value = serviceEnabled;
}
