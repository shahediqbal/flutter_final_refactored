import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/app/services/secure_storage_instance.dart';
import 'package:geolocator/geolocator.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:TradeZentrum/app/model/user_info_model.dart';
import 'package:TradeZentrum/app/providers.dart';
import 'package:TradeZentrum/app/services/storage_service.dart';
import 'package:TradeZentrum/app/utils/storage_key.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';

// State Class for Authentication
class AuthState {
  final bool isLoading;
  final String? token;
  final UserProfileModel? userProfile;
  final String? errorMessage;
  final String? wrongPasswordMessage;
  final String? wrongUsernameMessage;
  final bool rememberMe;
  final bool eyeVisibility;
  final double latitude;
  final double longitude;

  /// Set by the notifier when the UI should navigate.
  /// The UI listens via `ref.listen` and calls `goRouter.go(target)`.
  /// Reset to null after the UI consumes it.
  final String? navigationTarget;
  final bool passwordUpdated;

  AuthState({
    this.isLoading = false,
    this.token,
    this.userProfile,
    this.errorMessage,
    this.wrongPasswordMessage,
    this.wrongUsernameMessage,
    this.rememberMe = true,
    this.eyeVisibility = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.navigationTarget,
    this.passwordUpdated = false,
  });

  AuthState copyWith({
    bool? isLoading,
    String? token,
    UserProfileModel? userProfile,
    String? errorMessage,
    String? wrongPasswordMessage,
    String? wrongUsernameMessage,
    bool? rememberMe,
    bool? eyeVisibility,
    double? latitude,
    double? longitude,
    String? navigationTarget,
    bool? passwordUpdated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      token: token ?? this.token,
      userProfile: userProfile ?? this.userProfile,
      errorMessage: errorMessage, // Nullable to clear error
      wrongPasswordMessage: wrongPasswordMessage, // Nullable to clear error
      wrongUsernameMessage: wrongUsernameMessage, // Nullable to clear error
      rememberMe: rememberMe ?? this.rememberMe,
      eyeVisibility: eyeVisibility ?? this.eyeVisibility,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      navigationTarget: navigationTarget, // Nullable — consumed by UI
      passwordUpdated: passwordUpdated ?? this.passwordUpdated,
    );
  }
}

// Auth Notifier
class AuthNotifier extends Notifier<AuthState> {
  late final StorageService _storageService;
  late final StorageKey _storageKey;
  final _secureStorage = secureStorage;

  @override
  AuthState build() {
    _storageService = StorageService();
    _storageKey = StorageKey();
    return AuthState();
  }

  /// Call after UI has consumed [AuthState.navigationTarget].
  void clearNavigationTarget() {
    state = state.copyWith(navigationTarget: null);
  }

  void toggleEyeVisibility() {
    state = state.copyWith(eyeVisibility: !state.eyeVisibility);
  }

  void toggleRememberMe(bool value) {
    state = state.copyWith(rememberMe: value);
  }

  // ==================== INITIALIZATION ====================

  Future<void> checkAppStart() async {
    String? rememberMeString = await _secureStorage.read(key: "rememberMe");
    bool remember = rememberMeString == "true";
    state = state.copyWith(rememberMe: remember);

    if (!await checkLocationStatus()) {
      await logout();
    } else {
      await _hasUserLoggedIn();
    }
  }

  // ==================== LOGIN FLOW ====================

