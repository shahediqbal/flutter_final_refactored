// ignore_for_file: deprecated_member_use

import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/controller/task_provider.dart';
import 'package:TradeZentrum/app/dialogs/location_arrival_confirmation_dialog.dart';
import 'package:TradeZentrum/app/dialogs/missed_end_location_dialog.dart';
import 'package:TradeZentrum/app/dialogs/start_task_dialog.dart';
import 'package:TradeZentrum/app/dialogs/task_not_started_dialog.dart';
import 'package:TradeZentrum/app/model/locations_model.dart';
import 'package:TradeZentrum/app/model/task_details_model.dart';
import 'package:TradeZentrum/app/model/vehicles_model.dart';
import 'package:TradeZentrum/app/screens/checklist_page.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/widgets/task_detail_widget.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/widgets/transport_list_item.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpActivityTaskPage extends ConsumerStatefulWidget {
  final String pageTitle;
  final String taskId;

  const UpActivityTaskPage({
    super.key,
    required this.pageTitle,
    required this.taskId,
  });

  @override
  ConsumerState<UpActivityTaskPage> createState() => _UpActivityTaskPageState();
}

class _UpActivityTaskPageState extends ConsumerState<UpActivityTaskPage> {
  // UI Controllers
  late final SearchController _searchFromController;
  late final SearchController _searchToController;
  late final SearchController _searchVehicleController;
  late final TextEditingController _fareController;
  late final TextEditingController _remarkController;

  // UI State for Validation
  final ValueNotifier<bool> _showFromValidate = ValueNotifier(false);
  final ValueNotifier<bool> _showToValidate = ValueNotifier(false);
  final ValueNotifier<bool> _showVehicleValidate = ValueNotifier(false);
  final ValueNotifier<bool> _showFareValidate = ValueNotifier(false);

  VehicleData? _selectedVehicle;
  int? _editingTransportId;

  @override
  void initState() {
    super.initState();
    _searchFromController = SearchController();
    _searchToController = SearchController();
    _searchVehicleController = SearchController();
    _fareController = TextEditingController();
    _remarkController = TextEditingController();
  }

  @override
  void dispose() {
    _searchFromController.dispose();
    _searchToController.dispose();
    _searchVehicleController.dispose();
    _fareController.dispose();
    _remarkController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _searchFromController.clear();
    _searchToController.clear();
    _searchVehicleController.clear();
    _fareController.clear();
    _remarkController.clear();
    _showFromValidate.value = false;
    _showToValidate.value = false;
    _showVehicleValidate.value = false;
    _showFareValidate.value = false;
    _selectedVehicle = null;
    _editingTransportId = null;
  }

