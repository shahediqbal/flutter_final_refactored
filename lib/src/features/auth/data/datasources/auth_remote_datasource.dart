import 'package:TradeZentrum/src/core/network/dio_client.dart';
import 'package:TradeZentrum/src/core/constants/api_endpoints.dart';
import '../models/auth_response_model.dart';

/// Abstract data source for authentication API calls
abstract class AuthRemoteDataSource {
  /// Call login API
  Future<AuthResponseModel> login({
    required String phone,
    required String password,
  });

  /// Call get OTP API
  Future<void> getOtp({required String phone});

  /// Call verify OTP API
  Future<AuthResponseModel> verifyOtp({
    required String phone,
    required String otp,
  });

  /// Call update profile API
  Future<void> updateProfile({
    required String name,
    required String email,
    required String? address,
    required String? city,
    required String? nidNumber,
  });

  /// Call refresh token API
  Future<AuthResponseModel> refreshToken({required String refreshToken});
}

/// Concrete implementation of AuthRemoteDataSource
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  @override
  Future<AuthResponseModel> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await dioClient.post(
        ApiEndpoints.login,
        data: {
          'phone': phone,
          'password': password,
        },
      );

      return AuthResponseModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> getOtp({required String phone}) async {
    try {
      await dioClient.post(
        ApiEndpoints.getOtp,
        data: {'phone': phone},
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthResponseModel> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await dioClient.post(
        ApiEndpoints.verifyOtp,
        data: {
          'phone': phone,
          'otp': otp,
        },
      );

      return AuthResponseModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateProfile({
    required String name,
    required String email,
    required String? address,
    required String? city,
    required String? nidNumber,
  }) async {
    try {
      await dioClient.put(
        ApiEndpoints.updateProfile,
        data: {
          'name': name,
          'email': email,
          if (address != null) 'address': address,
          if (city != null) 'city': city,
          if (nidNumber != null) 'nid_number': nidNumber,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthResponseModel> refreshToken({
    required String refreshToken,
  }) async {
    try {
      final response = await dioClient.post(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      return AuthResponseModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }
}
