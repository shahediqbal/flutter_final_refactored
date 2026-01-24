import 'dart:developer';

import 'package:TradeZentrum/app/model/get_tasks_model.dart';

import 'package:TradeZentrum/app/services/api_services.dart';

class HomeRepository {
  ApiService apiService = ApiService();

  getTasks({
    String? endPoint,
  }) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      if (response.data!.statusCode == 200) {
        var res = GetTasksModel.fromJson(response.data!.data);
        return {"data": res.dataObj!.data ?? {}, "status": true};
      }
      // FIXED: This was trying to access response.error when response.success is true
      // If statusCode is not 200 but success is true, handle it properly
      log("Get Tasks non-200 status: ${response.data!.statusCode}");
      var errorMsg = response.data?.data?['message'] ??
          response.data?.data?['errMsg'] ??
          "Failed to get tasks";
      return {"data": errorMsg, "status": false};
    } else {
      // Request failed completely
      var errorData = response.error?.data;
      String errorMsg = "Failed to get tasks";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return {"data": errorMsg, "status": false};
    }
  }
}
