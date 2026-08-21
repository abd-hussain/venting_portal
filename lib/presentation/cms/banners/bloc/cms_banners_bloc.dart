import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/cms_banners_repository.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_event.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_state.dart';

class CmsBannersBloc extends Bloc<CmsBannersEvent, CmsBannersState> {
  CmsBannersBloc(this._repository) : super(const CmsBannersState()) {
    on<CmsBannersEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        placementFilterChanged: (e) async =>
            emit(state.copyWith(placementFilter: e.placement)),
        showInactiveChanged: (e) async =>
            emit(state.copyWith(showInactive: e.showInactive)),
        searchChanged: (e) async => emit(state.copyWith(searchQuery: e.query)),
        createRequested: (e) => _create(
          emit,
          title: e.title,
          body: e.body,
          ctaLabel: e.ctaLabel,
          ctaUrl: e.ctaUrl,
          placement: e.placement,
          audience: e.audience,
          startsAt: e.startsAt,
          endsAt: e.endsAt,
          isActive: e.isActive,
        ),
        updateRequested: (e) => _update(
          emit,
          bannerId: e.bannerId,
          title: e.title,
          body: e.body,
          ctaLabel: e.ctaLabel,
          ctaUrl: e.ctaUrl,
          placement: e.placement,
          audience: e.audience,
          startsAt: e.startsAt,
          endsAt: e.endsAt,
          isActive: e.isActive,
        ),
        deactivateRequested: (e) => _deactivate(emit, bannerId: e.bannerId),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final CmsBannersRepository _repository;

  Future<void> _load(Emitter<CmsBannersState> emit) async {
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
      (banners) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            banners: banners,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _create(
    Emitter<CmsBannersState> emit, {
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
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
        .create(
          title: title,
          body: body,
          ctaLabel: ctaLabel,
          ctaUrl: ctaUrl,
          placement: placement,
          audience: audience,
          startsAt: startsAt,
          endsAt: endsAt,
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
            successMessage: 'Banner created.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _update(
    Emitter<CmsBannersState> emit, {
    required String bannerId,
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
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
        .update(
          bannerId: bannerId,
          title: title,
          body: body,
          ctaLabel: ctaLabel,
          ctaUrl: ctaUrl,
          placement: placement,
          audience: audience,
          startsAt: startsAt,
          endsAt: endsAt,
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
            successMessage: 'Banner updated.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _deactivate(
    Emitter<CmsBannersState> emit, {
    required String bannerId,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.deactivate(bannerId).run();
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
            successMessage: 'Banner deactivated.',
          ),
        );
        await _load(emit);
      },
    );
  }
}
