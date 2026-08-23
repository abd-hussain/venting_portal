import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/earnings_tier_config.dart';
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
        upsertEarningsTierRequested: (e) => _upsertEarningsTier(
          emit,
          id: e.id,
          ratePerMinute: e.ratePerMinute,
          label: e.label,
          isNew: e.isNew,
        ),
        deleteEarningsTierRequested: (e) => _deleteEarningsTier(emit, id: e.id),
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
    final tiersResult = await _repository.listEarningsTiers().run();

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

  Future<void> _upsertEarningsTier(
    Emitter<ConfigState> emit, {
    required String id,
    required double ratePerMinute,
    String? label,
    required bool isNew,
  }) async {
    final normalizedId = id.trim().toLowerCase();
    if (normalizedId.isEmpty) {
      emit(state.copyWith(actionErrorMessage: 'Tier ID is required.'));
      return;
    }

    if (isNew && state.earningsTiers.any((tier) => tier.id == normalizedId)) {
      emit(
        state.copyWith(
          actionErrorMessage: 'A tier with ID "$normalizedId" already exists.',
        ),
      );
      return;
    }

    final updated = [...state.earningsTiers];
    final index = updated.indexWhere((tier) => tier.id == normalizedId);
    final next = EarningsTierConfig(
      id: normalizedId,
      ratePerMinute: ratePerMinute,
      label: label,
      listenerCount: index >= 0 ? updated[index].listenerCount : 0,
    );

    if (index >= 0) {
      updated[index] = next;
    } else {
      updated.add(next);
    }

    await _saveEarningsTiers(
      emit,
      tiers: updated,
      successMessage: isNew
          ? 'Session price tier added.'
          : 'Session price tier updated.',
    );
  }

  Future<void> _deleteEarningsTier(
    Emitter<ConfigState> emit, {
    required String id,
  }) async {
    EarningsTierConfig? tier;
    for (final entry in state.earningsTiers) {
      if (entry.id == id) {
        tier = entry;
        break;
      }
    }

    if (tier == null) {
      return;
    }

    if (tier.listenerCount > 0) {
      emit(
        state.copyWith(
          actionErrorMessage:
              'Cannot delete "${tier.displayLabel}": '
              '${tier.listenerCount} listener${tier.listenerCount == 1 ? '' : 's'} '
              'are assigned to this tier. Reassign them first.',
        ),
      );
      return;
    }

    final updated = state.earningsTiers
        .where((entry) => entry.id != id)
        .toList();

    await _saveEarningsTiers(
      emit,
      tiers: updated,
      successMessage: 'Session price tier deleted.',
    );
  }

  Future<void> _saveEarningsTiers(
    Emitter<ConfigState> emit, {
    required List<EarningsTierConfig> tiers,
    required String successMessage,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.saveEarningsTiers(tiers).run();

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
            successMessage: successMessage,
          ),
        );
      },
    );
  }
}
