import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/src/core/theme/app_colors.dart';
import '../../domain/entities/task.dart';
import '../providers/task_providers.dart';

class TaskDetailPage extends ConsumerStatefulWidget {
  final String taskId;

  const TaskDetailPage({
    Key? key,
    required this.taskId,
  }) : super(key: key);

  @override
  ConsumerState<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends ConsumerState<TaskDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(taskNotifierProvider.notifier).getTaskById(widget.taskId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taskNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: state.when(
        idle: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        taskLoaded: (task) => _buildTaskDetail(task),
        tasksLoaded: (_) => const Center(child: CircularProgressIndicator()),
        taskCreated: (task) => _buildTaskDetail(task),
        taskUpdated: (task) => _buildTaskDetail(task),
        taskStarted: (task) => _buildTaskDetail(task),
        taskCompleted: (task) => _buildTaskDetail(task),
        taskCancelled: (task) => _buildTaskDetail(task),
        taskDeleted: () => _buildDeletedState(),
        error: (message) => _buildErrorState(message),
        validationError: (message) => _buildErrorState(message),
      ),
    );
  }

  Widget _buildTaskDetail(Task task) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        task.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    _buildStatusBadge(task.status),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  task.description,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildDetailSection(
                  title: 'Task Information',
                  children: [
                    _buildDetailRow('Type', task.type.name),
                    _buildDetailRow('Status', task.status.name),
                    _buildDetailRow('Priority',
                        task.isPriority ? 'High Priority' : 'Normal'),
                    _buildDetailRow(
                      'Created',
                      task.createdAt.toString().split('.')[0],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDetailSection(
                  title: 'Pickup Location',
                  children: [
                    _buildDetailRow('Location', task.pickupLocation),
                    _buildDetailRow(
                      'Coordinates',
                      '${task.pickupLatitude}, ${task.pickupLongitude}',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDetailSection(
                  title: 'Delivery Location',
                  children: [
                    _buildDetailRow('Location', task.deliveryLocation),
                    _buildDetailRow(
                      'Coordinates',
                      '${task.deliveryLatitude}, ${task.deliveryLongitude}',
                    ),
                  ],
                ),
                if (task.assignedTo != null) ...[
                  const SizedBox(height: 16),
                  _buildDetailSection(
                    title: 'Assignment',
                    children: [
                      _buildDetailRow('Assigned To', task.assignedTo ?? ''),
                    ],
                  ),
                ],
                if (task.paymentAmount != null) ...[
                  const SizedBox(height: 16),
                  _buildDetailSection(
                    title: 'Payment',
                    children: [
                      _buildDetailRow(
                        'Amount',
                        '\$${task.paymentAmount?.toStringAsFixed(2) ?? '0.00'}',
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 24),
                _buildActionButtons(task),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[200]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(TaskStatus status) {
    Color backgroundColor;
    Color textColor;

    switch (status) {
      case TaskStatus.pending:
        backgroundColor = Colors.amber[50]!;
        textColor = Colors.amber[700]!;
        break;
      case TaskStatus.inProgress:
        backgroundColor = Colors.blue[50]!;
        textColor = Colors.blue[700]!;
        break;
      case TaskStatus.completed:
        backgroundColor = Colors.green[50]!;
        textColor = Colors.green[700]!;
        break;
      case TaskStatus.cancelled:
        backgroundColor = Colors.red[50]!;
        textColor = Colors.red[700]!;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildActionButtons(Task task) {
    final buttons = <Widget>[];

    if (task.status == TaskStatus.pending) {
      buttons.add(
        ElevatedButton(
          onPressed: () {
            ref.read(taskNotifierProvider.notifier).startTask(task.id);
          },
          child: const Text('Start Task'),
        ),
      );
    } else if (task.status == TaskStatus.inProgress) {
      buttons.addAll([
        ElevatedButton(
          onPressed: () {
            ref.read(taskNotifierProvider.notifier).completeTask(task.id);
          },
          child: const Text('Complete Task'),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: () {
            ref.read(taskNotifierProvider.notifier).cancelTask(task.id);
          },
          child: const Text('Cancel Task'),
        ),
      ]);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: buttons,
    );
  }

  Widget _buildDeletedState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.delete_outline,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Task Deleted',
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Error',
            style: const TextStyle(
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
