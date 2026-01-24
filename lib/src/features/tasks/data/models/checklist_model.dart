import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/checklist.dart';

part 'checklist_model.freezed.dart';
part 'checklist_model.g.dart';

@freezed
class ChecklistItemModel with _$ChecklistItemModel {
  const factory ChecklistItemModel({
    required String id,
    required String taskId,
    required String title,
    required bool isCompleted,
    required DateTime createdAt,
    required DateTime? completedAt,
  }) = _ChecklistItemModel;

  factory ChecklistItemModel.fromJson(Map<String, dynamic> json) =>
      _$ChecklistItemModelFromJson(json);

  factory ChecklistItemModel.fromEntity(ChecklistItem item) {
    return ChecklistItemModel(
      id: item.id,
      taskId: item.taskId,
      title: item.title,
      isCompleted: item.isCompleted,
      createdAt: item.createdAt,
      completedAt: item.completedAt,
    );
  }

  // TODO: toEntity() - convert model to entity
  // ChecklistItem toEntity() => ChecklistItem(...);
}

@freezed
class ChecklistModel with _$ChecklistModel {
  const factory ChecklistModel({
    required String id,
    required String taskId,
    required String title,
    required List<ChecklistItemModel> items,
    required DateTime createdAt,
  }) = _ChecklistModel;

  factory ChecklistModel.fromJson(Map<String, dynamic> json) =>
      _$ChecklistModelFromJson(json);

  factory ChecklistModel.fromEntity(Checklist checklist) {
    return ChecklistModel(
      id: checklist.id,
      taskId: checklist.taskId,
      title: checklist.title,
      items: checklist.items
          .map((item) => ChecklistItemModel.fromEntity(item))
          .toList(),
      createdAt: checklist.createdAt,
    );
  }

  // TODO: toEntity() - convert model to entity
  // Checklist toEntity() => Checklist(...);
}