  void _populateForm({
    required String from,
    required String to,
    required String vehicle,
    required String vehicleId,
    required String fare,
    required String remark,
  }) {
    _searchFromController.text = from;
    _searchToController.text = to;
    _searchVehicleController.text = vehicle;
    _fareController.text = fare;
    _remarkController.text = remark;

    final vehicles = ref
        .read(taskProvider((taskId: widget.taskId, activityType: 0)))
        .vehicles;
    try {
      _selectedVehicle =
          vehicles.firstWhere((element) => element.key.toString() == vehicleId);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    // Activity Type 0 for Up Activity
    final taskState =
        ref.watch(taskProvider((taskId: widget.taskId, activityType: 0)));
    final notifier = ref
        .read(taskProvider((taskId: widget.taskId, activityType: 0)).notifier);
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final authNotifier = ref.read(authProvider.notifier);
        if (!await authNotifier.checkLocationStatus()) {
          authNotifier.logout();
        } else {
          if (context.mounted) Navigator.pop(context, true);
        }
      },
      child: InternetConnectivity(
        child: Scaffold(
          backgroundColor: ColorConstant.primaryBackground,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: CustomAppBar(
              toPage: "UpActivityTaskPage",
              pageTitle: widget.pageTitle,
              actions: [
                _buildChecklistButton(context, taskState),
                const SizedBox(width: 15),
              ],
            ),
          ),
          body: taskState.isLoading
              ? Center(
                  child: CircularProgressIndicator(
                      color: ColorConstant().baseColor))
              : taskState.errorMessage != null
                  ? Center(child: Text("Error: ${taskState.errorMessage}"))
                  : taskState.taskDetails == null
                      ? const Center(child: Text("No task data"))
                      : _buildBody(context, taskState, notifier, theme),
        ),
      ),
    );
  }

  Widget _buildChecklistButton(BuildContext context, TaskState taskState) {
    return InkWell(
      onTap: () async {
        final authNotifier = ref.read(authProvider.notifier);
        if (!await authNotifier.checkLocationStatus()) {
          authNotifier.logout();
          return;
        }
        if (!context.mounted) return;

        final taskDetails = taskState.taskDetails;
        if (taskDetails == null) return;

        // Check if task is started - ALL tasks must be started
        if (taskDetails.taskStartTime == null) {
          showDialog(
            context: context,
            builder: (context) => TaskNotStartedDialog(
              onOkayButtonPressed: () => Navigator.pop(context),
              warningText: "Start your task first.",
            ),
          );
          return;
        }

        // Child tasks ("C") share parent's transport - skip transport REQUIREMENT
        // But if they add any transport, it MUST be "Reached" before proceeding
        final isChildTask = taskDetails.taskGroupId == "C";
        final transports = taskState.currentTransports;

        // Non-child tasks MUST have at least one transport
        if (!isChildTask && transports.isEmpty) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("No Transport Added"),
              content: const Text(
                  "Please add at least one transport before proceeding."),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
          return;
        }

        // UNIVERSAL RULE: If ANY transport exists, ALL must be "Reached"
        for (var transport in transports) {
          if (transport.taskTransportationEndLat == null) {
            showDialog(
              context: context,
              builder: (context) => MissedEndLocationDialog(
                onOkayButtonPressed: () => Navigator.pop(context),
              ),
            );
            return;
          }
        }

        // Navigate to checklist
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CheckListPage(
              pageTitle: widget.pageTitle,
              taskId: widget.taskId,
              activityType: 0,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ColorConstant().baseColor,
        ),
        padding: const EdgeInsets.all(6),
        alignment: Alignment.center,
        child: const Icon(
          Icons.chevron_right,
          color: ColorConstant.secondaryThemeColor,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TaskState taskState,
      TaskNotifier notifier, ThemeData theme) {
    final transports = taskState.currentTransports;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 15, right: 15, left: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Task Details
            TaskDetailWidget(
              taskDetailsData: taskState.taskDetails!,
              onPlayPauseButtonTap: () {
                if (taskState.taskDetails!.taskStartTime == null) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return StartTaskDialog(
                        onNoButtonPressed: () => Navigator.pop(context),
                        onYesButtonPressed: () async {
                          Navigator.pop(context);
                          await notifier.declareTaskStart();
                        },
                      );
                    },
                  );
                }
              },
            ),
            const SizedBox(height: 10),

            /// Up Activity Header with Add Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Up Activity",
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (taskState.taskDetails!.taskStartTime == null) {
                      showDialog(
                        context: context,
                        builder: (context) => TaskNotStartedDialog(
                          onOkayButtonPressed: () => Navigator.pop(context),
                          warningText:
                              "Start your task first before adding transport.",
                        ),
                      );
                      return;
                    }

                    // Check if ALL transports have been marked as "Reached"
                    for (var transport in transports) {
                      if (transport.taskTransportationEndLat == null) {
                        showDialog(
                          context: context,
                          builder: (_) => MissedEndLocationDialog(
                            onOkayButtonPressed: () => Navigator.pop(context),
                          ),
                        );
                        return;
                      }
                    }

                    _resetForm();
                    _showBottomSheet(context,
                        isEdit: false, theme: theme, notifier: notifier);
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/ic_add_transport.png",
                        height: 20,
                        width: 20,
                        color: ColorConstant.secondaryThemeColor,
                      ),
                      const SizedBox(width: 8),
                      const Text("ADD"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            /// Transportation List
            if (transports.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 50),
                child: Center(
                  child: Text(
                    "No transport added yet.\nTap ADD to add transport.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: transports.length,
                itemBuilder: (context, index) {
                  final transport = transports[index];
                  return TransportListItem(
                    taskTransportationData: transport,
                    onSelected: (value) =>
                        _onOptionSelect(value, transport, notifier, theme),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _onOptionSelect(String value, TaskTransportationData transport,
      TaskNotifier notifier, ThemeData theme) async {
    final authNotifier = ref.read(authProvider.notifier);
    if (!await authNotifier.checkLocationStatus()) return;
    if (!mounted) return;

    if (value == 'Edit') {
      _populateForm(
        from: transport.taskTransportationStartLocation ?? "",
        to: transport.taskTransportationEndLocation ?? "",
        vehicle: transport.vehicleName ?? "",
        vehicleId: transport.vehicleId.toString(),
        fare: transport.taskTransportationCost.toString(),
        remark: transport.taskTransportationRemarks ?? "",
      );
      _editingTransportId = transport.taskTransportationAutoId;
      if (!mounted) return;
      _showBottomSheet(context, isEdit: true, theme: theme, notifier: notifier);
    } else if (value == 'Delete') {
      notifier.deleteTransport(transport.taskTransportationAutoId.toString());
    } else if (value == 'Reached') {
      if (!mounted) return;
      showDialog(
          context: context,
          builder: (dialogContext) => LocationArrivalConfirmationDialog(
                onNoButtonPressed: () => Navigator.pop(dialogContext),
                onYesButtonPressed: () {
                  notifier.reachedTransport(
                      transportId:
                          transport.taskTransportationAutoId.toString(),
                      endLocation:
                          transport.taskTransportationEndLocation ?? "");
                  Navigator.pop(dialogContext);
                },
              ));
    }
  }

  void _showBottomSheet(BuildContext context,
      {required bool isEdit,
      required ThemeData theme,
      required TaskNotifier notifier}) {
    if (!isEdit) _resetForm();

    showModalBottomSheet(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (context) {
          final locations = ref
              .read(taskProvider((taskId: widget.taskId, activityType: 0)))
              .locations;
          final vehicles = ref
              .read(taskProvider((taskId: widget.taskId, activityType: 0)))
              .vehicles;

          return Padding(
            padding: EdgeInsets.fromLTRB(
                16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 32),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Text(isEdit ? 'Edit Transport' : 'Add Transport',
                        style: theme.textTheme.titleLarge),
                    const Spacer(),
                    InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.cancel_outlined))
                  ]),
                  const SizedBox(height: 20),
                  // From
                  _buildSearchField(
                      "From", _searchFromController, _showFromValidate,
                      suggestions: locations),
                  const SizedBox(height: 10),

                  // To
                  _buildSearchField("To", _searchToController, _showToValidate,
                      suggestions: locations),
                  const SizedBox(height: 10),

                  // Vehicle
                  _buildVehicleField(
                      "Vehicle", _searchVehicleController, _showVehicleValidate,
                      suggestions: vehicles),
                  const SizedBox(height: 10),

                  // Fare
                  ValueListenableBuilder<bool>(
                    valueListenable: _showFareValidate,
                    builder: (context, showError, _) {
                      return TextField(
                        controller: _fareController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Fare",
                          errorText: showError ? "Required" : null,
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (_) => _showFareValidate.value = false,
                      );
                    },
                  ),
                  const SizedBox(height: 10),

                  // Remark
                  TextField(
                    controller: _remarkController,
                    decoration: const InputDecoration(
                      labelText: "Remark (Optional)",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        // Validate
                        bool isValid = true;
                        if (_searchFromController.text.isEmpty) {
                          _showFromValidate.value = true;
                          isValid = false;
                        }
                        if (_searchToController.text.isEmpty) {
                          _showToValidate.value = true;
                          isValid = false;
                        }
                        if (_searchVehicleController.text.isEmpty) {
                          _showVehicleValidate.value = true;
                          isValid = false;
                        }
                        if (_fareController.text.isEmpty) {
                          _showFareValidate.value = true;
                          isValid = false;
                        }

                        if (!isValid) return;

                        Navigator.pop(context);

                        if (isEdit && _editingTransportId != null) {
                          // Update existing transport
                          await notifier.updateTransport(
                            transportId: _editingTransportId!,
                            startLoc: _searchFromController.text,
                            endLoc: _searchToController.text,
                            vehicleId: _selectedVehicle?.key ?? 0,
                            cost: _fareController.text,
                            remarks: _remarkController.text,
                          );
                        } else {
                          // Add new transport
                          await notifier.addTransport(
                            startLoc: _searchFromController.text,
                            endLoc: _searchToController.text,
                            vehicleId: _selectedVehicle?.key ?? 0,
                            cost: _fareController.text,
                            remarks: _remarkController.text,
                          );
                        }
                      },
                      child: Text(isEdit ? "Update" : "Add"),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Widget _buildSearchField(String label, SearchController controller,
      ValueNotifier<bool> showValidate,
      {required List<LocationDetails> suggestions}) {
    return ValueListenableBuilder<bool>(
      valueListenable: showValidate,
      builder: (context, showError, _) {
        return SearchAnchor(
          searchController: controller,
          builder: (context, searchController) {
            return TextField(
              controller: TextEditingController(text: searchController.text),
              readOnly: true,
              onTap: () => searchController.openView(),
              decoration: InputDecoration(
                labelText: label,
                errorText: showError ? "Required" : null,
                border: const OutlineInputBorder(),
              ),
            );
          },
          suggestionsBuilder: (context, searchController) {
            return suggestions
                .where((loc) => (loc.locationName ?? '')
                    .toLowerCase()
                    .contains(searchController.text.toLowerCase()))
                .map((loc) => ListTile(
                      title: Text(loc.locationName ?? ''),
                      onTap: () {
                        searchController.closeView(loc.locationName ?? '');
                        showValidate.value = false;
                      },
                    ))
                .toList();
          },
        );
      },
    );
  }

  Widget _buildVehicleField(String label, SearchController controller,
      ValueNotifier<bool> showValidate,
      {required List<VehicleData> suggestions}) {
    return ValueListenableBuilder<bool>(
      valueListenable: showValidate,
      builder: (context, showError, _) {
        return SearchAnchor(
          searchController: controller,
          builder: (context, searchController) {
            return TextField(
              controller: TextEditingController(text: searchController.text),
              readOnly: true,
              onTap: () => searchController.openView(),
              decoration: InputDecoration(
                labelText: label,
                errorText: showError ? "Required" : null,
                border: const OutlineInputBorder(),
              ),
            );
          },
          suggestionsBuilder: (context, searchController) {
            return suggestions
                .where((v) => (v.value ?? '')
                    .toLowerCase()
                    .contains(searchController.text.toLowerCase()))
                .map((v) => ListTile(
                      title: Text(v.value ?? ''),
                      onTap: () {
                        searchController.closeView(v.value ?? '');
                        _selectedVehicle = v;
                        showValidate.value = false;
                      },
                    ))
                .toList();
          },
        );
      },
    );
  }
}
