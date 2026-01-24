import 'dart:developer';
import 'package:TradeZentrum/app/controller/home_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:TradeZentrum/app/model/user_info_model.dart';
import 'package:TradeZentrum/app/repository/auth_repository.dart';
import 'package:TradeZentrum/app/screens/home/home_page.dart';
import 'package:TradeZentrum/app/screens/login_page.dart';
import 'package:TradeZentrum/app/services/storage_service.dart';
import 'package:TradeZentrum/app/utils/const_funtion.dart';
import 'package:TradeZentrum/app/utils/storage_key.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';

class AuthController extends GetxController {
  // Text Controllers
  Rx<TextEditingController> emailTextEditingController =
      TextEditingController().obs;
  Rx<TextEditingController> passwordTextEditingController =
      TextEditingController().obs;
  Rx<TextEditingController> oldPasswordTextEditingController =
      TextEditingController().obs;
  Rx<TextEditingController> newPasswordTextEditingController =
      TextEditingController().obs;
  Rx<TextEditingController> confirmNewPasswordTextEditingController =
      TextEditingController().obs;

  // Services & Repositories
  final AuthRepository authRepository = AuthRepository();
  final StorageService storageService = StorageService();
  final StorageKey storageKey = StorageKey();

  // Secure Storage
  late FlutterSecureStorage _secureStorage;

  // Observables
  RxString token = "".obs;
  RxBool eyeVisibility = false.obs;
  RxBool rememberMe = true.obs;
  var userProfile = UserProfileModel().obs;
  RxString userNameValidate = "".obs;
  RxString userPasswordValidate = "".obs;
  RxString wrongPassword = "".obs;
  RxString wrongUserName = "".obs;
  RxString loginErrorMessage = "".obs; // NEW: Generic error message
  RxString oldPasswordValidate = "".obs;
  RxString newPasswordValidate = "".obs;
  RxString confirmPasswordValidate = "".obs;
  RxDouble progressValue = 0.0.obs;
  RxDouble latitude = RxDouble(0.0);
  RxDouble longitude = RxDouble(0.0);

  final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;

  @override
  void onInit() async {
    super.onInit();
    _initializeSecureStorage();
    startTimer();

    await Future.delayed(const Duration(milliseconds: 2000), () async {
      await _checkInitialState();
    });
  }

  void _initializeSecureStorage() {
    AndroidOptions getAndroidOptions() => const AndroidOptions(
          encryptedSharedPreferences: true,
        );
    _secureStorage = FlutterSecureStorage(aOptions: getAndroidOptions());
  }

  Future<void> _checkInitialState() async {
    String? rememberMeString = await _secureStorage.read(key: "rememberMe");
    rememberMe.value = rememberMeString == "true";

    if (!await checkLocationStatus()) {
      logout();
      if (rootNavigatorKey.currentContext != null) {
        rootNavigatorKey.currentContext!.go('/login');
      } else {
        Get.to(() => const LoginPage());
      }
    } else {
      await hasUserLoggedIn();
    }
  }

