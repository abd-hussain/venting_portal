import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_event.freezed.dart';

@freezed
sealed class TrainingEvent with _$TrainingEvent {
  const factory TrainingEvent.started() = _Started;

  const factory TrainingEvent.refreshRequested() = _RefreshRequested;

  const factory TrainingEvent.tabChanged(int index) = _TabChanged;

  const factory TrainingEvent.upsertModuleRequested({
    required String id,
    required String titleKey,
    required String contentUrl,
    required int sortOrder,
    required bool isActive,
  }) = _UpsertModuleRequested;

  const factory TrainingEvent.listenerIdChanged(String listenerId) =
      _ListenerIdChanged;

  const factory TrainingEvent.loadListenerTrainingRequested() =
      _LoadListenerTrainingRequested;

  const factory TrainingEvent.forceCompleteRequested(String moduleId) =
      _ForceCompleteRequested;

  const factory TrainingEvent.clearMessages() = _ClearMessages;
}
