import 'package:TradeZentrum/app/model/auth_model.dart';
import 'package:TradeZentrum/app/services/api_services.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';

class AuthRepository {
  final ApiService apiService;

  AuthRepository(this.apiService);

  Future<Result<String>> signIn(
      {required String endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint, data: data);
    if (response.success && response.data != null) {
      // Assuming successful response structure contains valid token or data for AuthModel
      // The old code did: var auth = AuthModel.fromJson(response.data!.data);
      // But response.data is ApiResponse? Wait.
      // apiService.postData returns ApiResponse.
      // ApiResponse has `data` field which is `Response?` (dio) or dynamic?
      // Let's check apiService.postData implementation or usage in other repos.
      // In TaskDetailsRepository: response.data is accessed.
      // old code: var auth = AuthModel.fromJson(response.data!.data);
      // This implies response.data is a Dio Response object and we access .data on it.

      try {
        var auth = AuthModel.fromJson(response.data!.data);
        var token = auth.dataObj?.token ?? "";
        return Result.success(token);
      } catch (e) {
        return Result.failure(const Failure.server(message: "Parsing error"));
      }
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Login failed";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> sendDeviceToken(
      {required String endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint, data: data);

    if (response.success && response.data != null) {
      return Result.success(response.data?.data);
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to send device token";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> updatePassword(
      {required String endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.updateData(endpoint: endPoint, data: data);
    if (response.success && response.data != null) {
      return Result.success(response.data?.data);
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to update password";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }
}
