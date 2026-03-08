import 'package:go_router/go_router.dart';
// ignore_for_file: deprecated_member_use

import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/controller/task_provider.dart';
import 'package:TradeZentrum/app/dialogs/missed_end_location_dialog.dart';
import 'package:TradeZentrum/app/dialogs/task_not_started_dialog.dart';
import 'package:TradeZentrum/app/model/check_list_model.dart';
import 'package:TradeZentrum/app/model/task_details_model.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';

import 'package:TradeZentrum/app/screens/upActivityTask/widgets/task_detail_widget.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CheckListPage extends ConsumerStatefulWidget {
  final String pageTitle;
  final String taskId;
  final int activityType;

  const CheckListPage({
    super.key,
    required this.pageTitle,
    required this.taskId,
    this.activityType = 0,
  });

  @override
  ConsumerState<CheckListPage> createState() => _CheckListPageState();
}

class _CheckListPageState extends ConsumerState<CheckListPage> {
  // Local state for warnings if needed, but mostly driven by dialogs
  bool _warningCheckList = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final taskState = ref.watch(taskProvider(
        (taskId: widget.taskId, activityType: widget.activityType)));

    // Derived CheckList Data for UI mapping (Pending=0, Completed=1)
    final checkLists =
        _mapCheckList(taskState.taskDetails?.taskChecklistsData ?? []);

