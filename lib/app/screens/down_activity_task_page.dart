// ignore_for_file: deprecated_member_use

import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/controller/task_provider.dart';
import 'package:TradeZentrum/app/dialogs/location_arrival_confirmation_dialog.dart';
import 'package:TradeZentrum/app/dialogs/missed_end_location_dialog.dart';
import 'package:TradeZentrum/app/model/locations_model.dart';
import 'package:TradeZentrum/app/model/task_details_model.dart';
import 'package:TradeZentrum/app/model/vehicles_model.dart';
import 'package:TradeZentrum/app/screens/checklist_page.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/widgets/task_detail_widget.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/widgets/transport_list_item.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../dialogs/task_accomplish_confirmation_dialog.dart';
import '../dialogs/task_accomplish_success_dialog.dart';

class DownActivityTaskPage extends ConsumerStatefulWidget {
  final String pageTitle;
  final String taskId;

  const DownActivityTaskPage({
    super.key,
    required this.pageTitle,
    required this.taskId,
  });

  @override
  ConsumerState<DownActivityTaskPage> createState() =>
      _DownActivityTaskPageState();
}

class _DownActivityTaskPageState extends ConsumerState<DownActivityTaskPage> {
  // GlobalKeys for SlideAction widgets (must be stable across rebuilds)
  final _returnSlideKey = GlobalKey();
  final _accomplishSlideKey = GlobalKey();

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
  int? _editingTransportId; // Track transport being edited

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
    _editingTransportId = null; // Clear editing state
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
        .read(taskProvider((taskId: widget.taskId, activityType: 1)))
        .vehicles;
    try {
      _selectedVehicle =
          vehicles.firstWhere((element) => element.key.toString() == vehicleId);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    // Activity Type 1 for Down Activity
    final taskState =
        ref.watch(taskProvider((taskId: widget.taskId, activityType: 1)));
    final notifier = ref
        .read(taskProvider((taskId: widget.taskId, activityType: 1)).notifier);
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
              toPage: "DownActivityTaskPage",
              pageTitle: widget.pageTitle,
              actions: [
                _buildChecklistButton(context, taskState),
                const SizedBox(width: 15),
              ],
            ),
          ),
          // Always show action buttons - accomplish should be accessible regardless of data state
          bottomNavigationBar:
              _buildActionButtons(context, taskState, notifier),
          body: taskState.isLoading
              ? Center(
                  child: CircularProgressIndicator(
                      color: ColorConstant().baseColor))
              : taskState.errorMessage != null
                  ? Center(child: Text("Error: ${taskState.errorMessage}"))
                  : taskState.taskDetails == null
                      ? const Center(child: Text("No Data Found"))
                      : SingleChildScrollView(
                          child: Column(
                            children: [
                              _buildContent(
                                  context, taskState, notifier, theme),
                              // Remove duplicated buttons from here
                              // const SizedBox(height: 20),
                              // _buildActionButtons(context, taskState, notifier),
                              const SizedBox(height: 30),
                            ],
                          ),
                        ),
        ),
      ),
    );
  }

  Widget _buildChecklistButton(BuildContext context, TaskState state) {
    return InkWell(
      onTap: () async {
        final taskStartTime = state.taskDetails?.taskStartTime;
        if (taskStartTime == null || taskStartTime.isEmpty) {
          _showDialog(context, 'Task Not Started',
              'Please start task first then add transport then use this button for next action');
          return;
        }

        final authNotifier = ref.read(authProvider.notifier);
        if (!await authNotifier.checkLocationStatus()) return;
        if (!context.mounted) return;

        // UNIVERSAL RULE: If ANY transport exists, ALL must be "Reached"
        // This applies to ALL task types including Child tasks
        final transports = state.currentTransports;
        for (var transport in transports) {
          if (transport.taskTransportationEndLat == null) {
            showDialog(
                context: context,
                builder: (_) => MissedEndLocationDialog(
                    onOkayButtonPressed: () => Navigator.pop(context)));
            return;
          }
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CheckListPage(
              pageTitle: widget.pageTitle,
              taskId: widget.taskId,
              activityType: 1, // Pass activity type for Down
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle, color: ColorConstant().baseColor),
        padding: const EdgeInsets.all(6),
        alignment: Alignment.center,
        child: const Icon(Icons.list,
            color: ColorConstant.secondaryThemeColor, size: 20),
      ),
    );
  }

  Widget _buildContent(BuildContext context, TaskState state,
      TaskNotifier notifier, ThemeData theme) {
    final transports = state.currentTransports;

    return Padding(
      padding: const EdgeInsets.only(top: 15, right: 15, left: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskDetailWidget(
            taskDetailsData: state.taskDetails!,
            // If "Start" logic is shared, we enable it.
            // In Down Activity, usually task is already started.
            onPlayPauseButtonTap: null,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Down Activity",
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
              ElevatedButton(
                onPressed: () =>
                    _handleAddTransportPress(context, state, notifier, theme),
                child: Row(
                  children: [
                    Image.asset("assets/ic_add_transport.png",
                        height: 20,
                        width: 20,
                        color: ColorConstant.secondaryThemeColor),
                    const SizedBox(width: 8),
                    const Text("ADD"),
                  ],
                ),
              )
            ],
          ),
          if (transports.isNotEmpty)
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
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
            )
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context, TaskState state, TaskNotifier notifier) {
    // Return and Accomplish Buttons
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Return Slide
          Visibility(
            visible: false, // Temporary hidden as per request
            child: SlideAction(
              text: "Return",
              textStyle: TextStyle(color: Colors.white, fontSize: 18),
              outerColor: Colors.red,
              innerColor: Colors.white,
              key: _returnSlideKey,
              onSubmit: () async {
                await notifier.returnTask(endPoint: ApiUrl().returnTask);
                if (context.mounted && state.errorMessage == null) {
                  Navigator.pop(context, true);
                }
              },
            ),
          ),

          // Accomplish Slide - Always visible as per requirement
          SlideAction(
            text: "Accomplish",
            textStyle: TextStyle(color: Colors.white, fontSize: 18),
            outerColor: Colors.green,
            innerColor: Colors.white,
            key: _accomplishSlideKey,
            onSubmit: () {
              // UNIVERSAL RULE: If ANY transport exists, ALL must be "Reached"
              final transports = state.currentTransports;
              for (var transport in transports) {
                if (transport.taskTransportationEndLat == null) {
                  showDialog(
                      context: context,
                      builder: (_) => MissedEndLocationDialog(
                          onOkayButtonPressed: () => Navigator.pop(context)));
                  return null; // Return null to indicate validation failed
                }
              }

              // All transports are "Reached" (or no transports exist), allow accomplish
              return showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (dialogContext) {
                    // Use a separate context variable to avoid confusion
                    return TaskAccomplishConfirmationDialog(
                      onNoButtonPressed: () => Navigator.pop(dialogContext),
                      onYesButtonPressed: () async {
                        Navigator.pop(dialogContext); // Close Confirmation

                        bool success = await notifier.taskAccomplish(
                            endPoint: ApiUrl().taskAccomplish);

                        if (success && context.mounted) {
                          // Using the parent context 'context' which is DownActivityTaskPage
                          showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => TaskAccomplishSuccessDialog(
                                    onGoHomePressed: () {
                                      context.goNamed('home',
                                          queryParameters: {'reload': 'true'});
                                    },
                                  ));
                        }
                      },
                    );
                  });
            },
          ),
        ],
      ),
    );
  }

  Future<void> _handleAddTransportPress(BuildContext context, TaskState state,
      TaskNotifier notifier, ThemeData theme) async {
    final transports = state.currentTransports;

    // Check if ALL transports have been marked as "Reached" before allowing new addition
    for (var transport in transports) {
      if (transport.taskTransportationEndLat == null) {
        showDialog(
            context: context,
            builder: (_) => MissedEndLocationDialog(
                onOkayButtonPressed: () => Navigator.pop(context)));
        return;
      }
    }

    // All transports are "Reached" (or no transports exist), allow adding new
    _showBottomSheet(context, isEdit: false, theme: theme, notifier: notifier);
  }

  Future<void> _onOptionSelect(String value, TaskTransportationData transport,
      TaskNotifier notifier, ThemeData theme) async {
    final authNotifier = ref.read(authProvider.notifier);
    if (!await authNotifier.checkLocationStatus()) return;
    if (!mounted) return;

    if (value == 'Edit') {
      _editingTransportId = transport
          .taskTransportationAutoId; // Track which transport is being edited
      _populateForm(
        from: transport.taskTransportationStartLocation ?? "",
        to: transport.taskTransportationEndLocation ?? "",
        vehicle: transport.vehicleName ?? "",
        vehicleId: transport.vehicleId.toString(),
        fare: transport.taskTransportationCost.toString(),
        remark: transport.taskTransportationRemarks ?? "",
      );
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
              .read(taskProvider((taskId: widget.taskId, activityType: 1)))
              .locations;
          // Filter out locations that are empty if needed, or sort

          return Padding(
            padding: EdgeInsets.fromLTRB(
                16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 32),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Text('Add Transport', style: theme.textTheme.titleLarge),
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
                  ValueListenableBuilder(
                      valueListenable: _showVehicleValidate,
                      builder: (context, bool show, _) {
                        return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SearchAnchor(
                                  searchController: _searchVehicleController,
                                  builder: (context, controller) {
                                    return TextFormField(
                                      controller: controller,
                                      readOnly: true,
                                      onTap: () => controller.openView(),
                                      decoration: InputDecoration(
                                        labelText: "Vehicle",
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                      ),
                                    );
                                  },
                                  suggestionsBuilder: (context, controller) {
                                    final vehicles = ref
                                        .read(taskProvider((
                                          taskId: widget.taskId,
                                          activityType: 1
                                        )))
                                        .vehicles;
                                    return vehicles.map((v) => ListTile(
                                          title: Text(v.value ?? ""),
                                          onTap: () {
                                            _selectedVehicle = v;
                                            controller.closeView(v.value ?? "");
                                          },
                                        ));
                                  }),
                              if (show)
                                Text("Required",
                                    style: TextStyle(color: Colors.red))
                            ]);
                      }),
                  const SizedBox(height: 10),
                  // Fare
                  TextField(
                    controller: _fareController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        labelText: "Fare",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12))),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _remarkController,
                    decoration: InputDecoration(
                        labelText: "Remark",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12))),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () {
                          // Validation
                          if (_searchFromController.text.isEmpty) {
                            _showFromValidate.value = true;
                            return;
                          }
                          if (_searchToController.text.isEmpty) {
                            _showToValidate.value = true;
                            return;
                          }
                          if (_searchVehicleController.text.isEmpty) {
                            _showVehicleValidate.value = true;
                            return;
                          }
                          if (_fareController.text.isEmpty) {
                            _showFareValidate.value = true;
                            return;
                          }

                          if (isEdit && _editingTransportId != null) {
                            // Update existing transport
                            notifier.updateTransport(
                                transportId: _editingTransportId!,
                                cost: _fareController.text,
                                startLoc: _searchFromController.text,
                                endLoc: _searchToController.text,
                                remarks: _remarkController.text,
                                vehicleId: _selectedVehicle?.key ?? 0);
                          } else {
                            // Add new transport
                            notifier.addTransport(
                                cost: _fareController.text,
                                startLoc: _searchFromController.text,
                                endLoc: _searchToController.text,
                                remarks: _remarkController.text,
                                vehicleId: _selectedVehicle?.key ?? 0);
                          }
                          Navigator.pop(context);
                        },
                        child: Text(isEdit ? "Update" : "Save")),
                  )
                ],
              ),
            ),
          );
        });
  }

  Widget _buildSearchField(String label, SearchController controller,
      ValueNotifier<bool> validateNotifier,
      {required List<LocationDetails> suggestions}) {
    return ValueListenableBuilder(
        valueListenable: validateNotifier,
        builder: (context, bool show, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchAnchor(
                  searchController: controller,
                  viewBackgroundColor: const Color(0xFFE8F0FE),
                  builder: (context, controller) {
                    return TextFormField(
                      controller: controller,
                      readOnly: true,
                      onTap: () => controller.openView(),
                      decoration: InputDecoration(
                        labelText: label,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    );
                  },
                  suggestionsBuilder: (context, controller) {
                    final filtered = suggestions.where((l) =>
                        (l.locationName?.toLowerCase() ?? "")
                            .contains(controller.text.toLowerCase()));
                    return filtered.map((l) => ListTile(
                          title: Text(l.locationName ?? ""),
                          onTap: () {
                            controller.closeView(l.locationName ?? "");
                          },
                        ));
                  }),
              if (show) Text("Required", style: TextStyle(color: Colors.red))
            ],
          );
        });
  }

  void _showDialog(BuildContext context, String title, String content) {
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
                title: Text(title),
                content: Text(content),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("OK"))
                ]));
  }
}
