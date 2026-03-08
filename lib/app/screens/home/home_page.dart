import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/controller/home_provider.dart';

import 'package:TradeZentrum/app/model/get_tasks_model.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/screens/home/widgets/task_list_item_view.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:double_tap_to_exit/double_tap_to_exit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerStatefulWidget {
  final String title = "DashBoard";
  final bool reload;

  const HomePage({super.key, this.reload = false});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    _checkReload();
  }

  @override
  void didUpdateWidget(HomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.reload != oldWidget.reload && widget.reload) {
      _checkReload();
    }
  }

  void _checkReload() {
    // Load tasks after the frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeProvider.notifier).getTasks();
    });
  }

  Future<void> _onRefresh() async {
    await ref.read(homeProvider.notifier).getTasks();
  }

  @override
  Widget build(BuildContext context) {
    // Granular watches — only rebuild when these specific fields change
    final taskList = ref.watch(homeProvider.select((s) => s.taskList));
    final isLoading = ref.watch(homeProvider.select((s) => s.isLoading));

    // Listen for auth navigation (e.g., logout)
    ref.listen<AuthState>(authProvider, (previous, next) {
      final target = next.navigationTarget;
      if (target != null) {
        ref.read(authProvider.notifier).clearNavigationTarget();
        goRouter.go(target);
      }
    });

    return DoubleTapToExit(
      snackBar: const SnackBar(
        content: Text('Tap again to exit !'),
      ),
      child: InternetConnectivity(
        child: Scaffold(
          backgroundColor: ColorConstant.primaryBackground,
          appBar: PreferredSize(
              preferredSize: const Size.fromHeight(60.0),
              child: CustomAppBar(
                toPage: "Home",
                onTapList: [
                  () {
                    context.pushNamed(
                      'update_password',
                      queryParameters: {'title': "Change Password"},
                    );
                  },
                  () => ref.read(authProvider.notifier).logout()
                ],
              )),
          body: RefreshIndicator(
            onRefresh: () => _onRefresh(), // Always allowed to refresh
            child: taskList.isNotEmpty
                ? LayoutBuilder(builder: (context, constrain) {
                    return ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: false,
                        itemCount: taskList.length,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        itemBuilder: (context, index) {
                          TaskData taskData = taskList[index];
                          return InkWell(
                            onTap: () async {
                              String pageTitle = "Task #${taskData.taskId}";

                              // ALL tasks follow the same flow:
                              // Home → Up Activity → Checklist → Down Activity → Accomplish → Home
                              dynamic result = await context
                                  .pushNamed('task_details', queryParameters: {
                                'taskId': taskData.taskId.toString(),
                                'pageTitle': pageTitle
                              });

                              // Refresh if we get a result back (indicating update)
                              if (result != null) {
                                _onRefresh();
                              }
                            },
                            child: TaskListItemView(taskData: taskData),
                          );
                        });
                  })
                : Stack(
                    children: [
                      ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height * 0.8,
                            alignment: Alignment.center,
                            child: !isLoading
                                ? const Text(
                                    'There is no task available for now')
                                : CircularProgressIndicator(
                                    color: ColorConstant().baseColor,
                                  ),
                          )
                        ],
                      )
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