  void startTimer() {
    const twoSeconds = Duration(milliseconds: 1000);
    Timer.periodic(twoSeconds, (Timer timer) {
      progressValue.value += 30.0;
      if (progressValue.value >= 100) {
        timer.cancel();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    emailTextEditingController.close();
    passwordTextEditingController.close();
    oldPasswordTextEditingController.close();
    newPasswordTextEditingController.close();
    confirmNewPasswordTextEditingController.close();
  }

  // ==================== TOKEN MANAGEMENT ====================

  Map<String, dynamic>? decodeToken({String? jwtToken}) {
    try {
      Map<String, dynamic> decodedToken = JwtDecoder.decode(jwtToken!);
      log('Decoded Token: $decodedToken');
      return decodedToken;
    } catch (e) {
      log('Error decoding JWT: $e');
      return null;
    }
  }

  Future<void> saveUserInfo(String token) async {
    var data = decodeToken(jwtToken: token);
    if (data != null) {
      await storageService.writeData(storageKey.userProfile, data);
    }
  }

  Future<void> readUserProfile() async {
    try {
      Map<String, dynamic> user =
          await storageService.readData(storageKey.userProfile);
      userProfile.value = UserProfileModel.fromJson(user);
      userNameValidate.value = "true";
      userPasswordValidate.value = "true";
    } catch (e) {
      log('Error reading user profile: $e');
    }
  }

  Future<bool> isTokenValid() async {
    try {
      DateTime currentTime = DateTime.now();
      DateTime tokenExpireTime = DateTime.fromMillisecondsSinceEpoch(
          (userProfile.value.exp ?? 0) * 1000);

      if (currentTime.isAfter(tokenExpireTime)) {
        log('Token expired');
        await logout();
        return false;
      }
      return true;
    } catch (e) {
      log('Error checking token validity: $e');
      return false;
    }
  }

  // ==================== LOGIN / LOGOUT ====================

  Future<void> hasUserLoggedIn() async {
    String? savedToken = await storageService.readData(storageKey.token);

    if (savedToken == null) {
      await _loadRememberedCredentials();
      if (rootNavigatorKey.currentContext != null) {
        rootNavigatorKey.currentContext!.go('/login');
      } else {
        Get.off(() => const LoginPage());
      }
      return;
    }

    // User has token, validate and proceed
    await saveUserInfo(savedToken);
    await readUserProfile();

    // Check if token is still valid
    if (!await isTokenValid()) {
      return; // isTokenValid already handles logout
    }

    await getCurrentLocation();
    await _loadRememberedCredentials();

    if (rootNavigatorKey.currentContext != null) {
      rootNavigatorKey.currentContext!.go('/home');
    } else {
      Get.off(() => const HomePage());
    }
  }

  Future<void> _loadRememberedCredentials() async {
    String? email = await _secureStorage.read(key: "email");
    String? password = await _secureStorage.read(key: "password");
    String? rememberMeString = await _secureStorage.read(key: "rememberMe");

    if (email != null && password != null && rememberMeString == "true") {
      emailTextEditingController.value.text = email;
      passwordTextEditingController.value.text = password;
      rememberMe.value = true;
    }
  }

  Future<void> signIn(BuildContext context, {String? endPoint}) async {
    // Clear previous errors
    _clearLoginErrors();

    // Request location permission (non-blocking)
    await Permission.location.request();

    final requestData = {
      "username": emailTextEditingController.value.text.trim(),
      "userPassword": passwordTextEditingController.value.text.trim()
    };

    startLoading();

    var response =
        await authRepository.signIn(endPoint: endPoint!, data: requestData);

    log("SignIn Response: $response");

    if (response["status"] == true) {
      await _handleSuccessfulLogin(response['data']);
    } else {
      _handleLoginError(response['data']);
    }

    endLoading();
  }

  Future<void> _handleSuccessfulLogin(String tokenValue) async {
    token.value = tokenValue;
    await storageService.writeData(storageKey.token, token.value);

    // Handle remember me
    if (rememberMe.value) {
      await rememberME(true);
    } else {
      await rememberME(false, clear: true);
    }

    await saveUserInfo(token.value);
    await readUserProfile();
    await getCurrentLocation();

    log("Login successful. Lat: ${latitude.value}, Long: ${longitude.value}");

    if (rootNavigatorKey.currentContext != null) {
      rootNavigatorKey.currentContext!.go('/home');
    } else {
      Get.offAll(() => const HomePage());
    }
  }

  void _handleLoginError(dynamic errorData) {
    // Clear previous errors
    _clearLoginErrors();

    // Handle error message (works with any error text)
    String errorMessage = errorData?.toString() ?? "Login failed";

    // Set specific error fields for UI
    if (errorMessage.toLowerCase().contains("password")) {
      wrongPassword.value = errorMessage;
    } else if (errorMessage.toLowerCase().contains("user") ||
        errorMessage.toLowerCase().contains("username")) {
      wrongUserName.value = errorMessage;
    } else {
      // Generic error
      loginErrorMessage.value = errorMessage;
    }

    log("Login error: $errorMessage");

    // Don't save credentials on failed login
    rememberME(false);
  }

  void _clearLoginErrors() {
    wrongUserName.value = "";
    wrongPassword.value = "";
    loginErrorMessage.value = "";
  }

  Future<void> rememberME(bool? value, {bool? clear}) async {
    rememberMe.value = value ?? false;

    if (rememberMe.value) {
      await _secureStorage.write(
          key: 'email', value: emailTextEditingController.value.text);
      await _secureStorage.write(
          key: 'password', value: passwordTextEditingController.value.text);
      await _secureStorage.write(key: 'rememberMe', value: "true");
    } else {
      if (clear == true) {
        await _secureStorage.deleteAll();
      } else {
        await _secureStorage.write(key: 'rememberMe', value: "false");
      }
    }
  }

  Future<void> logout({HomeController? homeController}) async {
    await Future.delayed(const Duration(milliseconds: 500), () async {
      // Load remembered credentials if they exist
      await _loadRememberedCredentials();

      // Clear token
      await storageService.writeData(StorageKey().token, null);

      // Delete home controller if provided
      if (homeController != null) {
        await Get.delete<HomeController>();
      }

      log("User Logout");
      if (rootNavigatorKey.currentContext != null) {
        rootNavigatorKey.currentContext!.go('/login');
      } else {
        Get.offAll(() => const LoginPage());
      }
    });
  }

  // ==================== PASSWORD UPDATE ====================

  Future<void> updatePassword(BuildContext context, {String? endPoint}) async {
    startLoading();

    final requestData = {
      "userSystemId": userProfile.value.userSystemId,
      "oldPassword": oldPasswordTextEditingController.value.text.trim(),
      "newPassword": newPasswordTextEditingController.value.text.trim(),
    };

    var response = await authRepository.updatePassword(
        endPoint: endPoint!, data: requestData);

    log("Update Password Response: $response");

    if (response['status'] == true) {
      // Update stored password if remember me is enabled
      if (rememberMe.value) {
        await _secureStorage.write(
            key: 'password',
            value: newPasswordTextEditingController.value.text);
      }

      // Clear form
      oldPasswordTextEditingController.value.clear();
      newPasswordTextEditingController.value.clear();
      confirmNewPasswordTextEditingController.value.clear();

      endLoading();

      if (rootNavigatorKey.currentContext != null) {
        rootNavigatorKey.currentContext!.go('/home');
      } else {
        Get.off(() => const HomePage());
      }
    } else {
      String errorMsg = response["data"]?.toString() ?? "";
      if (errorMsg.toLowerCase().contains("old password")) {
        oldPasswordValidate.value = errorMsg;
      }
      endLoading();
    }
  }

  // ==================== LOCATION SERVICES ====================

  Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      latitude.value = position.latitude;
      longitude.value = position.longitude;
    } catch (e) {
      if (kDebugMode) {
        print("Error getting location: $e");
      }
    }
  }

  Future<Position?> myLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      return position;
    } catch (e) {
      if (kDebugMode) {
        print("Error getting location: $e");
      }
      return null;
    }
  }

  Future<bool> checkLocationStatus() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await _geolocatorPlatform.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    permission = await _geolocatorPlatform.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await _geolocatorPlatform.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<void> showPermissionDeniedDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Permission Denied"),
          content:
              const Text("Location permission is required to use this app."),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                "Cancel",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 16),
              ),
            ),
            TextButton(
              onPressed: () async {
                await openAppSettings();
              },
              child: const Text(
                "Go to Settings",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }
}
