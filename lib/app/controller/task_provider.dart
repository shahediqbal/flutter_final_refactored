// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:developer';

import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/controller/home_provider.dart';
import 'package:TradeZentrum/app/model/locations_model.dart';
import 'package:TradeZentrum/app/model/task_details_model.dart';
import 'package:TradeZentrum/app/model/vehicles_model.dart';
import 'package:TradeZentrum/app/providers.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ActivityType { up, down }

class TaskState {
  final bool isLoading;
  final TaskDetailsData? taskDetails;
  final List<LocationDetails> locations;
  final List<VehicleData> vehicles;
  final String? errorMessage;
  // UI State for filtering
  final List<LocationDetails> filteredLocations;
  // Transports specific to the current activity (0 or 1)
  final List<TaskTransportationData> currentTransports;

  // Specific for Checklist
  final bool isChecklistValid;

  // Specific for OTP
  final bool isOtpSent;
  final bool isOtpVerified;
  final int otpTimeDuration; // in seconds
  final String otpErrorMessage;

  TaskState({
    this.isLoading = false,
    this.taskDetails,
    this.locations = const [],
    this.vehicles = const [],
    this.errorMessage,
    this.filteredLocations = const [],
    this.currentTransports = const [],
    this.isChecklistValid = false,
    this.isOtpSent = false,
    this.isOtpVerified = false,
    this.otpTimeDuration = 1800, // default 30 mins
    this.otpErrorMessage = '',
  });

  TaskState copyWith({
    bool? isLoading,
    TaskDetailsData? taskDetails,
    List<LocationDetails>? locations,
    List<VehicleData>? vehicles,
    String? errorMessage,
    List<LocationDetails>? filteredLocations,
    List<TaskTransportationData>? currentTransports,
    bool? isChecklistValid,
    bool? isOtpSent,
    bool? isOtpVerified,
    int? otpTimeDuration,
    String? otpErrorMessage,
  }) {
    return TaskState(
      isLoading: isLoading ?? this.isLoading,
      taskDetails: taskDetails ?? this.taskDetails,
      locations: locations ?? this.locations,
      vehicles: vehicles ?? this.vehicles,
      // If error passed, use it. If not passed (null), use null to clear it?
      // Existing code used `errorMessage: errorMessage,` which clears it.
      // I'll switch to `?? this.errorMessage` to preserve it unless explicitly handled,
      // but to match previous behavior of clearing if not sent:
      errorMessage: errorMessage ?? this.errorMessage,
      filteredLocations: filteredLocations ?? this.filteredLocations,
      currentTransports: currentTransports ?? this.currentTransports,
      isChecklistValid: isChecklistValid ?? this.isChecklistValid,
      isOtpSent: isOtpSent ?? this.isOtpSent,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      otpTimeDuration: otpTimeDuration ?? this.otpTimeDuration,
      otpErrorMessage: otpErrorMessage ?? this.otpErrorMessage,
    );
  }
}

// Params: TaskID, ActivityType (0=Up, 1=Down)
typedef TaskFamilyArg = ({String taskId, int activityType});

class TaskNotifier extends AutoDisposeFamilyNotifier<TaskState, TaskFamilyArg> {
  late final ApiUrl _apiUrl;

  @override
  TaskState build(TaskFamilyArg arg) {
    _apiUrl = ApiUrl();
    ref.onDispose(() {
      _otpTimer?.cancel();
    });
    // Schedule data loading after build completes
    Future(() => _loadData());
    return TaskState(isLoading: true);
  }

  Timer? _otpTimer;

  void _startOtpTimer() {
    _otpTimer?.cancel();
    state = state.copyWith(otpTimeDuration: 1800); // 30 minutes
    const oneSecond = Duration(seconds: 1);
    _otpTimer = Timer.periodic(oneSecond, (timer) {
      if (state.otpTimeDuration == 0) {
        state = state.copyWith(isOtpSent: false, otpTimeDuration: 1800);
        timer.cancel();
      } else {
        state = state.copyWith(otpTimeDuration: state.otpTimeDuration - 1);
      }
    });
  }

