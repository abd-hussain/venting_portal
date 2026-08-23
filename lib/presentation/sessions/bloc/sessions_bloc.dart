import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/entities/booking_session.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/sessions_repository.dart';
import 'package:venting_portal/domain/repositories/users_repository.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_event.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_state.dart';

class SessionsBloc extends Bloc<SessionsEvent, SessionsState> {
  SessionsBloc(this._repository, this._usersRepository)
    : super(const SessionsState()) {
    on<SessionsEvent>((event, emit) async {
      await event.map(
        started: (_) async {
          await _loadSessions(emit);
          await _loadRequests(emit);
        },
        refreshRequested: (_) async {
          if (state.tabIndex == 0) {
            await _loadSessions(emit);
          } else {
            await _loadRequests(emit);
          }
        },
        tabChanged: (e) async {
          emit(state.copyWith(tabIndex: e.index));
          if (e.index == 0) {
            await _loadSessions(emit);
          } else {
            await _loadRequests(emit);
          }
        },
        statusFilterChanged: (e) async {
          emit(state.copyWith(statusFilter: e.status, page: 1));
          await _loadSessions(emit);
        },
        ventorIdChanged: (e) async =>
            emit(state.copyWith(ventorIdInput: e.ventorId)),
        listenerIdChanged: (e) async =>
            emit(state.copyWith(listenerIdInput: e.listenerId)),
        applyFiltersRequested: (_) async {
          emit(state.copyWith(page: 1));
          await _loadSessions(emit);
        },
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _loadSessions(emit);
        },
        openSessionRequested: (e) => _openSession(emit, sessionId: e.sessionId),
        clearSelectedSession: (_) async => emit(
          state.copyWith(
            selectedSession: null,
            sessionVentor: null,
            sessionListener: null,
            participantsStatus: ProcessStatus.idle,
            timeline: null,
            detailErrorMessage: null,
            detailStatus: ProcessStatus.idle,
          ),
        ),
        cancelRequested: (e) =>
            _cancel(emit, sessionId: e.sessionId, reason: e.reason),
        refundRequested: (e) =>
            _refund(emit, sessionId: e.sessionId, amount: e.amount),
        requestStatusFilterChanged: (e) async {
          emit(state.copyWith(requestStatusFilter: e.status, requestsPage: 1));
          await _loadRequests(emit);
        },
        requestsPageChanged: (e) async {
          emit(state.copyWith(requestsPage: e.page));
          await _loadRequests(emit);
        },
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final SessionsRepository _repository;
  final UsersRepository _usersRepository;

  Future<void> _loadSessions(Emitter<SessionsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listSessions(
          status: state.statusFilter,
          ventorId: state.ventorIdInput,
          listenerId: state.listenerIdInput,
          page: state.page,
          pageSize: state.pageSize,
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
            sessions: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadRequests(Emitter<SessionsState> emit) async {
    emit(
      state.copyWith(
        requestsStatus: ProcessStatus.loading,
        requestsErrorMessage: null,
      ),
    );

    final result = await _repository
        .listRequests(
          status: state.requestStatusFilter,
          page: state.requestsPage,
          pageSize: state.requestsPageSize,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            requestsStatus: ProcessStatus.error,
            requestsErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            requestsStatus: ProcessStatus.success,
            requests: page.items,
            requestsTotal: page.total,
            requestsPage: page.page,
            requestsPageSize: page.pageSize,
            requestsErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _openSession(
    Emitter<SessionsState> emit, {
    required String sessionId,
  }) async {
    BookingSession? selected;
    for (final session in state.sessions) {
      if (session.id == sessionId) {
        selected = session;
        break;
      }
    }
    selected ??= state.selectedSession;

    emit(
      state.copyWith(
        selectedSession: selected,
        sessionVentor: null,
        sessionListener: null,
        participantsStatus: ProcessStatus.loading,
        timeline: null,
        detailStatus: ProcessStatus.loading,
        detailErrorMessage: null,
      ),
    );

    final detailResult = await _repository.getSession(sessionId).run();
    final timelineResult = await _repository.getTimeline(sessionId).run();

    await detailResult.fold(
      (error) async {
        emit(
          state.copyWith(
            detailStatus: ProcessStatus.error,
            detailErrorMessage: error.message,
            participantsStatus: ProcessStatus.idle,
          ),
        );
      },
      (detail) async {
        emit(
          state.copyWith(
            selectedSession: detail,
            detailStatus: ProcessStatus.success,
            detailErrorMessage: null,
          ),
        );
        await _loadParticipants(emit, detail);
      },
    );

    timelineResult.fold(
      (_) {},
      (timeline) => emit(state.copyWith(timeline: timeline)),
    );
  }

  Future<void> _loadParticipants(
    Emitter<SessionsState> emit,
    BookingSession session,
  ) async {
    emit(
      state.copyWith(
        participantsStatus: ProcessStatus.loading,
        sessionVentor: null,
        sessionListener: null,
      ),
    );

    final ventorResult = await _usersRepository
        .getVentor(session.ventorId)
        .run();
    final listenerResult = await _usersRepository
        .getListener(session.listenerId)
        .run();

    ventorResult.fold(
      (_) {},
      (ventor) => emit(state.copyWith(sessionVentor: ventor)),
    );

    listenerResult.fold(
      (_) {},
      (listener) => emit(state.copyWith(sessionListener: listener)),
    );

    final ventorLoaded = ventorResult.isRight();
    final listenerLoaded = listenerResult.isRight();

    emit(
      state.copyWith(
        participantsStatus: ventorLoaded || listenerLoaded
            ? ProcessStatus.success
            : ProcessStatus.error,
      ),
    );
  }

  Future<void> _cancel(
    Emitter<SessionsState> emit, {
    required String sessionId,
    String? reason,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .cancelSession(sessionId: sessionId, reason: reason)
        .run();

    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (action) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Session cancelled (${action.status}).',
          ),
        );
        await _loadSessions(emit);
        if (state.selectedSession?.id == sessionId) {
          await _openSession(emit, sessionId: sessionId);
        }
      },
    );
  }

  Future<void> _refund(
    Emitter<SessionsState> emit, {
    required String sessionId,
    double? amount,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .refundSession(sessionId: sessionId, amount: amount)
        .run();

    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (action) async {
        final refunded = action.refundedAmount;
        final suffix = refunded == null
            ? ''
            : ' Refunded ${refunded.toStringAsFixed(2)}.';
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Refund applied.$suffix',
          ),
        );
        await _loadSessions(emit);
        if (state.selectedSession?.id == sessionId) {
          await _openSession(emit, sessionId: sessionId);
        }
      },
    );
  }
}
