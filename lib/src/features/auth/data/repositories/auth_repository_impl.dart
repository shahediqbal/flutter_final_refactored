import 'package:TradeZentrum/src/core/errors/result.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/exceptions.dart';
import 'package:TradeZentrum/src/core/storage/storage_service.dart';
import 'package:TradeZentrum/src/core/constants/storage_keys.dart';
import '../../domain/entities/auth_response.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/auth_response_model.dart';

/// Concrete implementation of AuthRepository
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final StorageService storageService;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.storageService,
  });

  @override
  Future<Result<AuthResponse>> login({
    required String phone,
    required String password,
  }) async {
    try {
      final model = await remoteDataSource.login(
        phone: phone,
        password: password,
      );

      // Store auth response
      await _saveAuthResponse(model);

      return Result.success(model.toEntity());
    } on AppException catch (e) {
      return Result.failure(Failure.network(message: e.toString()));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<AuthResponse>> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    try {
      final model = await remoteDataSource.verifyOtp(
        phone: phone,
        otp: otp,
      );

      // Store auth response
      await _saveAuthResponse(model);

      return Result.success(model.toEntity());
    } on AppException catch (e) {
      return Result.failure(Failure.network(message: e.toString()));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> getOtp({required String phone}) async {
    try {
      await remoteDataSource.getOtp(phone: phone);
      return Result.success(null);
    } on AppException catch (e) {
      return Result.failure(Failure.network(message: e.toString()));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> updateProfile({
    required String name,
    required String email,
    required String? address,
    required String? city,
    required String? nidNumber,
  }) async {
    try {
      await remoteDataSource.updateProfile(
        name: name,
        email: email,
        address: address,
        city: city,
        nidNumber: nidNumber,
      );
      return Result.success(null);
    } on AppException catch (e) {
      return Result.failure(Failure.network(message: e.toString()));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      // Clear all auth-related storage
      await storageService.delete(StorageKeys.accessToken);
      await storageService.delete(StorageKeys.refreshToken);
      await storageService.delete(StorageKeys.userData);
      return Result.success(null);
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<AuthResponse>> refreshToken() async {
    try {
      final refreshTokenStr =
          storageService.readString(StorageKeys.refreshToken);

      if (refreshTokenStr == null || refreshTokenStr.isEmpty) {
        return Result.failure(Failure.auth(message: 'No refresh token found'));
      }

      final model = await remoteDataSource.refreshToken(
        refreshToken: refreshTokenStr,
      );

      // Save new auth response
      await _saveAuthResponse(model);

      return Result.success(model.toEntity());
    } on AppException catch (e) {
      return Result.failure(Failure.network(message: e.toString()));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Result<AuthResponse>> getCurrentUser() async {
    try {
      final userJson = await storageService.readString(StorageKeys.userData);

      if (userJson == null || userJson.isEmpty) {
        return Result.failure(Failure.auth(message: 'User not logged in'));
      }

      final accessToken =
          await storageService.readString(StorageKeys.accessToken);

      if (accessToken == null || accessToken.isEmpty) {
        return Result.failure(Failure.auth(message: 'No access token found'));
      }

      // Parse user data (assuming it's stored as JSON string)
      // This is a simplified version - actual implementation depends on storage format
      return Result.failure(Failure.unknown(message: 'User data format error'));
    } on Exception catch (e) {
      return Result.failure(Failure.unknown(message: e.toString()));
    }
  }

  /// Save auth response to secure storage
  Future<void> _saveAuthResponse(AuthResponseModel model) async {
    await storageService.saveSecure(
      StorageKeys.accessToken,
      model.accessToken,
    );

    if (model.refreshToken != null) {
      await storageService.saveSecure(
        StorageKeys.refreshToken,
        model.refreshToken!,
      );
    }

    // Store user data as JSON string
    await storageService.saveJson(
      StorageKeys.userData,
      model.user.toJson().toString(),
    );
  }
}
