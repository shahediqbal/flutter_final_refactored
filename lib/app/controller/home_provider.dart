import 'dart:async';

import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/model/get_tasks_model.dart';
import 'package:TradeZentrum/app/providers.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:TradeZentrum/src/router/app_router.dart'; // for rootNavigatorKey
import 'package:TradeZentrum/app/utils/const_funtion.dart'; // for enableLocationService

class HomeState {
  final bool isLoading;
  final List<TaskData> taskList;
  final String? error;
  final bool isFetched;

  HomeState({
    this.isLoading = false,
    this.taskList = const [],
    this.error,
    this.isFetched = false,
  });

  HomeState copyWith({
    bool? isLoading,
    List<TaskData>? taskList,
    String? error,
    bool? isFetched,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      taskList: taskList ?? this.taskList,
      error: error,
      isFetched: isFetched ?? this.isFetched,
    );
  }
}

class HomeNotifier extends Notifier<HomeState> {
  late final ApiUrl _apiUrl;
  StreamSubscription<Position>? _positionStream;

  @override
  HomeState build() {
    _apiUrl = ApiUrl();
    _listenToLocationUpdates();

    // Schedule initial fetch after build completes
    Future(() => getTasks());

    ref.onDispose(() {
      _positionStream?.cancel();
    });

    return HomeState();
  }

  Future<void> getTasks() async {
    debugPrint("=== GET TASKS STARTED ===");
    state = state.copyWith(isLoading: true, error: null);

    // We access the repository via the provider we created
    final homeRepository = ref.read(homeRepositoryProvider);

    debugPrint(
        "Calling homeRepository.getTasks with endpoint: ${_apiUrl.getTasks}");
    final result = await homeRepository.getTasks(endPoint: _apiUrl.getTasks);
    debugPrint("getTasks result: $result");

    result.when(success: (data) {
      debugPrint(
          "getTasks SUCCESS: data type=${data.runtimeType}, length=${data is List ? data.length : 'N/A'}");
      if (data is List) {
        // Assuming the repository returns a List of dynamic or TaskData objects
        // Original code: if (data is List) taskDataList.value = data;
        // Verify if data is already List<TaskData> or needs mapping
        // The repository analysis isn't here but assuming it returns correct list
        final tasks = data.cast<TaskData>().toList();
        debugPrint("Parsed ${tasks.length} tasks");
        state = state.copyWith(
          isLoading: false,
          isFetched: true,
          taskList: tasks,
        );
      } else {
        debugPrint("Data is not a List");
        state = state.copyWith(isLoading: false, isFetched: true);
      }
    }, failure: (f) {
      debugPrint("Get tasks FAILED: ${f.message}");
      state = state.copyWith(isLoading: false, error: f.message);
    });
  }

  /// Optimistically remove a task from the list (e.g., after accomplish)
  /// This prevents the "ghost task" appearing briefly on home page
  void removeTask(int taskId) {
    final updatedList =
        state.taskList.where((t) => t.taskId != taskId).toList();
    state = state.copyWith(taskList: updatedList);
  }

  void _listenToLocationUpdates() {
    const locationOptions = LocationSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 10,
    );

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationOptions).listen(
      (Position? position) async {
        if (position != null) {
          debugPrint(
              'Position update: ${position.latitude}, ${position.longitude}');
        }
      },
      onError: (e) {
        _showLocationErrorDialog();
      },
    );
  }

  // Replicating logic from const_funtion.dart but with Riverpod logout
  Future<void> _showLocationErrorDialog() async {
    final context = rootNavigatorKey.currentContext;
    if (context == null) return;

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(0.0))),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_off_rounded,
                    size: 80, color: Color(0xFF9c27b0)),
                SizedBox(height: 16),
                Text("TURN ON LOCATION!",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(
                    "You need to turn on your location or you will be logged out!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12)),
              ],
            ),
            actions: <Widget>[
              Row(children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Perform logout via Riverpod
                      ref.read(authProvider.notifier).logout();
                      Navigator.pop(context); // close dialog
                    },
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text("No Thanks!",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                    child: ElevatedButton(
                  onPressed: () async {
                    await enableLocationService();
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Turn On"),
                ))
              ])
            ],
          ),
        );
      },
    );
  }
}

final homeProvider =
    NotifierProvider<HomeNotifier, HomeState>(HomeNotifier.new);
