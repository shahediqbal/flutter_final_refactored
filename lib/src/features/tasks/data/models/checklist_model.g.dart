// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChecklistItemModelImpl _$$ChecklistItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChecklistItemModelImpl(
      id: json['id'] as String,
      taskId: json['taskId'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$$ChecklistItemModelImplToJson(
        _$ChecklistItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'title': instance.title,
      'isCompleted': instance.isCompleted,
      'createdAt': instance.createdAt.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
    };

_$ChecklistModelImpl _$$ChecklistModelImplFromJson(Map<String, dynamic> json) =>
    _$ChecklistModelImpl(
      id: json['id'] as String,
      taskId: json['taskId'] as String,
      title: json['title'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => ChecklistItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ChecklistModelImplToJson(
        _$ChecklistModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'title': instance.title,
      'items': instance.items,
      'createdAt': instance.createdAt.toIso8601String(),
    };
