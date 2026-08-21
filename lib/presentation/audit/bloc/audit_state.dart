import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/audit_log.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'audit_state.freezed.dart';

@freezed
abstract class AuditState with _$AuditState {
  const factory AuditState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default('') String adminUserIdInput,
    @Default('') String entityTypeInput,
    @Default('') String entityIdInput,
    DateTime? from,
    DateTime? to,
    @Default(<AuditLogEntry>[]) List<AuditLogEntry> entries,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    AuditLogEntry? selectedEntry,
    String? errorMessage,
  }) = _AuditState;
}
