import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/domain/enums/training_status.dart';

part 'listener_training.freezed.dart';
part 'listener_training.g.dart';

@freezed
abstract class ListenerTrainingItem with _$ListenerTrainingItem {
  const ListenerTrainingItem._();

  const factory ListenerTrainingItem({
    required TrainingModule module,
    required String status,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
  }) = _ListenerTrainingItem;

  TrainingStatus get trainingStatus => TrainingStatus.fromApi(status);

  factory ListenerTrainingItem.fromJson(Map<String, dynamic> json) =>
      _$ListenerTrainingItemFromJson(json);
}

@freezed
abstract class ListenerTraining with _$ListenerTraining {
  const factory ListenerTraining({
    @JsonKey(name: 'listener_id') required String listenerId,
    @Default(<ListenerTrainingItem>[]) List<ListenerTrainingItem> items,
    @JsonKey(name: 'completed_count') @Default(0) int completedCount,
    @JsonKey(name: 'total_count') @Default(0) int totalCount,
    @JsonKey(name: 'all_completed') @Default(false) bool allCompleted,
  }) = _ListenerTraining;

  factory ListenerTraining.fromJson(Map<String, dynamic> json) =>
      _$ListenerTrainingFromJson(json);
}
