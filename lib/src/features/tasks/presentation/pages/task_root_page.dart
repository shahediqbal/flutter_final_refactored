import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'task_list_page.dart';

/// Root page for Phase 3 Tasks feature
/// Handles routing between task pages using GetX navigation
class TaskRootPage extends ConsumerWidget {
  const TaskRootPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Navigator(
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const TaskListPage(),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const TaskListPage(),
            );
        }
      },
    );
  }
}
