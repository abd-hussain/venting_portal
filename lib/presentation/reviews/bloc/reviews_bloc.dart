import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/listener_review.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';
import 'package:venting_portal/domain/repositories/reviews_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_event.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_state.dart';

class ReviewsBloc extends Bloc<ReviewsEvent, ReviewsState> {
  ReviewsBloc(this._repository) : super(const ReviewsState()) {
    on<ReviewsEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadQueue(emit),
        refreshRequested: (_) => _loadQueue(emit),
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _loadQueue(emit);
        },
        openListenerRequested: (e) =>
            _openListener(emit, listenerId: e.listenerId),
        clearSelectedListener: (_) async => emit(
          state.copyWith(
            selectedListener: null,
            identity: null,
            identityErrorMessage: null,
            detailErrorMessage: null,
            detailStatus: ProcessStatus.idle,
            identityStatus: ProcessStatus.idle,
          ),
        ),
        approveRequested: (e) => _approve(emit, listenerId: e.listenerId),
        rejectRequested: (e) => _reject(
          emit,
          listenerId: e.listenerId,
          reason: e.reason,
          needsMoreInfo: e.needsMoreInfo,
        ),
        identityDecideRequested: (e) => _decideIdentity(
          emit,
          verificationId: e.verificationId,
          decision: e.decision,
          note: e.note,
        ),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final ReviewsRepository _repository;

  Future<void> _loadQueue(Emitter<ReviewsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listQueue(page: state.page, pageSize: state.pageSize)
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
            queue: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _openListener(
    Emitter<ReviewsState> emit, {
    required String listenerId,
  }) async {
    ListenerReviewDetail? selected;
    for (final item in state.queue) {
      if (item.id == listenerId) {
        selected = ListenerReviewDetail(
          id: item.id,
          email: item.email,
          fullName: item.fullName,
          avatarUrl: item.avatarUrl,
          country: item.country,
          profileStatus: item.profileStatus,
          submittedAt: item.submittedAt,
        );
        break;
      }
    }
    selected ??= state.selectedListener;

    emit(
      state.copyWith(
        selectedListener: selected,
        identity: null,
        identityErrorMessage: null,
        detailStatus: ProcessStatus.loading,
        identityStatus: ProcessStatus.loading,
        detailErrorMessage: null,
      ),
    );

    final detailResult = await _repository.getListener(listenerId).run();
    detailResult.fold(
      (error) {
        emit(
          state.copyWith(
            detailStatus: ProcessStatus.error,
            detailErrorMessage: error.message,
          ),
        );
      },
      (detail) {
        emit(
          state.copyWith(
            selectedListener: detail,
            detailStatus: ProcessStatus.success,
            detailErrorMessage: null,
          ),
        );
      },
    );

    final identityResult = await _repository.getIdentity(listenerId).run();
    identityResult.fold(
      (error) {
        emit(
          state.copyWith(
            identityStatus: ProcessStatus.error,
            identity: null,
            identityErrorMessage: error.message,
          ),
        );
      },
      (identity) {
        emit(
          state.copyWith(
            identityStatus: ProcessStatus.success,
            identity: identity,
            identityErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _approve(
    Emitter<ReviewsState> emit, {
    required String listenerId,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository.approve(listenerId).run();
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
        diContainer<PortalGaService>().logReviewApprove(listenerId: listenerId);
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Listener approved.',
            selectedListener: null,
            identity: null,
          ),
        );
        await _loadQueue(emit);
      },
    );
  }

  Future<void> _reject(
    Emitter<ReviewsState> emit, {
    required String listenerId,
    required String reason,
    required bool needsMoreInfo,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .reject(
          listenerId: listenerId,
          reason: reason,
          needsMoreInfo: needsMoreInfo,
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
        diContainer<PortalGaService>().logReviewReject(listenerId: listenerId);
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: needsMoreInfo
                ? 'Marked as needing more info.'
                : 'Listener rejected.',
            selectedListener: null,
            identity: null,
          ),
        );
        await _loadQueue(emit);
      },
    );
  }

  Future<void> _decideIdentity(
    Emitter<ReviewsState> emit, {
    required String verificationId,
    required IdentityDecision decision,
    String? note,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .decideIdentity(
          verificationId: verificationId,
          decision: decision,
          note: note,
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
      (identity) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            identity: identity,
            identityStatus: ProcessStatus.success,
            successMessage: 'Identity marked as ${identity.status}.',
          ),
        );
        final listenerId = state.selectedListener?.id;
        if (listenerId != null) {
          await _openListener(emit, listenerId: listenerId);
        }
      },
    );
  }
}
