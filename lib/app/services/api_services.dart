import 'package:flutter/foundation.dart';
import 'package:TradeZentrum/app/utils/const_funtion.dart';
import 'package:dio/dio.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/services/secure_storage_instance.dart';
import 'package:TradeZentrum/app/utils/storage_key.dart';

class ApiService {
  final Dio _dio = Dio();
  static final _storage = secureStorage;

  final ApiUrl _apiUrl = ApiUrl();

  Future<Map<String, dynamic>> hearedConfigure() async {
    Map<String, dynamic> headers = {};
    // Read token directly from FlutterSecureStorage (not StorageService)
    var token = await _storage.read(key: StorageKey().token);
    debugPrint('=== API SERVICE hearedConfigure ===');
    debugPrint(
        'Token from storage: ${token != null ? "length: ${token.length}" : "NULL"}');
    bool authenticated = token != null && token.isNotEmpty;
    if (authenticated) {
      headers = {
        'Content-Type': 'application/json',
        "Accept": 'application/json',
        'Authorization': 'Bearer $token',
      };
      debugPrint('Headers configured WITH token');
    } else {
      headers = {
        'Content-Type': 'application/json',
      };
      debugPrint('Headers configured WITHOUT token');
    }
    return headers;
  }

  Future<ApiResponse> getData({required String endpoint}) async {
    Map<String, dynamic> headers = await hearedConfigure();
    debugPrint("Api url: ${_apiUrl.baseUrl + endpoint}, Method: Get");

    try {
      final response = await _dio.get(_apiUrl.baseUrl + endpoint,
          options: Options(headers: headers));
      debugPrint("Response status: ${response.statusCode}");
      return ApiResponse(success: true, data: response);
    } on DioException catch (error) {
      debugPrint("DioException: ${error.type}, ${error.message}");
      debugPrint("Response: ${error.response}");
      return ApiResponse(success: false, error: error.response);
    }
  }

  Future<ApiResponse> postData({
    required String endpoint,
    Map<String, dynamic>? data,
  }) async {
    Map<String, dynamic> headers = await hearedConfigure();
    debugPrint(
        "Api url: ${_apiUrl.baseUrl + endpoint}, Method: Post, Api body: $data");
    try {
      final response = await _dio.post(
        _apiUrl.baseUrl + endpoint,
        data: data,
        options: Options(headers: headers),
      );
      return ApiResponse(success: true, data: response);
    } on DioException catch (error) {
      debugPrint("Error: $error");
      endLoading();
      return ApiResponse(success: false, error: error.response);
    }
  }

  Future<ApiResponse> updateData({
    required String endpoint,
    Map<String, dynamic>? data,
  }) async {
    Map<String, dynamic> headers = await hearedConfigure();
    debugPrint(
        "Api url: ${_apiUrl.baseUrl + endpoint}, Method: Put, Api body: $data");
    try {
      final response = await _dio.put(
        _apiUrl.baseUrl + endpoint,
        data: data,
        options: Options(headers: headers),
      );
      return ApiResponse(success: true, data: response);
    } on DioException catch (error) {
      debugPrint("Error: $error");
      return ApiResponse(success: false, error: error.response);
    }
  }

  Future<ApiResponse> deleteData({required String endpoint}) async {
    Map<String, dynamic> headers = await hearedConfigure();
    debugPrint("Api url: ${_apiUrl.baseUrl + endpoint}, Method: Delete");
    try {
      final response = await _dio.delete(
        _apiUrl.baseUrl + endpoint,
        options: Options(headers: headers),
      );
      return ApiResponse(success: true, data: response);
    } on DioException catch (error) {
      debugPrint("Delete DioException: ${error.type}, ${error.message}");
      return ApiResponse(success: false, error: error.response);
    }
  }
}

class ApiResponse {
  final bool success;
  final Response? data;
  final Response? error;

  ApiResponse({required this.success, this.data, this.error});
}
