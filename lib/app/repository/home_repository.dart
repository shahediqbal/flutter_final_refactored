import 'dart:developer';

import 'package:TradeZentrum/app/model/get_tasks_model.dart';

import 'package:TradeZentrum/app/services/api_services.dart';
import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';

class HomeRepository {
  final ApiService apiService;

  HomeRepository(this.apiService);

  Future<Result<dynamic>> getTasks({
    required String endPoint,
  }) async {
    ApiResponse response = await apiService.getData(endpoint: endPoint);
    if (response.success) {
      if (response.data!.statusCode == 200) {
        try {
          var res = GetTasksModel.fromJson(response.data!.data);
          return Result.success(res.dataObj!.data ?? []);
        } catch (e) {
          return Result.failure(
              const Failure.server(message: "Data parsing error"));
        }
      }
      log("Get Tasks non-200 status: ${response.data!.statusCode}");
      var errorMsg = response.data?.data?['message'] ??
          response.data?.data?['errMsg'] ??
          "Failed to get tasks";
      return Result.failure(Failure.server(message: errorMsg));
    } else {
      // Request failed completely
      var errorData = response.error?.data;
      String errorMsg = "Failed to get tasks";
      if (errorData is Map) {
        errorMsg = errorData['errMsg'] ?? errorData['ErrMsg'] ?? errorMsg;
      }
      return Result.failure(Failure.server(message: errorMsg));
    }
  }
}
