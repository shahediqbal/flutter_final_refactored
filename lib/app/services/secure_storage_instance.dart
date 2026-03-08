import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Single shared [FlutterSecureStorage] instance for the entire app.
///
/// All code that needs secure storage should import this file and use
/// [secureStorage] instead of creating its own instance. This ensures
/// consistent [AndroidOptions] across AuthNotifier, ApiService,
/// StorageService, and the router redirect guard.
const _androidOptions = AndroidOptions(encryptedSharedPreferences: true);

final FlutterSecureStorage secureStorage =
    FlutterSecureStorage(aOptions: _androidOptions);
