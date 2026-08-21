import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_feature_flag.freezed.dart';
part 'app_feature_flag.g.dart';

Object? _valueFromJson(Object? json) => json;
Object? _valueToJson(Object? value) => value;

@freezed
abstract class AppFeatureFlag with _$AppFeatureFlag {
  const factory AppFeatureFlag({
    required String key,
    String? description,
    @Default(false) bool enabled,
    @JsonKey(name: 'rollout_percent') @Default(100) int rolloutPercent,
    @Default('all') String audience,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _AppFeatureFlag;

  factory AppFeatureFlag.fromJson(Map<String, dynamic> json) =>
      _$AppFeatureFlagFromJson(json);
}

@freezed
abstract class AppConfigEntry with _$AppConfigEntry {
  const factory AppConfigEntry({
    required String key,
    @JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) Object? value,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _AppConfigEntry;

  factory AppConfigEntry.fromJson(Map<String, dynamic> json) =>
      _$AppConfigEntryFromJson(json);
}
