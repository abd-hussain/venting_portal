import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/training_repository.dart';
import 'package:venting_portal/presentation/training/bloc/training_event.dart';
import 'package:venting_portal/presentation/training/bloc/training_state.dart';

class TrainingBloc extends Bloc<TrainingEvent, TrainingState> {
  TrainingBloc(this._repository) : super(const TrainingState()) {
    on<TrainingEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadModules(emit),
        refreshRequested: (_) async {
          if (state.tabIndex == 0) {
            await _loadModules(emit);
          } else if (state.listenerIdInput.trim().isNotEmpty) {
            await _loadListenerTraining(emit);
          }
        },
        tabChanged: (e) async => emit(state.copyWith(tabIndex: e.index)),
        upsertModuleRequested: (e) => _upsertModule(
          emit,
          id: e.id,
          titleKey: e.titleKey,
          contentUrl: e.contentUrl,
          sortOrder: e.sortOrder,
          isActive: e.isActive,
        ),
        listenerIdChanged: (e) async =>
            emit(state.copyWith(listenerIdInput: e.listenerId)),
        loadListenerTrainingRequested: (_) => _loadListenerTraining(emit),
        forceCompleteRequested: (e) =>
            _forceComplete(emit, moduleId: e.moduleId),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final TrainingRepository _repository;

  Future<void> _loadModules(Emitter<TrainingState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository.listModules().run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (modules) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            modules: modules,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _upsertModule(
    Emitter<TrainingState> emit, {
    required String id,
    required String titleKey,
    required String contentUrl,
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
        .upsertModule(
          id: id,
          titleKey: titleKey,
          contentUrl: contentUrl,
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
            successMessage: 'Training module saved.',
          ),
        );
        await _loadModules(emit);
      },
    );
  }

  Future<void> _loadListenerTraining(Emitter<TrainingState> emit) async {
    final listenerId = state.listenerIdInput.trim();
    if (listenerId.isEmpty) {
      emit(
        state.copyWith(
          listenerStatus: ProcessStatus.error,
          listenerErrorMessage: 'Enter a listener ID.',
          listenerTraining: null,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        listenerStatus: ProcessStatus.loading,
        listenerErrorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository.getListenerTraining(listenerId).run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            listenerStatus: ProcessStatus.error,
            listenerErrorMessage: error.message,
            listenerTraining: null,
          ),
        );
      },
      (training) {
        emit(
          state.copyWith(
            listenerStatus: ProcessStatus.success,
            listenerTraining: training,
            listenerErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _forceComplete(
    Emitter<TrainingState> emit, {
    required String moduleId,
  }) async {
    final listenerId =
        state.listenerTraining?.listenerId ?? state.listenerIdInput.trim();
    if (listenerId.isEmpty) {
      return;
    }

    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .forceComplete(listenerId: listenerId, moduleId: moduleId)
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
      (training) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            listenerTraining: training,
            listenerStatus: ProcessStatus.success,
            successMessage: 'Module marked complete.',
          ),
        );
      },
    );
  }
}
