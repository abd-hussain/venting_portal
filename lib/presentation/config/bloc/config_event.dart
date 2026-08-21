import 'package:freezed_annotation/freezed_annotation.dart';

part 'config_event.freezed.dart';

@freezed
sealed class ConfigEvent with _$ConfigEvent {
  const factory ConfigEvent.started() = _Started;

  const factory ConfigEvent.refreshRequested() = _RefreshRequested;

  const factory ConfigEvent.tabChanged(int index) = _TabChanged;

  const factory ConfigEvent.upsertFlagRequested({
    required String key,
    String? description,
    required bool enabled,
    required int rolloutPercent,
    required String audience,
  }) = _UpsertFlagRequested;

  const factory ConfigEvent.upsertConfigRequested({
    required String key,
    required Object? value,
  }) = _UpsertConfigRequested;

  const factory ConfigEvent.updateEarningsTiersRequested(
    Map<String, dynamic> tiers,
  ) = _UpdateEarningsTiersRequested;

  const factory ConfigEvent.clearMessages() = _ClearMessages;
}
