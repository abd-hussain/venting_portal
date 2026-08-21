import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/listener_training.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'training_state.freezed.dart';

@freezed
abstract class TrainingState with _$TrainingState {
  const factory TrainingState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(ProcessStatus.idle) ProcessStatus listenerStatus,
    @Default(<TrainingModule>[]) List<TrainingModule> modules,
    @Default('') String listenerIdInput,
    ListenerTraining? listenerTraining,
    String? errorMessage,
    String? actionErrorMessage,
    String? listenerErrorMessage,
    String? successMessage,
  }) = _TrainingState;
}
