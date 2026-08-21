import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/cms_pages_repository.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_event.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_state.dart';

class CmsPagesBloc extends Bloc<CmsPagesEvent, CmsPagesState> {
  CmsPagesBloc(this._repository) : super(const CmsPagesState()) {
    on<CmsPagesEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        statusFilterChanged: (e) async =>
            emit(state.copyWith(statusFilter: e.status)),
        searchChanged: (e) async => emit(state.copyWith(searchQuery: e.query)),
        createRequested: (e) => _create(
          emit,
          slug: e.slug,
          title: e.title,
          locale: e.locale,
          bodyMarkdown: e.bodyMarkdown,
        ),
        updateRequested: (e) => _update(
          emit,
          pageId: e.pageId,
          slug: e.slug,
          title: e.title,
          locale: e.locale,
          bodyMarkdown: e.bodyMarkdown,
          status: e.status,
        ),
        publishRequested: (e) => _publish(emit, pageId: e.pageId),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final CmsPagesRepository _repository;

  Future<void> _load(Emitter<CmsPagesState> emit) async {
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
      (pages) {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            pages: pages,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _create(
    Emitter<CmsPagesState> emit, {
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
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
          slug: slug,
          title: title,
          locale: locale,
          bodyMarkdown: bodyMarkdown,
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
            successMessage: 'CMS page created.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _update(
    Emitter<CmsPagesState> emit, {
    required String pageId,
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
    required CmsPageStatus status,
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
          pageId: pageId,
          slug: slug,
          title: title,
          locale: locale,
          bodyMarkdown: bodyMarkdown,
          status: status,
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
            successMessage: 'CMS page updated.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _publish(
    Emitter<CmsPagesState> emit, {
    required String pageId,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.publish(pageId).run();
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
            successMessage: 'CMS page published.',
          ),
        );
        await _load(emit);
      },
    );
  }
}
