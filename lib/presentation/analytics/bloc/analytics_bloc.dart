import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/analytics_repository.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_event.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  AnalyticsBloc(this._repository) : super(const AnalyticsState()) {
    on<AnalyticsEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
      );
    });
  }

  final AnalyticsRepository _repository;

  Future<void> _load(Emitter<AnalyticsState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final summaryResult = await _repository.getSummary().run();
    final funnelsResult = await _repository.getFunnels().run();
    final inviteResult = await _repository.getInviteStats().run();
    final gaResult = await _repository.getGaEmbedConfig().run();

    final failures = <String>[
      ...summaryResult.fold((e) => [e.message], (_) => const <String>[]),
      ...funnelsResult.fold((e) => [e.message], (_) => const <String>[]),
      ...inviteResult.fold((e) => [e.message], (_) => const <String>[]),
      ...gaResult.fold((e) => [e.message], (_) => const <String>[]),
    ];

    final hasAny =
        summaryResult.isRight() ||
        funnelsResult.isRight() ||
        inviteResult.isRight() ||
        gaResult.isRight();

    if (!hasAny) {
      emit(
        state.copyWith(
          status: ProcessStatus.error,
          errorMessage: failures.isEmpty
              ? 'Failed to load analytics.'
              : failures.first,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ProcessStatus.success,
        summary: summaryResult.fold((_) => state.summary, (value) => value),
        funnels: funnelsResult.fold((_) => state.funnels, (value) => value),
        inviteStats: inviteResult.fold(
          (_) => state.inviteStats,
          (value) => value,
        ),
        gaConfig: gaResult.fold((_) => state.gaConfig, (value) => value),
        errorMessage: failures.isEmpty ? null : failures.join(' · '),
      ),
    );
  }
}
