import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/src/core/network/dio_client.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/task_usecases.dart';
import '../../domain/usecases/checklist_usecases.dart';
import '../../data/datasources/task_remote_datasource.dart';
import '../../data/datasources/task_cache_service.dart';
import '../../data/repositories/task_repository_impl.dart';
import 'task_state.dart';

// Datasource Provider
final taskRemoteDataSourceProvider = Provider<TaskRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return TaskRemoteDataSourceImpl(dioClient);
});

// Repository Provider
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final dataSource = ref.watch(taskRemoteDataSourceProvider);
  return TaskRepositoryImpl(dataSource);
});

// Use Case Providers
final getTasksUseCaseProvider = Provider<GetTasksUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetTasksUseCase(repository);
});

final getTaskByIdUseCaseProvider = Provider<GetTaskByIdUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetTaskByIdUseCase(repository);
});

final createTaskUseCaseProvider = Provider<CreateTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return CreateTaskUseCase(repository);
});

final updateTaskUseCaseProvider = Provider<UpdateTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return UpdateTaskUseCase(repository);
});

final startTaskUseCaseProvider = Provider<StartTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return StartTaskUseCase(repository);
});

final completeTaskUseCaseProvider = Provider<CompleteTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return CompleteTaskUseCase(repository);
});

final cancelTaskUseCaseProvider = Provider<CancelTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return CancelTaskUseCase(repository);
});

final deleteTaskUseCaseProvider = Provider<DeleteTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return DeleteTaskUseCase(repository);
});

// Checklist Use Case Providers
final getChecklistsUseCaseProvider = Provider<GetChecklistsUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetChecklistsUseCase(repository);
});

final addChecklistUseCaseProvider = Provider<AddChecklistUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return AddChecklistUseCase(repository);
});

final updateChecklistItemUseCaseProvider =
    Provider<UpdateChecklistItemUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return UpdateChecklistItemUseCase(repository);
});

// State Notifier
class TaskNotifier extends StateNotifier<TaskState> {
  final GetTasksUseCase getTasksUseCase;
  final GetTaskByIdUseCase getTaskByIdUseCase;
  final CreateTaskUseCase createTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final StartTaskUseCase startTaskUseCase;
  final CompleteTaskUseCase completeTaskUseCase;
  final CancelTaskUseCase cancelTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final GetChecklistsUseCase getChecklistsUseCase;
  final AddChecklistUseCase addChecklistUseCase;
  final UpdateChecklistItemUseCase updateChecklistItemUseCase;

  TaskNotifier(
    this.getTasksUseCase,
    this.getTaskByIdUseCase,
    this.createTaskUseCase,
    this.updateTaskUseCase,
    this.startTaskUseCase,
    this.completeTaskUseCase,
    this.cancelTaskUseCase,
    this.deleteTaskUseCase,
    this.getChecklistsUseCase,
    this.addChecklistUseCase,
    this.updateChecklistItemUseCase,
  ) : super(const TaskState.idle());

  Future<void> getTasks({int page = 1, int limit = 20}) async {
    state = const TaskState.loading();

    // Try to load from cache first
    final cachedTasks = await TaskCacheService.getCachedTasks();
    if (cachedTasks.isNotEmpty) {
      state = TaskState.tasksLoaded(cachedTasks);
    }

    // Fetch from API
    final result = await getTasksUseCase(page: page, limit: limit);

    result.fold(
      (failure) {
        // If API fails but cache exists, keep cache
        if (cachedTasks.isNotEmpty) {
          state = TaskState.tasksLoaded(cachedTasks);
        } else {
          state = TaskState.error(failure.toString());
        }
      },
      (tasks) {
        // Cache the fresh tasks
        TaskCacheService.cacheTasks(tasks);
        state = TaskState.tasksLoaded(tasks);
      },
    );
  }

  Future<void> getTaskById(String taskId) async {
    state = const TaskState.loading();
    final result = await getTaskByIdUseCase(taskId);

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskLoaded(task);
      },
    );
  }

  Future<void> createTask({
    required String title,
    required String description,
    required TaskType type,
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required bool isPriority,
    String? notes,
  }) async {
    state = const TaskState.loading();
    final result = await createTaskUseCase(
      title: title,
      description: description,
      type: type,
      pickupLocation: pickupLocation,
      deliveryLocation: deliveryLocation,
      pickupLatitude: pickupLatitude,
      pickupLongitude: pickupLongitude,
      deliveryLatitude: deliveryLatitude,
      deliveryLongitude: deliveryLongitude,
      isPriority: isPriority,
      notes: notes,
    );

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskCreated(task);
      },
    );
  }

  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required TaskType type,
    required String pickupLocation,
    required String deliveryLocation,
    required double pickupLatitude,
    required double pickupLongitude,
    required double deliveryLatitude,
    required double deliveryLongitude,
    required bool isPriority,
    String? notes,
  }) async {
    state = const TaskState.loading();
    final result = await updateTaskUseCase(
      taskId: taskId,
      title: title,
      description: description,
      notes: notes,
    );

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskUpdated(task);
      },
    );
  }

  Future<void> startTask(String taskId) async {
    state = const TaskState.loading();
    final result = await startTaskUseCase(taskId);

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskStarted(task);
      },
    );
  }

  Future<void> completeTask(String taskId) async {
    state = const TaskState.loading();
    final result = await completeTaskUseCase(taskId);

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskCompleted(task);
      },
    );
  }

  Future<void> cancelTask(String taskId) async {
    state = const TaskState.loading();
    final result = await cancelTaskUseCase(taskId);

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (task) {
        state = TaskState.taskCancelled(task);
      },
    );
  }

  Future<void> deleteTask(String taskId) async {
    state = const TaskState.loading();
    final result = await deleteTaskUseCase(taskId);

    result.fold(
      (failure) {
        state = TaskState.error(failure.toString());
      },
      (_) {
        state = const TaskState.taskDeleted();
      },
    );
  }
}

// Main State Notifier Provider
final taskNotifierProvider =
    StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  return TaskNotifier(
    ref.watch(getTasksUseCaseProvider),
    ref.watch(getTaskByIdUseCaseProvider),
    ref.watch(createTaskUseCaseProvider),
    ref.watch(updateTaskUseCaseProvider),
    ref.watch(startTaskUseCaseProvider),
    ref.watch(completeTaskUseCaseProvider),
    ref.watch(cancelTaskUseCaseProvider),
    ref.watch(deleteTaskUseCaseProvider),
    ref.watch(getChecklistsUseCaseProvider),
    ref.watch(addChecklistUseCaseProvider),
    ref.watch(updateChecklistItemUseCaseProvider),
  );
});