    return PopScope(
      canPop: true,
      child: InternetConnectivity(
        child: Scaffold(
          backgroundColor: ColorConstant.primaryBackground,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: CustomAppBar(
              toPage: "CheckListPage",
              pageTitle: widget.pageTitle,
              onBackTap: () => Navigator.pop(context),
              actions: [
                InkWell(
                  onTap: () => _handleNext(context, taskState, checkLists),
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorConstant().baseColor,
                    ),
                    padding: const EdgeInsets.all(6),
                    alignment: Alignment.center,
                    child: const Icon(Icons.chevron_right,
                        color: ColorConstant.secondaryThemeColor, size: 20),
                  ),
                ),
                const SizedBox(width: 15),
              ],
            ),
          ),
          body: taskState.isLoading || taskState.taskDetails == null
              ? Center(
                  child: CircularProgressIndicator(
                      color: ColorConstant().baseColor))
              : SingleChildScrollView(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(top: 15, right: 15, left: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TaskDetailWidget(
                          taskDetailsData: taskState.taskDetails!,
                          onPlayPauseButtonTap:
                              null, // No start task here, usually
                        ),
                        if (_requiredVerifyMobileNumber(
                            checkLists, taskState.taskDetails!, taskState))
                          _buildVerifyMobileBanner(context, taskState),
                        const SizedBox(height: 16),
                        Text("Check List",
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontSize: 18)),
                        const SizedBox(height: 4),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: checkLists.length,
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          itemBuilder: (context, index) {
                            final data = checkLists[index];
                            final isPending =
                                data.statusLsit![0].title == 'Pending';

                            return Card(
                              child: ListTile(
                                title: Text(data.title ?? "",
                                    style: theme.textTheme.bodyMedium),
                                trailing: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                        color: isPending
                                            ? ColorConstant().baseColor
                                            : ColorConstant.green),
                                  ),
                                  child: DropdownButton<StatusList>(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 4),
                                    value: data.statusLsit![0],
                                    onChanged: isPending
                                        ? (newValue) =>
                                            _updateCheckListItemStatus(
                                                context, newValue, taskState)
                                        : null,
                                    underline: Container(),
                                    items: data.statusLsit!.map((value) {
                                      return DropdownMenuItem<StatusList>(
                                        value: value,
                                        child: Text(
                                          value.title!,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                  color: isPending
                                                      ? ColorConstant()
                                                          .baseColor
                                                      : ColorConstant.green),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                enabled: !isPending,
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  // Helper Models mapping
  List<CheckList> _mapCheckList(List<TaskChecklistsData> rawList) {
    List<CheckList> list = [];
    for (var item in rawList) {
      if (item.checklistCompletionStatus == 0) {
        list.add(CheckList(title: item.taskChecklistName, statusLsit: [
          StatusList(title: "Pending", id: item.taskChecklistAutoId.toString()),
          StatusList(
              title: "Complete", id: item.taskChecklistAutoId.toString()),
        ]));
      } else {
        list.add(CheckList(title: item.taskChecklistName, statusLsit: [
          StatusList(
              title: "Completed", id: item.taskChecklistAutoId.toString())
        ]));
      }
    }
    return list;
  }

  bool _requiredVerifyMobileNumber(
      List<CheckList> list, TaskDetailsData details, TaskState taskState) {
    // If OTP is already verified (either for this task or another task in the same group), no need to show verification banner
    if (taskState.isOtpVerified) {
      return false;
    }

    bool value = false;
    for (var data in list) {
      if (data.title == "Product_Delivery") {
        value = true;
        break;
      }
    }
    if (value) {
      if (details.taskGroupId != "C") {
        value = true;
      } else {
        value = false;
      }
    }
    return value;
  }

  Widget _buildVerifyMobileBanner(BuildContext context, TaskState state) {
    final verified = state.isOtpVerified;
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: verified ? ColorConstant.green : ColorConstant().baseColor,
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: () {
          if (!verified) _verifyMobileAction(context, state);
        },
        title: RichText(
          text: TextSpan(children: [
            WidgetSpan(
                child: Image.asset("assets/ic_verify_mobile.png",
                    height: 24,
                    width: 24,
                    color: ColorConstant.secondaryThemeColor)),
            const WidgetSpan(child: SizedBox(width: 15)),
            TextSpan(
                text: verified
                    ? "Mobile number verified"
                    : "Verify mobile number",
                style: theme.textTheme.titleLarge!.copyWith(
                    color: verified
                        ? Colors.white
                        : ColorConstant.secondaryThemeColor))
          ]),
        ),
        trailing: verified
            ? const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.done, color: Colors.green))
            : const Icon(Icons.arrow_forward_ios_outlined,
                color: ColorConstant.secondaryThemeColor, size: 20),
      ),
    );
  }

  Future<void> _updateCheckListItemStatus(
      BuildContext context, StatusList? newValue, TaskState state) async {
    final authNotifier = ref.read(authProvider.notifier);
    if (!await authNotifier.checkLocationStatus()) {
      authNotifier.logout();
      return;
    }
    if (!context.mounted) return;

    if (newValue?.title == 'Complete') {
      if (!_validateTransports(context, state)) return;

      // Block checklist completion if OTP verification is required but not done
      final checkLists =
          _mapCheckList(state.taskDetails?.taskChecklistsData ?? []);
      if (_requiredVerifyMobileNumber(checkLists, state.taskDetails!, state)) {
        _showDialog(
            context,
            AlertDialog(
              icon: const Icon(Icons.phone_android,
                  size: 50, color: Colors.orange),
              title: const Text("OTP Verification Required"),
              content: const Text(
                  "Please verify the mobile number before completing checklist items."),
              actions: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ));
        return;
      }

      final notifier = ref.read(taskProvider(
          (taskId: widget.taskId, activityType: widget.activityType)).notifier);
      await notifier.completeChecklistItem(newValue!.id!);
    }
  }

  bool _validateTransports(BuildContext context, TaskState state) {
    // ALL tasks must be started before completing checklist items
    if (state.taskDetails!.taskStartTime == null) {
      _showDialog(
          context,
          TaskNotStartedDialog(
              onOkayButtonPressed: () => Navigator.pop(context),
              warningText: "Start your task first."));
      return false;
    }

    // UNIVERSAL RULE: If ANY transport exists, ALL must be "Reached"
    // This applies to ALL task types including Child tasks
    final transports = state.currentTransports;
    for (var transport in transports) {
      if (transport.taskTransportationEndLat == null) {
        _showDialog(
            context,
            MissedEndLocationDialog(
                onOkayButtonPressed: () => Navigator.pop(context)));
        return false;
      }
    }
    return true;
  }

  /// Determines if a task requires OTP verification
  ///
  /// TaskGroupId Logic (assigned by server based on TaskDestination grouping):
  /// - NULL = Solo task → Requires OTP if Product_Delivery
  /// - "P"  = Parent task → Requires OTP if Product_Delivery
  Future<void> _handleNext(
      BuildContext context, TaskState state, List<CheckList> list) async {
    final authNotifier = ref.read(authProvider.notifier);
    if (!await authNotifier.checkLocationStatus()) {
      authNotifier.logout();
      return;
    }
    if (!context.mounted) return;

    if (!_validateTransports(context, state)) return;

    // Check for pending items
    bool hasPending = list.any((l) => l.statusLsit![0].title == "Pending");

    if (hasPending) {
      showDialog(
          context: context,
          builder: (dialogContext) {
            return StatefulBuilder(builder: (context, setState) {
              return AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.checklist, size: 60),
                    const Text("MISSED A CHECKLIST!!!"),
                    const Text("You have Pending checklist items!"),
                    CheckboxListTile(
                        value: _warningCheckList,
                        title: Text("Pending"),
                        onChanged: (v) =>
                            setState(() => _warningCheckList = v!))
                  ],
                ),
                actions: [
                  ElevatedButton(
                      onPressed: () {
                        if (_warningCheckList) {
                          Navigator.pop(dialogContext);
                          _navigateToDown(context);
                        }
                      },
                      child: Text("Continue"))
                ],
              );
            });
          });
    } else {
      _navigateToNextStep(context, state);
    }
  }

  /// Navigate to next step - ALL tasks go to Down Activity
  ///
  /// Mandatory Flow for ALL tasks:
  /// Home → Up Activity → Checklist → Down Activity → Accomplish → Home
  void _navigateToNextStep(BuildContext context, TaskState state) {
    // ALL tasks follow the same flow - go to Down Activity
    _navigateToDown(context);
  }

  void _navigateToDown(BuildContext context) {
    context.pushReplacementNamed('down_activity', queryParameters: {
      'taskId': widget.taskId,
      'pageTitle': widget.pageTitle
    });
  }

  void _verifyMobileAction(BuildContext context, TaskState state) {
    context
        .pushNamed('mobile_verify', queryParameters: {'taskId': widget.taskId});
  }

  void _showDialog(BuildContext context, Widget child) {
    showDialog(context: context, builder: (_) => child);
  }
}