  Future<void> getOtp({required String number}) async {
    EasyLoading.show(status: 'Sending OTP...');
    final authNotifier = ref.read(authProvider.notifier);
    await authNotifier.getCurrentLocation();
    final authState = ref.read(authProvider);

    Map<String, dynamic> request = {
      "taskId": arg.taskId,
      "deliveryReceiverContactNo": number,
      "otpFromLat": authState.latitude,
      "otpFromLong": authState.longitude,
    };

    final repo = ref.read(taskDetailsRepositoryProvider);
    final result = await repo.getOtp(endPoint: _apiUrl.getOtp, data: request);

    EasyLoading.dismiss();

    result.when(success: (data) {
      state = state.copyWith(isOtpSent: true, otpErrorMessage: '');
      _startOtpTimer();
    }, failure: (f) {
      state = state.copyWith(otpErrorMessage: f.message, isOtpSent: false);
    });
  }

  Future<bool> verifyOtp({required String otp}) async {
    EasyLoading.show(status: 'Verifying...');
    final repo = ref.read(taskDetailsRepositoryProvider);

    // Adjusted to match controller logic: manually constructing query params
    String endPoint = "${_apiUrl.verityOtp}?otp=$otp&taskId=${arg.taskId}";

    final result = await repo.verifyOtp(endPoint: endPoint);

    EasyLoading.dismiss();

    return result.when(success: (_) {
      _otpTimer?.cancel();
      state = state.copyWith(
          isOtpVerified: true, otpTimeDuration: 0, otpErrorMessage: '');

      // Mark this soSystemNo as verified for other tasks in the same group
      final soSystemNo = state.taskDetails?.soSystemNo;
      ref.read(verifiedOtpProvider.notifier).markVerified(soSystemNo);

      return true;
    }, failure: (f) {
      state = state.copyWith(isOtpVerified: false, otpErrorMessage: f.message);
      return false;
    });
  }

