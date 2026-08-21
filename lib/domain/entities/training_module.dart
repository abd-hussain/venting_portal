import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_module.freezed.dart';
part 'training_module.g.dart';

@freezed
abstract class TrainingModule with _$TrainingModule {
  const factory TrainingModule({
    required String id,
    @JsonKey(name: 'title_key') required String titleKey,
    @JsonKey(name: 'content_url') required String contentUrl,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _TrainingModule;

  factory TrainingModule.fromJson(Map<String, dynamic> json) =>
      _$TrainingModuleFromJson(json);
}
