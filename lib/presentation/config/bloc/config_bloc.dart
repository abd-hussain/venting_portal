import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/config_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/config/bloc/config_event.dart';
import 'package:venting_portal/presentation/config/bloc/config_state.dart';

class ConfigBloc extends Bloc<ConfigEvent, ConfigState> {
  ConfigBloc(this._repository) : super(const ConfigState()) {
    on<ConfigEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadAll(emit),
        refreshRequested: (_) => _loadAll(emit),
        tabChanged: (e) async => emit(state.copyWith(tabIndex: e.index)),
        upsertFlagRequested: (e) => _upsertFlag(
          emit,
          key: e.key,
          description: e.description,
          enabled: e.enabled,
          rolloutPercent: e.rolloutPercent,
          audience: e.audience,
        ),
        upsertConfigRequested: (e) =>
            _upsertConfig(emit, key: e.key, value: e.value),
        updateEarningsTiersRequested: (e) => _updateTiers(emit, tiers: e.tiers),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final ConfigRepository _repository;

  Future<void> _loadAll(Emitter<ConfigState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final flagsResult = await _repository.listFeatureFlags().run();
    final configResult = await _repository.listConfig().run();
    final tiersResult = await _repository.getEarningsTiers().run();

    final errors = <String>[
      ...flagsResult.fold((e) => [e.message], (_) => const <String>[]),
      ...configResult.fold((e) => [e.message], (_) => const <String>[]),
      ...tiersResult.fold((e) => [e.message], (_) => const <String>[]),
    ];

    final hasData =
        flagsResult.isRight() ||
        configResult.isRight() ||
        tiersResult.isRight();

    if (!hasData) {
      emit(
        state.copyWith(
          status: ProcessStatus.error,
          errorMessage: errors.isEmpty
              ? 'Failed to load config.'
              : errors.first,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ProcessStatus.success,
        flags: flagsResult.fold((_) => state.flags, (value) => value),
        configEntries: configResult.fold(
          (_) => state.configEntries,
          (value) => value,
        ),
        earningsTiers: tiersResult.fold(
          (_) => state.earningsTiers,
          (value) => value,
        ),
        errorMessage: errors.isEmpty ? null : errors.join(' · '),
      ),
    );
  }

  Future<void> _upsertFlag(
    Emitter<ConfigState> emit, {
    required String key,
    String? description,
    required bool enabled,
    required int rolloutPercent,
    required String audience,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .upsertFeatureFlag(
          key: key,
          description: description,
          enabled: enabled,
          rolloutPercent: rolloutPercent,
          audience: audience,
        )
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
      (_) async {
        diContainer<PortalGaService>().logConfigUpdate(key: key);
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Feature flag saved.',
          ),
        );
        await _loadAll(emit);
      },
    );
  }

  Future<void> _upsertConfig(
    Emitter<ConfigState> emit, {
    required String key,
    required Object? value,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.upsertConfig(key: key, value: value).run();

    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (_) async {
        diContainer<PortalGaService>().logConfigUpdate(key: key);
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Config key saved.',
          ),
        );
        await _loadAll(emit);
      },
    );
  }

  Future<void> _updateTiers(
    Emitter<ConfigState> emit, {
    required Map<String, dynamic> tiers,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.updateEarningsTiers(tiers).run();

    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (value) async {
        diContainer<PortalGaService>().logConfigUpdate(key: 'earnings_tiers');
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            earningsTiers: value,
            successMessage: 'Earnings tiers updated.',
          ),
        );
      },
    );
  }
}
