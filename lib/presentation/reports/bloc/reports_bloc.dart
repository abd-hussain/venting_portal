import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';
import 'package:venting_portal/domain/repositories/reports_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_event.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_state.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  ReportsBloc(this._repository) : super(const ReportsState()) {
    on<ReportsEvent>((event, emit) async {
      await event.map(
        started: (_) => _bootstrap(emit),
        refreshRequested: (_) => _bootstrap(emit),
        tabChanged: (e) async {
          emit(state.copyWith(tabIndex: e.index));
          if (e.index == 1 && state.ratings.isEmpty) {
            await _loadRatings(emit);
          } else if (e.index == 2 && state.feedback.isEmpty) {
            await _loadFeedback(emit);
          }
        },
        statusFilterChanged: (e) async {
          emit(state.copyWith(statusFilter: e.status));
          await _loadReports(emit, page: 1, replace: true);
        },
        reportSelected: (e) => _selectReport(emit, e.reportId),
        loadMoreReports: (_) =>
            _loadReports(emit, page: state.reportsPage + 1, replace: false),
        updateReportRequested: (e) => _updateReport(
          emit,
          reportId: e.reportId,
          assignedAdminId: e.assignedAdminId,
          clearAssignee: e.clearAssignee,
          status: e.status,
          resolutionNote: e.resolutionNote,
        ),
        moderateRequested: (e) => _moderate(
          emit,
          userId: e.userId,
          action: e.action,
          reason: e.reason,
          endsAt: e.endsAt,
          relatedReportId: e.relatedReportId,
        ),
        loadModerationHistory: (e) => _loadModeration(emit, e.userId),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final ReportsRepository _repository;

  Future<void> _bootstrap(Emitter<ReportsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    await _loadReports(emit, page: 1, replace: true, keepLoading: true);

    if (state.tabIndex == 1) {
      await _loadRatings(emit, keepLoading: true);
    } else if (state.tabIndex == 2) {
      await _loadFeedback(emit, keepLoading: true);
    }

    if (state.errorMessage == null) {
      emit(state.copyWith(status: ProcessStatus.success));
    }
  }

  Future<void> _loadReports(
    Emitter<ReportsState> emit, {
    required int page,
    required bool replace,
    bool keepLoading = false,
  }) async {
    if (!keepLoading) {
      emit(
        state.copyWith(
          status: replace ? ProcessStatus.loading : state.status,
          errorMessage: null,
        ),
      );
    }

    final result = await _repository
        .listReports(status: state.statusFilter, page: page)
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
      (pageResult) {
        final items = replace
            ? pageResult.items
            : [...state.reports, ...pageResult.items];
        final selectedId = state.selectedReportId;
        final selected = selectedId == null
            ? null
            : items.where((item) => item.id == selectedId).firstOrNull;

        emit(
          state.copyWith(
            status: ProcessStatus.success,
            reports: items,
            reportsPage: pageResult.page,
            reportsTotal: pageResult.total,
            reportsHasMore: pageResult.hasMore,
            selectedReport: selected ?? state.selectedReport,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _selectReport(
    Emitter<ReportsState> emit,
    String? reportId,
  ) async {
    if (reportId == null) {
      emit(state.copyWith(selectedReportId: null, selectedReport: null));
      return;
    }

    emit(
      state.copyWith(
        selectedReportId: reportId,
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository.getReport(reportId).run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (report) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            selectedReport: report,
            reports: state.reports
                .map((item) => item.id == report.id ? report : item)
                .toList(),
          ),
        );
      },
    );
  }

  Future<void> _updateReport(
    Emitter<ReportsState> emit, {
    required String reportId,
    String? assignedAdminId,
    required bool clearAssignee,
    ReportStatus? status,
    String? resolutionNote,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .updateReport(
          reportId: reportId,
          assignedAdminId: assignedAdminId,
          clearAssignee: clearAssignee,
          status: status,
          resolutionNote: resolutionNote,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (report) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            selectedReport: report,
            selectedReportId: report.id,
            reports: state.reports
                .map((item) => item.id == report.id ? report : item)
                .toList(),
            successMessage: 'Report updated.',
          ),
        );
      },
    );
  }

  Future<void> _moderate(
    Emitter<ReportsState> emit, {
    required String userId,
    required ModerationActionType action,
    required String reason,
    DateTime? endsAt,
    String? relatedReportId,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .createModeration(
          userId: userId,
          action: action,
          reason: reason,
          endsAt: endsAt,
          relatedReportId: relatedReportId,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (actionItem) {
        diContainer<PortalGaService>().logUserModerate(action: action.apiValue);
        final history = state.moderationUserId == userId
            ? [actionItem, ...state.moderationHistory]
            : state.moderationHistory;
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            moderationHistory: history,
            moderationUserId: userId,
            successMessage: 'Moderation action recorded (${action.label}).',
          ),
        );
      },
    );
  }

  Future<void> _loadModeration(
    Emitter<ReportsState> emit,
    String userId,
  ) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        moderationUserId: userId,
      ),
    );

    final result = await _repository.listModeration(userId: userId).run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (pageResult) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            moderationHistory: pageResult.items,
          ),
        );
      },
    );
  }

  Future<void> _loadRatings(
    Emitter<ReportsState> emit, {
    bool keepLoading = false,
  }) async {
    if (!keepLoading) {
      emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));
    }

    final result = await _repository.listLowRatings().run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (pageResult) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            ratings: pageResult.items,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadFeedback(
    Emitter<ReportsState> emit, {
    bool keepLoading = false,
  }) async {
    if (!keepLoading) {
      emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));
    }

    final result = await _repository.listFeedback().run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (pageResult) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            feedback: pageResult.items,
            errorMessage: null,
          ),
        );
      },
    );
  }
}
