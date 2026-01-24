import 'package:TradeZentrum/src/core/errors/failures.dart';
import 'package:TradeZentrum/src/core/errors/result.dart';
import '../entities/checklist.dart';
import '../repositories/task_repository.dart';

/// Get checklists use case
class GetChecklistsUseCase {
  final TaskRepository repository;

  GetChecklistsUseCase(this.repository);

  Future<Result<List<Checklist>>> call(String taskId) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    return repository.getTaskChecklists(taskId);
  }
}

/// Add checklist use case
class AddChecklistUseCase {
  final TaskRepository repository;

  AddChecklistUseCase(this.repository);

  Future<Result<Checklist>> call({
    required String taskId,
    required String title,
  }) async {
    if (taskId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Task ID cannot be empty'));
    }
    if (title.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Title cannot be empty'));
    }

    return repository.addChecklist(taskId: taskId, title: title);
  }
}

/// Update checklist item use case
class UpdateChecklistItemUseCase {
  final TaskRepository repository;

  UpdateChecklistItemUseCase(this.repository);

  Future<Result<ChecklistItem>> call({
    required String checklistId,
    required String itemId,
    required bool isCompleted,
  }) async {
    if (checklistId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Checklist ID cannot be empty'));
    }
    if (itemId.isEmpty) {
      return Result.failure(
          Failure.validation(message: 'Item ID cannot be empty'));
    }

    return repository.updateChecklistItem(
      checklistId: checklistId,
      itemId: itemId,
      isCompleted: isCompleted,
    );
  }
}
