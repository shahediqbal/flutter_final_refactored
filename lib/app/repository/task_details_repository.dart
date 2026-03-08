import 'dart:developer';

import 'package:TradeZentrum/app/services/api_services.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';

class TaskDetailsRepository {
  final ApiService apiService;

  TaskDetailsRepository(this.apiService);

  Future<Result<Map<String, dynamic>>> declareTaskStart({
    required String endPoint,
  }) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      log("Task Start details: ${response.data?.data}");

      // FIXED: Properly access the nested structure
      // API returns: { statusCode: 200, message: "Success", dataObj: { data: TaskInfo } }
      var responseData = response.data?.data;
      if (responseData != null &&
          responseData is Map &&
          responseData.containsKey('dataObj')) {
        var dataObj = responseData['dataObj'];
        if (dataObj is Map && dataObj.containsKey('data')) {
          return Result.success(dataObj['data'] ?? {});
        }
        return Result.success(dataObj ?? {});
      }
      return Result.success(responseData ?? {});
    } else {
      // FIXED: Handle both 'errMsg' and 'ErrMsg' (C# uses capital E)
      var errorData = response.error?.data;
      String errorMsg = "Failed to start task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> getTaskDetails({
    required String endPoint,
  }) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      log("Individual Task details: ${response.data}");
      // Extract data from Dio Response
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get task details";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> getLocations({required String endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? "";
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> getVehiclesList({required String endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      log("Vehicles List: ${response.data}");
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get vehicles";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> addTransport(
      {required String endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endpoint, data: data);
    if (response.success) {
      return Result.success(response.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to add transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> deleteTransport({required String endpoint}) async {
    ApiResponse response = await apiService.deleteData(endpoint: endpoint);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to delete transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> reachedTransport(
      {required String endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endpoint, data: data);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to reach location";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> updateTransport(
      {required String endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.updateData(endpoint: endpoint, data: data);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to update transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> declearCheckListCompletion(
      {required String endpoint}) async {
    ApiResponse response = await apiService.getData(
      endpoint: endpoint,
    );
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to complete checklist";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> getOtp(
      {required String endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint, data: data);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get OTP";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> verifyOtp({required String endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to verify OTP";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> returnTask({required String endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to return task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }

  Future<Result<dynamic>> taskAccomplish({required String endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      return Result.success(response.data?.data ?? {});
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to accomplish task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }
}
