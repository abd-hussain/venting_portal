import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/entities/audit_log.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/audit_repository.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_event.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_state.dart';

class AuditBloc extends Bloc<AuditEvent, AuditState> {
  AuditBloc(this._repository) : super(const AuditState()) {
    on<AuditEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        adminUserIdChanged: (e) async =>
            emit(state.copyWith(adminUserIdInput: e.adminUserId)),
        entityTypeChanged: (e) async =>
            emit(state.copyWith(entityTypeInput: e.entityType)),
        entityIdChanged: (e) async =>
            emit(state.copyWith(entityIdInput: e.entityId)),
        rangeChanged: (e) async => emit(state.copyWith(from: e.from, to: e.to)),
        applyFiltersRequested: (_) async {
          emit(state.copyWith(page: 1));
          await _load(emit);
        },
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _load(emit);
        },
        openEntryRequested: (e) async {
          AuditLogEntry? selected;
          for (final entry in state.entries) {
            if (entry.id == e.entryId) {
              selected = entry;
              break;
            }
          }
          emit(state.copyWith(selectedEntry: selected));
        },
        clearSelectedEntry: (_) async =>
            emit(state.copyWith(selectedEntry: null)),
      );
    });
  }

  final AuditRepository _repository;

  Future<void> _load(Emitter<AuditState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final result = await _repository
        .listLogs(
          adminUserId: state.adminUserIdInput,
          entityType: state.entityTypeInput,
          entityId: state.entityIdInput,
          from: state.from,
          to: state.to,
          page: state.page,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            entries: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }
}
