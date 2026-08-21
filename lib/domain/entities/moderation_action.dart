import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';

part 'moderation_action.freezed.dart';
part 'moderation_action.g.dart';

@freezed
abstract class ModerationAction with _$ModerationAction {
  const ModerationAction._();

  const factory ModerationAction({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'admin_user_id') required String adminUserId,
    required String action,
    required String reason,
    @JsonKey(name: 'starts_at') required DateTime startsAt,
    @JsonKey(name: 'ends_at') DateTime? endsAt,
    @JsonKey(name: 'related_report_id') String? relatedReportId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ModerationAction;

  ModerationActionType get actionType => ModerationActionType.fromApi(action);

  factory ModerationAction.fromJson(Map<String, dynamic> json) =>
      _$ModerationActionFromJson(json);
}