  Future<void> signIn({
    required String username,
    required String password,
    required String endPoint,
    BuildContext? context,
  }) async {
    debugPrint("=== SIGN IN STARTED ===");

    state = state.copyWith(
        isLoading: true,
        errorMessage: null,
        wrongPasswordMessage: null,
        wrongUsernameMessage: null);

    final requestData = {
      "username": username.trim(),
      "userPassword": password.trim()
    };

    debugPrint("Calling authRepository.signIn...");
    final authRepository = ref.read(authRepositoryProvider);
    final result =
        await authRepository.signIn(endPoint: endPoint, data: requestData);

    debugPrint("Sign in result: $result");

    // Use fold pattern to properly handle async success callback
    final tokenValue = result.getOrNull();
    final failure = result.getFailureOrNull();

    debugPrint(
        "Token value length: ${tokenValue?.length ?? 0}, Failure: $failure");

    if (tokenValue != null && tokenValue.isNotEmpty) {
      debugPrint("Calling _handleSuccessfulLogin...");
      await _handleSuccessfulLogin(tokenValue, username, password);
      debugPrint("_handleSuccessfulLogin completed");
    } else if (failure != null) {
      debugPrint("Login Error: ${failure.message}");
      _handleLoginError(failure.message);
      state = state.copyWith(isLoading: false);
    } else {
      // Empty token case
      debugPrint("Login failed: Empty token received");
      _handleLoginError("Login failed: Invalid response from server");
      state = state.copyWith(isLoading: false);
    }
  }

  void _handleLoginError(String errorMsg) {
    String? wrongPass;
    String? wrongUser;
    String? genericErr;

    if (errorMsg.toLowerCase().contains("password")) {
      wrongPass = errorMsg;
    } else if (errorMsg.toLowerCase().contains("user") ||
        errorMsg.toLowerCase().contains("username")) {
      wrongUser = errorMsg;
    } else {
      genericErr = errorMsg;
    }

    state = state.copyWith(
        wrongPasswordMessage: wrongPass,
        wrongUsernameMessage: wrongUser,
        errorMessage: genericErr);

    // Disable remember me on error (legacy behavior)
    _rememberME(false, "", "");
  }

  Future<void> _handleSuccessfulLogin(
      String tokenValue, String username, String password) async {
    debugPrint("_handleSuccessfulLogin: Saving token...");
    await _storageService.writeData(_storageKey.token, tokenValue);

    // Verify token was saved
    final savedToken = await _storageService.readData(_storageKey.token);
    debugPrint(
        "_handleSuccessfulLogin: Token saved, verification length: ${savedToken?.toString().length ?? 0}");

    debugPrint("_handleSuccessfulLogin: Handling rememberMe...");
    if (state.rememberMe) {
      await _rememberME(true, username, password);
    } else {
      await _rememberME(false, "", "", clear: true);
    }

    debugPrint("_handleSuccessfulLogin: Saving user info...");
    await _saveUserInfo(tokenValue);

    debugPrint("_handleSuccessfulLogin: Reading user profile...");
    await _readUserProfile();

    debugPrint("_handleSuccessfulLogin: Getting location (non-blocking)...");
    // Don't await location - do it in background to not block login
    getCurrentLocation().catchError((e) {
      debugPrint("Location error (non-critical): $e");
    });

    debugPrint("_handleSuccessfulLogin: Updating state with token...");

    // Verify token was persisted (single check, no polling loop)
    final verifyToken = await _storageService.readData(_storageKey.token);
    if (verifyToken == null || verifyToken.toString().isEmpty) {
      debugPrint("=== WARNING: Token not verified in storage ===");
    }

    state = state.copyWith(
      isLoading: false,
      token: tokenValue,
      navigationTarget: '/home',
    );
    debugPrint("=== STATE UPDATED — UI should navigate to /home ===");
  }

  // ==================== HELPER METHODS ====================

  Future<void> _saveUserInfo(String token) async {
    try {
      Map<String, dynamic> decodedToken = JwtDecoder.decode(token);
      await _storageService.writeData(_storageKey.userProfile, decodedToken);
    } catch (e) {
      log('Error decoding JWT: $e');
    }
  }

  Future<void> _readUserProfile() async {
    try {
      Map<String, dynamic> user =
          await _storageService.readData(_storageKey.userProfile);
      state = state.copyWith(userProfile: UserProfileModel.fromJson(user));
    } catch (e) {
      log('Error reading user profile: $e');
    }
  }

  Future<void> _rememberME(bool value, String email, String password,
      {bool? clear}) async {
    if (value) {
      await _secureStorage.write(key: 'email', value: email);
      await _secureStorage.write(key: 'password', value: password);
      await _secureStorage.write(key: 'rememberMe', value: "true");
    } else {
      if (clear == true) {
        // Only clear remember me credentials, NOT the auth token
        await _secureStorage.delete(key: 'email');
        await _secureStorage.delete(key: 'password');
        await _secureStorage.write(key: 'rememberMe', value: "false");
      } else {
        await _secureStorage.write(key: 'rememberMe', value: "false");
      }
    }
  }

