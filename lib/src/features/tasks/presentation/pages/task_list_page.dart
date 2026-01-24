import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/src/core/theme/app_colors.dart';
import '../utils/text_styles.dart';
import '../../domain/entities/task.dart';
import '../providers/task_providers.dart';
import 'task_detail_page.dart';

class TaskListPage extends ConsumerStatefulWidget {
  const TaskListPage({Key? key}) : super(key: key);

  @override
  ConsumerState<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends ConsumerState<TaskListPage> {
  late TextEditingController _searchController;
  TaskStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    // Load tasks on init
    Future.microtask(() {
      ref.read(taskNotifierProvider.notifier).getTasks();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taskNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        elevation: 0,
      ),
      body: state.when(
        idle: () => _buildEmptyState(),
        loading: () => _buildLoadingState(),
        tasksLoaded: (tasks) => _buildTasksListWithFilters(tasks),
        taskCreated: (_) => _buildTasksListWithFilters([]),
        taskUpdated: (_) => _buildTasksListWithFilters([]),
        taskStarted: (_) => _buildTasksListWithFilters([]),
        taskCompleted: (_) => _buildTasksListWithFilters([]),
        taskCancelled: (_) => _buildTasksListWithFilters([]),
        taskDeleted: () => _buildTasksListWithFilters([]),
        taskLoaded: (_) => _buildTasksListWithFilters([]),
        error: (message) => _buildErrorState(message),
        validationError: (message) => _buildErrorState(message),
      ),
    );
  }

  Widget _buildTasksListWithFilters(List<Task> allTasks) {
    // Filter tasks based on search and status
    final filteredTasks = allTasks.where((task) {
      final matchesSearch = task.title
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()) ||
          task.description
              .toLowerCase()
              .contains(_searchController.text.toLowerCase());
      final matchesStatus =
          _selectedStatus == null || task.status == _selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();

    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search tasks...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) => setState(() {}),
          ),
        ),
        // Status filter chips
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedStatus == null,
                  onSelected: (selected) {
                    setState(() => _selectedStatus = null);
                  },
                ),
                const SizedBox(width: 8),
                for (final status in TaskStatus.values)
                  FilterChip(
                    label: Text(status.name.replaceAll('_', ' ')),
                    selected: _selectedStatus == status,
                    onSelected: (selected) {
                      setState(
                          () => _selectedStatus = selected ? status : null);
                    },
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Task list or empty
        Expanded(
          child: filteredTasks.isEmpty
              ? _buildEmptyFilterState()
              : _buildTasksList(filteredTasks),
        ),
      ],
    );
  }

  Widget _buildEmptyFilterState() {
    return Center(
      child: Text(
        'No tasks match your filters',
        style: AppTextStyles.body.copyWith(color: Colors.grey[600]),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.task_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No tasks yet',
            style: AppTextStyles.heading3.copyWith(
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first task to get started',
            style: AppTextStyles.body.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              ref.read(taskNotifierProvider.notifier).getTasks();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Load Tasks'),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildTasksList(List<Task> tasks) {
    if (tasks.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(taskNotifierProvider.notifier).getTasks();
      },
      child: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return _buildTaskCard(task);
        },
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return GestureDetector(
      onTap: () {
        Get.to(() => TaskDetailPage(taskId: task.id));
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Padding(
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
                      style: AppTextStyles.heading3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _buildStatusBadge(task.status),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                task.description,
                style: AppTextStyles.body.copyWith(color: Colors.grey[600]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTaskTypeChip(task.type),
                  if (task.isPriority)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: Text(
                        'Priority',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.red[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: AppTextStyles.caption.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTaskTypeChip(TaskType type) {
    final label =
        type.name.replaceFirst(type.name[0], type.name[0].toUpperCase());
    return Chip(
      label: Text(label),
      backgroundColor: AppColors.primary.withOpacity(0.1),
      labelStyle: AppTextStyles.caption.copyWith(
        color: AppColors.primary,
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
            style: AppTextStyles.heading3.copyWith(
              color: Colors.red[700],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ref.read(taskNotifierProvider.notifier).getTasks();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
