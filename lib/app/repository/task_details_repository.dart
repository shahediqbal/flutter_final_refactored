import 'dart:developer';

import 'package:TradeZentrum/app/services/api_services.dart';

class TaskDetailsRepository {
  ApiService apiService = ApiService();

  declareTaskStart({
    String? endPoint,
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
          return {"data": dataObj['data'] ?? {}, "status": true};
        }
        return {"data": dataObj ?? {}, "status": true};
      }
      return {"data": responseData ?? {}, "status": true};
    } else {
      // FIXED: Handle both 'errMsg' and 'ErrMsg' (C# uses capital E)
      var errorData = response.error?.data;
      String errorMsg = "Failed to start task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  getTaskDetails({
    String? endPoint,
  }) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      log("Individual Task details: ${response.data}");
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get task details";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  getLocations({String? endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? "";
      }
      return {"data": errorMsg, "status": false};
    }
  }

  getVehiclesList({String? endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      log("Vehicles List: ${response.data}");
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get vehicles";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  addTransport({String? endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endpoint, data: data);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to add transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  deleteTransport({String? endpoint}) async {
    ApiResponse response = await apiService.deleteData(endpoint: endpoint);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to delete transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  reachedTransport({String? endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endpoint, data: data);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to reach location";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  updateTransport({String? endpoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.updateData(endpoint: endpoint, data: data);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to update transport";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  declearCheckListCompletion({String? endpoint}) async {
    ApiResponse response = await apiService.getData(
      endpoint: endpoint,
    );
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to complete checklist";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  getOtp({String? endPoint, Map<String, dynamic>? data}) async {
    ApiResponse response =
        await apiService.postData(endpoint: endPoint!, data: data);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to get OTP";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  verifyOtp({String? endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint!);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to verify OTP";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  returnTask({String? endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint!);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to return task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }

  taskAccomplish({String? endPoint}) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint!);
    if (response.success) {
      return {"data": response.data ?? {}, "status": true};
    } else {
      var errorData = response.error?.data;
      String errorMsg = "Failed to accomplish task";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }
}
