import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/achievements_repository.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_event.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_state.dart';

class AchievementsBloc extends Bloc<AchievementsEvent, AchievementsState> {
  AchievementsBloc(this._repository) : super(const AchievementsState()) {
    on<AchievementsEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        upsertRequested: (e) => _upsert(
          emit,
          id: e.id,
          titleKey: e.titleKey,
          subtitleKey: e.subtitleKey,
          descriptionKey: e.descriptionKey,
          sortOrder: e.sortOrder,
          isActive: e.isActive,
        ),
        grantRequested: (e) =>
            _grant(emit, ventorId: e.ventorId, achievementId: e.achievementId),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final AchievementsRepository _repository;

  Future<void> _load(Emitter<AchievementsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository.list().run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (achievements) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            achievements: achievements,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _upsert(
    Emitter<AchievementsState> emit, {
    required String id,
    required String titleKey,
    required String subtitleKey,
    required String descriptionKey,
    required int sortOrder,
    required bool isActive,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .upsert(
          id: id,
          titleKey: titleKey,
          subtitleKey: subtitleKey,
          descriptionKey: descriptionKey,
          sortOrder: sortOrder,
          isActive: isActive,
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
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Achievement saved.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _grant(
    Emitter<AchievementsState> emit, {
    required String ventorId,
    required String achievementId,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .grant(ventorId: ventorId, achievementId: achievementId)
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
      (granted) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage:
                'Granted ${granted.achievementId} to ventor ${granted.ventorId}.',
          ),
        );
      },
    );
  }
}
