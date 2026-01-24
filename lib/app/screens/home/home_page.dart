import 'package:TradeZentrum/app/screens/update_password_page.dart'; // Added missing import

import 'package:TradeZentrum/app/model/get_tasks_model.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/screens/home/widgets/task_list_item_view.dart';
import 'package:TradeZentrum/app/screens/upActivityTask/up_activity_task_page.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:double_tap_to_exit/double_tap_to_exit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/auth_controller.dart';
import 'package:TradeZentrum/app/controller/home_controller.dart';
import 'package:TradeZentrum/src/features/tasks/presentation/pages/task_list_page.dart';

import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:go_router/go_router.dart';

class HomePage extends GetView<HomeController> {
  final String title = "DashBoard";

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeController());
    final authController = Get.put(AuthController());

    Future<void> onRefresh() async {
      homeController.getTasks(endPoint: ApiUrl().getTasks);
    }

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
                  () => Get.off(
                        routeName: "homePage",
                        () => const UpdatePasswordPage(
                          title: "Change Password",
                        ),
                      ),
                  () => authController.logout()
                ],
              )),
          /* drawer: Obx(
            () => Drawer(
                backgroundColor: Colors.white,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: MediaQuery.of(context).padding.top,
                        color: ColorConstant().baseColor.withOpacity(0.3),
                      ),
                      Container(
                        height: 100,
                        width: MediaQuery.of(context).size.width,
                        color: ColorConstant().baseColor.withOpacity(0.3),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.white,
                                ),
                                child: const Icon(
                                  Icons.person,
                                  size: 60,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${authController.userProfile.value.userFullName}",
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${authController.userProfile.value.userEmail}",
                                  style: const TextStyle(fontWeight: FontWeight.normal),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 44.0),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.password),
                          title: const Text("Change Password"),
                          onTap: () {
                             if(rootNavigatorKey.currentContext != null) {
                               rootNavigatorKey.currentContext!.pushNamed(
                                 'update_password', 
                                 queryParameters: {'title': title}
                               );
                             } else {
                                Get.to(() => UpdatePasswordPage(title: title));
                             }
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 44.0),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.logout),
                          title: const Text("Logout"),
                          onTap: () {
                            authController.logout();
                          },
                        ),
                      ),
                      // ListTile(
                      //   leading: const Icon(Icons.home),
                      //   title:
                      //       Text("${authController.userProfile.value.roleName}"),
                      //   onTap: () {
                      //     log("ListTile Pressed");
                      //   },
                      // ),
                      //  ListTile(leading: Icon(Icons.home),title:  Text("${authController.userProfile.value.userEmail}"),),
                      //   ListTile(leading: Icon(Icons.home),title:  Text("${authController.userProfile.value.userEmail}"),),
                      // Text("${authController.userProfile.value.userEmail}"),
                      // Text("${authController.userProfile.value.userFullName}"),
                      // Text("${authController.userProfile.value.roleName}")
                    ])),
          ),*/
          body: Obx(() => homeController.taskDataList.isNotEmpty
              ? RefreshIndicator(
                  onRefresh: () => onRefresh(),
                  child: LayoutBuilder(builder: (context, constrain) {
                    return ListView.builder(
                        shrinkWrap: false,
                        itemCount: homeController.taskDataList.length,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        itemBuilder: (context, index) {
                          TaskData taskData =
                              homeController.taskDataList[index];
                          return InkWell(
                            onTap: () async {
                              print("deleting home controller");
                              await Get.delete<HomeController>();

                              String pageTitle = "Task #${taskData.taskId}";
                              if (rootNavigatorKey.currentContext != null) {
                                // Use GoRouter
                                rootNavigatorKey.currentContext!.pushNamed(
                                    'task_details',
                                    queryParameters: {
                                      'taskId': taskData.taskId.toString(),
                                      'pageTitle': pageTitle
                                    });
                              } else {
                                // Fallback
                                var result = await Get.to(
                                    () => InternetConnectivity(
                                            child: UpActivityTaskPage(
                                          pageTitle: pageTitle,
                                        )),
                                    preventDuplicates: false,
                                    arguments: taskData.taskId.toString());

                                if (result != null) {
                                  onRefresh();
                                }
                              }
                            },
                            child: TaskListItemView(taskData: taskData),
                          );
                        });
                  }),
                )
              : !homeController.isFetchTaskData.value
                  ? const SizedBox.shrink()
                  : RefreshIndicator(
                      onRefresh: () => onRefresh(),
                      child: ListView(
                        shrinkWrap: false,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(44.0),
                            child: Center(
                              child: SizedBox(
                                height: 200,
                                width: MediaQuery.of(context).size.width,
                                child: const Card(
                                  child:
                                      Center(child: Text("NO TASKS FOR NOW!")),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
        ),
      ),
    );
  }
}
