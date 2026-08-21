// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listener_training.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListenerTrainingItem _$ListenerTrainingItemFromJson(
  Map<String, dynamic> json,
) => _ListenerTrainingItem(
  module: TrainingModule.fromJson(json['module'] as Map<String, dynamic>),
  status: json['status'] as String,
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
);

Map<String, dynamic> _$ListenerTrainingItemToJson(
  _ListenerTrainingItem instance,
) => <String, dynamic>{
  'module': instance.module,
  'status': instance.status,
  'completed_at': instance.completedAt?.toIso8601String(),
};

_ListenerTraining _$ListenerTrainingFromJson(Map<String, dynamic> json) =>
    _ListenerTraining(
      listenerId: json['listener_id'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => ListenerTrainingItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ListenerTrainingItem>[],
      completedCount: (json['completed_count'] as num?)?.toInt() ?? 0,
      totalCount: (json['total_count'] as num?)?.toInt() ?? 0,
      allCompleted: json['all_completed'] as bool? ?? false,
    );

Map<String, dynamic> _$ListenerTrainingToJson(_ListenerTraining instance) =>
    <String, dynamic>{
      'listener_id': instance.listenerId,
      'items': instance.items,
      'completed_count': instance.completedCount,
      'total_count': instance.totalCount,
      'all_completed': instance.allCompleted,
    };