  Future<void> _hasUserLoggedIn() async {
    String? savedToken = await _storageService.readData(_storageKey.token);

    if (savedToken == null) {
      state = state.copyWith(navigationTarget: '/login');
      return;
    }

    await _saveUserInfo(savedToken);
    await _readUserProfile();

    // Check expiry
    DateTime currentTime = DateTime.now();
    DateTime tokenExpireTime = DateTime.fromMillisecondsSinceEpoch(
        (state.userProfile?.exp ?? 0) * 1000);

    if (currentTime.isAfter(tokenExpireTime)) {
      await logout();
      return;
    }

    await getCurrentLocation();
    state = state.copyWith(navigationTarget: '/home');
  }

  Future<void> logout() async {
    await _storageService.writeData(_storageKey.token, null);
    // Clear verified OTP state on logout
    ref.read(verifiedOtpProvider.notifier).clear();
    state = state.copyWith(
      token: null,
      userProfile: null,
      navigationTarget: '/login',
    );
  }

  // ==================== LOCATION ====================

  Future<bool> checkLocationStatus() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) return false;
    return true;
  }

  Future<void> getCurrentLocation() async {
    try {
      // Try to get current position with 5 second timeout
      Position position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      )).timeout(
        const Duration(seconds: 5),
        onTimeout: () async {
          // Fallback to last known position if current position times out
          log("getCurrentPosition timed out, trying last known position");
          final lastPosition = await Geolocator.getLastKnownPosition();
          if (lastPosition != null) {
            return lastPosition;
          }
          // If no last known position, try with lower accuracy
          return await Geolocator.getCurrentPosition(
              locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
          ));
        },
      );
      state = state.copyWith(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (e) {
      log("Error getting location: $e");
      // Final fallback: try last known position
      try {
        final lastPosition = await Geolocator.getLastKnownPosition();
        if (lastPosition != null) {
          state = state.copyWith(
            latitude: lastPosition.latitude,
            longitude: lastPosition.longitude,
          );
          log("Using last known position as fallback");
        }
      } catch (e2) {
        log("Failed to get last known position: $e2");
      }
    }
  }

  Future<Map<String, String>> loadRememberedCredentials() async {
    String? email = await _secureStorage.read(key: "email");
    String? password = await _secureStorage.read(key: "password");
    String? rememberMeString = await _secureStorage.read(key: "rememberMe");

    if (rememberMeString == "true" && email != null && email.isNotEmpty) {
      state = state.copyWith(rememberMe: true); // Update state
      return {"email": email, "password": password ?? ""};
    }
    return {};
  }

  // ==================== PASSWORD UPDATE ====================

  Future<void> updatePassword({
    required String oldPassword,
    required String newPassword,
    required String endPoint,
  }) async {
    if (state.userProfile == null) return;

    state = state.copyWith(
        isLoading: true, errorMessage: null, wrongPasswordMessage: null);

    final requestData = {
      "userSystemId": state.userProfile!.userSystemId,
      "oldPassword": oldPassword.trim(),
      "newPassword": newPassword.trim(),
    };

    final authRepository = ref.read(authRepositoryProvider);
    final result = await authRepository.updatePassword(
        endPoint: endPoint, data: requestData);

    result.when(success: (data) async {
      if (state.rememberMe) {
        await _secureStorage.write(key: 'password', value: newPassword.trim());
      }
      state = state.copyWith(
        isLoading: false,
        passwordUpdated: true,
        navigationTarget: '/home',
      );
    }, failure: (f) {
      String errorMsg = f.message;
      if (errorMsg.toLowerCase().contains("old password")) {
        state =
            state.copyWith(wrongPasswordMessage: errorMsg, isLoading: false);
      } else {
        state = state.copyWith(errorMessage: errorMsg, isLoading: false);
      }
    });
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