  Future<void> _loadData() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await Future.wait([
        _getTaskDetails(),
        _getLocations(),
        _getVehicles(),
      ]);
    } catch (e, stack) {
      log("Error loading task data: $e", stackTrace: stack);
      state = state.copyWith(errorMessage: "Data load failed locally: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> _getTaskDetails() async {
    final repo = ref.read(taskDetailsRepositoryProvider);
    final result = await repo.getTaskDetails(
        endPoint: "${_apiUrl.getTaskDetails}${arg.taskId}");

    result.when(success: (data) {
      TaskDetailsModel model = TaskDetailsModel.fromJson(data);
      if (model.dataObj?.data != null) {
        var taskData = model.dataObj!.data!;

        // Filter Transportation Data based on activity type for current view
        List<TaskTransportationData> filteredTransports = [];
        if (taskData.taskTransportationData != null) {
          for (var item in taskData.taskTransportationData!) {
            if (item.taskTransporationWayStatus == arg.activityType) {
              filteredTransports.add(item);
            }
          }
        }

        // Do NOT overwrite taskData.taskTransportationData as we might need other items for validation
        // Check if OTP was already verified on the server for this task
        bool otpAlreadyVerified = (taskData.taskOtpVerified == 1);

        // Also check if any other task with the same soSystemNo has OTP verified
        final soSystemNo = taskData.soSystemNo;
        bool groupOtpVerified =
            ref.read(verifiedOtpProvider.notifier).isVerified(soSystemNo);

        if (otpAlreadyVerified || groupOtpVerified) {
          debugPrint(
              'OTP already verified for soSystemNo: $soSystemNo (server: $otpAlreadyVerified, group: $groupOtpVerified)');
          // Mark in provider for consistency
          ref.read(verifiedOtpProvider.notifier).markVerified(soSystemNo);
        }

        state = state.copyWith(
            taskDetails: taskData,
            currentTransports: filteredTransports,
            isOtpVerified: otpAlreadyVerified || groupOtpVerified);
      }
    }, failure: (f) {
      state = state.copyWith(errorMessage: f.message);
    });
  }

  Future<void> _getLocations() async {
    final repo = ref.read(taskDetailsRepositoryProvider);
    final result = await repo.getLocations(endPoint: _apiUrl.getLocations);
    result.when(success: (data) {
      LocationsModel model = LocationsModel.fromJson(data);
      state = state.copyWith(locations: model.dataObj ?? []);
    }, failure: (f) {
      debugPrint('Failed to load locations: ${f.message}');
    });
  }

  Future<void> _getVehicles() async {
    final repo = ref.read(taskDetailsRepositoryProvider);
    final result =
        await repo.getVehiclesList(endPoint: _apiUrl.getVehiclesList);
    result.when(success: (data) {
      VehiclesModel model = VehiclesModel.fromJson(data);
      state = state.copyWith(vehicles: model.dataObj?.data ?? []);
    }, failure: (f) {
      debugPrint('Failed to load vehicles: ${f.message}');
    });
  }

  // --- Actions ---

  Future<void> declareTaskStart() async {
    EasyLoading.show(status: 'Starting...');
    try {
      final authNotifier = ref.read(authProvider.notifier);
      await authNotifier.getCurrentLocation();

      final authState = ref.read(authProvider);
      final lat = authState.latitude;
      final long = authState.longitude;

      final repo = ref.read(taskDetailsRepositoryProvider);

      String endPoint =
          "${_apiUrl.declearTaskStart}${arg.taskId}/?startLat=$lat&startLong=$long";

      final result = await repo.declareTaskStart(endPoint: endPoint);

      result.when(success: (data) async {
        await _getTaskDetails(); // Refresh
      }, failure: (f) {
        state = state.copyWith(errorMessage: f.message);
      });
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<void> addTransport({
    required String cost,
    required String startLoc,
    required String endLoc,
    required String remarks,
    required int vehicleId,
  }) async {
    EasyLoading.show(status: 'Adding...');
    try {
      final authNotifier = ref.read(authProvider.notifier);
      await authNotifier.getCurrentLocation();
      final authState = ref.read(authProvider);
      Map<String, dynamic> request = {
        "taskId": arg.taskId,
        "taskTransportationCost": cost,
        "taskTransportationEndLat": null, // Backend logic?
        "taskTransportationEndLocation": endLoc,
        "taskTransportationEndLong": null,
        "taskTransportationRemarks": remarks,
        "taskTransportationStartLat": authState.latitude,
        "taskTransportationStartLocation": startLoc,
        "taskTransportationStartLong": authState.longitude,
        "taskTransportationVehicleId": vehicleId,
        "taskTransporationWayStatus": arg.activityType
      };

      final repo = ref.read(taskDetailsRepositoryProvider);
      final result = await repo.addTransport(
          endpoint: "${_apiUrl.addTransportation}${arg.taskId}", data: request);

      result.when(success: (_) async {
        await _getTaskDetails();
      }, failure: (f) {
        // Handle error
      });
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<void> updateTransport({
    required int transportId,
    required String cost,
    required String startLoc,
    required String endLoc,
    required String remarks,
    required int vehicleId,
  }) async {
    EasyLoading.show(status: 'Updating...');
    try {
      final authNotifier = ref.read(authProvider.notifier);
      await authNotifier.getCurrentLocation();
      final authState = ref.read(authProvider);
      Map<String, dynamic> request = {
        "taskTransportationAutoId": transportId,
        "taskId": arg.taskId,
        "taskTransportationCost": cost,
        "taskTransportationEndLat": null,
        "taskTransportationEndLocation": endLoc,
        "taskTransportationEndLong": null,
        "taskTransportationRemarks": remarks,
        "taskTransportationStartLat": authState.latitude,
        "taskTransportationStartLocation": startLoc,
        "taskTransportationStartLong": authState.longitude,
        "taskTransportationVehicleId": vehicleId,
        "taskTransporationWayStatus": arg.activityType
      };

      final repo = ref.read(taskDetailsRepositoryProvider);
      final result = await repo.updateTransport(
          endpoint: "${_apiUrl.updateTransportation}${arg.taskId}",
          data: request);

      result.when(success: (_) async {
        await _getTaskDetails();
      }, failure: (f) {
        // Handle error
      });
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<void> deleteTransport(String transportId) async {
    EasyLoading.show();
    final repo = ref.read(taskDetailsRepositoryProvider);
    final result = await repo.deleteTransport(
        endpoint: "${_apiUrl.deleteTransportation}$transportId/${arg.taskId}");
    EasyLoading.dismiss();
    result.when(success: (_) async {
      await _getTaskDetails();
    }, failure: (f) {
      debugPrint('Failed to delete transport: ${f.message}');
      EasyLoading.showError(f.message);
    });
  }

  Future<void> reachedTransport(
      {required String transportId, required String endLocation}) async {
    EasyLoading.show();
    final repo = ref.read(taskDetailsRepositoryProvider);
    final authNotifier = ref.read(authProvider.notifier);

    // Ensure location is updated
    await authNotifier.getCurrentLocation();
    final authState = ref.read(authProvider);

    // Use Body instead of Query Parameters for POST request
    final Map<String, dynamic> requestData = {
      "taskTransportationAutoId": transportId,
      "taskId": arg.taskId,
      "taskTransportationEndLocation": endLocation,
      "taskTransportationEndLat": authState.latitude,
      "taskTransportationEndLong": authState.longitude,
    };

    final result = await repo.reachedTransport(
      endpoint: "${_apiUrl.reachLocation}${arg.taskId}",
      data: requestData,
    );

    EasyLoading.dismiss();
    result.when(success: (_) async {
      await _getTaskDetails();
    }, failure: (f) {
      state = state.copyWith(errorMessage: f.message);
    });
  }

  Future<void> completeChecklistItem(String checklistDetailId) async {
    EasyLoading.show();
    final repo = ref.read(taskDetailsRepositoryProvider);
    // Endpoint seems to be base + /ID
    final result = await repo.declearCheckListCompletion(
      endpoint: "${_apiUrl.declearCheckListCompletion}/$checklistDetailId",
    );

    EasyLoading.dismiss();
    result.when(success: (_) async {
      await _getTaskDetails();
    }, failure: (f) {
      state = state.copyWith(errorMessage: f.message);
    });
  }

  Future<void> returnTask({required String endPoint}) async {
    EasyLoading.show();
    final repo = ref.read(taskDetailsRepositoryProvider);
    // Legacy: "$endPoint/$taskIdForReturn/return"
    // Assuming endPoint passed is ApiUrl().returnTask which is likely base url
    // and we need to append taskId
    final result =
        await repo.returnTask(endPoint: "$endPoint/${arg.taskId}/return");

    EasyLoading.dismiss();

    result.when(success: (data) async {
      // Refresh or handle navigation in UI by listening to state changes or return values
      // For now, let's just refresh properties
      await _getTaskDetails();
      // We might need a way to signal success to UI.
      // But usually user gets popped back.
    }, failure: (f) {
      state = state.copyWith(errorMessage: f.message);
    });
  }

  Future<bool> taskAccomplish({required String endPoint}) async {
    EasyLoading.show();
    final repo = ref.read(taskDetailsRepositoryProvider);
    // Legacy: "$endPoint$taskId"
    final result =
        await repo.taskAccomplish(endPoint: "$endPoint${arg.taskId}");
    EasyLoading.dismiss();

    return result.when(success: (data) {
      // Optimistically remove from home list immediately
      // This prevents the "ghost task" appearing briefly on home page
      final taskIdInt = int.tryParse(arg.taskId);
      if (taskIdInt != null) {
        ref.read(homeProvider.notifier).removeTask(taskIdInt);
      }
      return true;
    }, failure: (f) {
      state = state.copyWith(errorMessage: f.message);
      return false;
    });
  }
}

final taskProvider = NotifierProvider.family
    .autoDispose<TaskNotifier, TaskState, TaskFamilyArg>(TaskNotifier.new);
