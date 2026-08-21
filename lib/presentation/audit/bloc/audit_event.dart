import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_event.freezed.dart';

@freezed
sealed class AuditEvent with _$AuditEvent {
  const factory AuditEvent.started() = _Started;

  const factory AuditEvent.refreshRequested() = _RefreshRequested;

  const factory AuditEvent.adminUserIdChanged(String adminUserId) =
      _AdminUserIdChanged;

  const factory AuditEvent.entityTypeChanged(String entityType) =
      _EntityTypeChanged;

  const factory AuditEvent.entityIdChanged(String entityId) = _EntityIdChanged;

  const factory AuditEvent.rangeChanged({DateTime? from, DateTime? to}) =
      _RangeChanged;

  const factory AuditEvent.applyFiltersRequested() = _ApplyFiltersRequested;

  const factory AuditEvent.pageChanged(int page) = _PageChanged;

  const factory AuditEvent.openEntryRequested(String entryId) =
      _OpenEntryRequested;

  const factory AuditEvent.clearSelectedEntry() = _ClearSelectedEntry;
}
