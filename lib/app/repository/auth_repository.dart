import 'package:TradeZentrum/app/model/auth_model.dart';
import 'package:TradeZentrum/app/services/api_services.dart';

class AuthRepository {
  ApiService apiService = ApiService();

  Future<Map<String, dynamic>> signIn(
      {String? endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint, data: data);
    if (response.success && response.data != null) {
      var auth = AuthModel.fromJson(response.data!.data);
      return {"data": auth.dataObj?.token ?? "", "status": true};
    } else {
      // FIXED: Handle both 'errMsg' and 'ErrMsg', and check if data is Map
      var errorData = response.error?.data;
      String errorMsg = "Login failed";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  Future<Map<String, dynamic>> sendDeviceToken(
      {String? endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint, data: data);

    // FIXED: Should check if response was successful
    if (response.success && response.data != null) {
      return {"data": response.data, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to send device token";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  Future<Map<String, dynamic>> updatePassword(
      {String? endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.updateData(endpoint: endPoint, data: data);
    if (response.success && response.data != null) {
      return {"data": response.data, "status": true};
    } else {
      // FIXED: Handle both 'errMsg' and 'ErrMsg', and safe null access
      var errorData = response.error?.data;
      String errorMsg = "Failed to update password";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }
}
