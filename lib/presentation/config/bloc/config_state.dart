import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/domain/entities/earnings_tier_config.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'config_state.freezed.dart';

@freezed
abstract class ConfigState with _$ConfigState {
  const factory ConfigState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<AppFeatureFlag>[]) List<AppFeatureFlag> flags,
    @Default(<AppConfigEntry>[]) List<AppConfigEntry> configEntries,
    @Default(<EarningsTierConfig>[]) List<EarningsTierConfig> earningsTiers,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _ConfigState;
}
