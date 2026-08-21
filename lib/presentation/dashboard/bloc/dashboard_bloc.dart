import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/dashboard_repository.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._repository)
    : super(
        DashboardState(
          from: DateTime.now().toUtc().subtract(const Duration(days: 29)),
          to: DateTime.now().toUtc(),
        ),
      ) {
    on<DashboardEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        granularityChanged: (e) async {
          emit(state.copyWith(granularity: e.granularity));
          await _load(emit);
        },
        rangeChanged: (e) async {
          emit(state.copyWith(from: e.from, to: e.to));
          await _load(emit);
        },
      );
    });
  }

  final DashboardRepository _repository;

  Future<void> _load(Emitter<DashboardState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final overviewResult = await _repository.getOverview().run();
    final usersResult = await _repository
        .getUsersStats(
          from: state.from,
          to: state.to,
          granularity: state.granularity,
        )
        .run();
    final sessionsResult = await _repository
        .getSessionsStats(
          from: state.from,
          to: state.to,
          granularity: state.granularity,
        )
        .run();
    final revenueResult = await _repository
        .getRevenueStats(
          from: state.from,
          to: state.to,
          granularity: state.granularity,
        )
        .run();
    final listenersResult = await _repository.getListenerStats().run();
    final wellnessResult = await _repository
        .getWellnessStats(from: state.from, to: state.to)
        .run();

    // Prefer overview; fall back to analytics summary (A95) if overview fails.
    var overview = overviewResult.fold((_) => null, (value) => value);
    if (overview == null) {
      final summaryResult = await _repository.getAnalyticsSummary().run();
      overview = summaryResult.fold((_) => null, (value) => value);
    }

    final failures = <String>[
      if (overview == null)
        overviewResult.fold((e) => e.message, (_) => 'Overview unavailable'),
      ...usersResult.fold((e) => [e.message], (_) => const <String>[]),
      ...sessionsResult.fold((e) => [e.message], (_) => const <String>[]),
      ...revenueResult.fold((e) => [e.message], (_) => const <String>[]),
      ...listenersResult.fold((e) => [e.message], (_) => const <String>[]),
      ...wellnessResult.fold((e) => [e.message], (_) => const <String>[]),
    ];

    final hasAnyData =
        overview != null ||
        usersResult.isRight() ||
        sessionsResult.isRight() ||
        revenueResult.isRight() ||
        listenersResult.isRight() ||
        wellnessResult.isRight();

    if (!hasAnyData) {
      emit(
        state.copyWith(
          status: ProcessStatus.error,
          errorMessage: failures.isEmpty
              ? 'Failed to load dashboard.'
              : failures.first,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ProcessStatus.success,
        overview: overview,
        users: usersResult.fold((_) => state.users, (value) => value),
        sessions: sessionsResult.fold((_) => state.sessions, (value) => value),
        revenue: revenueResult.fold((_) => state.revenue, (value) => value),
        listeners: listenersResult.fold(
          (_) => state.listeners,
          (value) => value,
        ),
        wellness: wellnessResult.fold((_) => state.wellness, (value) => value),
        errorMessage: failures.isEmpty ? null : failures.join(' · '),
      ),
    );
  }
}
