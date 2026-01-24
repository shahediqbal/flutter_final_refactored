import 'package:freezed_annotation/freezed_annotation.dart';

part 'checklist.freezed.dart';

/// Checklist item entity
@freezed
class ChecklistItem with _$ChecklistItem {
  const factory ChecklistItem({
    required String id,
    required String taskId,
    required String title,
    required bool isCompleted,
    required DateTime createdAt,
    required DateTime? completedAt,
  }) = _ChecklistItem;
}

/// Checklist entity representing a task's checklist
@freezed
class Checklist with _$Checklist {
  const factory Checklist({
    required String id,
    required String taskId,
    required String title,
    required List<ChecklistItem> items,
    required DateTime createdAt,
  }) = _Checklist;
}
