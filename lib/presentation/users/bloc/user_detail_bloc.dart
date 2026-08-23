import 'package:fpdart/fpdart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/users_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_event.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_state.dart';

class UserDetailBloc extends Bloc<UserDetailEvent, UserDetailState> {
  UserDetailBloc(this._repository) : super(const UserDetailState()) {
    on<UserDetailEvent>((event, emit) async {
      await event.map(
        started: (e) async {
          emit(state.copyWith(userId: e.userId));
          await _load(emit);
        },
        refreshRequested: (_) => _load(emit),
        suspendRequested: (e) => _runAction(
          emit,
          successMessage: 'User suspended.',
          analyticsAction: 'suspend',
          action: () => _repository.suspendUser(
            userId: state.userId,
            reason: e.reason,
            suspendedUntil: e.suspendedUntil,
          ),
        ),
        unsuspendRequested: (e) => _runAction(
          emit,
          successMessage: 'User unsuspended.',
          analyticsAction: 'unsuspend',
          action: () =>
              _repository.unsuspendUser(userId: state.userId, reason: e.reason),
        ),
        banRequested: (e) => _runAction(
          emit,
          successMessage: 'User banned.',
          analyticsAction: 'ban',
          action: () =>
              _repository.banUser(userId: state.userId, reason: e.reason),
        ),
        forceLogoutRequested: (e) => _runAction(
          emit,
          successMessage: 'Refresh tokens revoked.',
          analyticsAction: 'force_logout',
          action: () =>
              _repository.forceLogout(userId: state.userId, reason: e.reason),
        ),
        updateRequested: (e) async {
          emit(
            state.copyWith(
              actionStatus: ProcessStatus.loading,
              actionErrorMessage: null,
              successMessage: null,
            ),
          );
          final result = await _repository
              .updateUser(
                userId: state.userId,
                email: e.email,
                isActive: e.isActive,
                registrationComplete: e.registrationComplete,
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
                  successMessage: 'User updated.',
                ),
              );
              await _load(emit);
            },
          );
        },
        addNoteRequested: (e) async {
          emit(
            state.copyWith(
              notesStatus: ProcessStatus.loading,
              notesErrorMessage: null,
              successMessage: null,
            ),
          );
          final result = await _repository
              .createNote(
                entityType: 'user',
                entityId: state.userId,
                body: e.body,
              )
              .run();
          await result.fold(
            (error) async {
              emit(
                state.copyWith(
                  notesStatus: ProcessStatus.error,
                  notesErrorMessage: error.message,
                  actionErrorMessage: error.message,
                ),
              );
            },
            (_) async {
              emit(
                state.copyWith(
                  notesStatus: ProcessStatus.success,
                  successMessage: 'Note added.',
                ),
              );
              await _loadNotes(emit);
            },
          );
        },
        updateNoteRequested: (e) async {
          emit(
            state.copyWith(
              notesStatus: ProcessStatus.loading,
              notesErrorMessage: null,
              successMessage: null,
            ),
          );
          final result = await _repository
              .updateNote(noteId: e.noteId, body: e.body)
              .run();
          await result.fold(
            (error) async {
              emit(
                state.copyWith(
                  notesStatus: ProcessStatus.error,
                  notesErrorMessage: error.message,
                  actionErrorMessage: error.message,
                ),
              );
            },
            (_) async {
              emit(
                state.copyWith(
                  notesStatus: ProcessStatus.success,
                  successMessage: 'Note updated.',
                ),
              );
              await _loadNotes(emit);
            },
          );
        },
        updateListenerMetricsRequested: (e) async {
          emit(
            state.copyWith(
              actionStatus: ProcessStatus.loading,
              actionErrorMessage: null,
              successMessage: null,
            ),
          );
          final result = await _repository
              .updateListener(
                listenerId: state.userId,
                ratePerMinute: e.ratePerMinute,
                rating: e.rating,
                ratingCount: e.ratingCount,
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
            (detail) async {
              emit(
                state.copyWith(
                  actionStatus: ProcessStatus.success,
                  listenerDetail: detail,
                  successMessage: 'Listener rate and rating updated.',
                ),
              );
            },
          );
        },
        updateSessionRatingRequested: (e) async {
          emit(
            state.copyWith(
              actionStatus: ProcessStatus.loading,
              actionErrorMessage: null,
              successMessage: null,
            ),
          );
          final result = await _repository
              .updateSessionRating(
                ratingId: e.ratingId,
                stars: e.stars,
                review: e.review,
                clearReview: e.clearReview,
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
            (updated) async {
              emit(
                state.copyWith(
                  actionStatus: ProcessStatus.success,
                  listenerRatings: state.listenerRatings
                      .map((row) => row.id == updated.id ? updated : row)
                      .toList(),
                  successMessage: 'Review updated.',
                ),
              );
              final listenerResult = await _repository
                  .getListener(state.userId)
                  .run();
              listenerResult.fold(
                (_) {},
                (detail) => emit(state.copyWith(listenerDetail: detail)),
              );
            },
          );
        },
        clearMessages: (_) async => emit(
          state.copyWith(
            successMessage: null,
            actionErrorMessage: null,
            notesErrorMessage: null,
          ),
        ),
      );
    });
  }

  final UsersRepository _repository;

  Future<void> _load(Emitter<UserDetailState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final result = await _repository.getUser(state.userId).run();
    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (dossier) async {
        emit(
          state.copyWith(
            status: ProcessStatus.success,
            dossier: dossier,
            errorMessage: null,
            ventorDetail: null,
            listenerDetail: null,
            listenerRatings: const [],
          ),
        );
        if (dossier.userRole == PortalUserRole.ventor) {
          final ventorResult = await _repository.getVentor(state.userId).run();
          ventorResult.fold(
            (_) {},
            (detail) => emit(state.copyWith(ventorDetail: detail)),
          );
        } else if (dossier.userRole == PortalUserRole.listener) {
          final listenerResult = await _repository
              .getListener(state.userId)
              .run();
          await listenerResult.fold((_) async {}, (detail) async {
            emit(state.copyWith(listenerDetail: detail));
            await _loadListenerRatings(emit);
          });
        }
        await _loadNotes(emit);
      },
    );
  }

  Future<void> _loadListenerRatings(Emitter<UserDetailState> emit) async {
    emit(
      state.copyWith(
        listenerRatingsStatus: ProcessStatus.loading,
        listenerRatings: const [],
      ),
    );
    final result = await _repository
        .listListenerRatings(listenerId: state.userId)
        .run();
    result.fold(
      (_) {
        emit(
          state.copyWith(
            listenerRatingsStatus: ProcessStatus.error,
            listenerRatings: const [],
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            listenerRatingsStatus: ProcessStatus.success,
            listenerRatings: page.items,
          ),
        );
      },
    );
  }

  Future<void> _loadNotes(Emitter<UserDetailState> emit) async {
    emit(state.copyWith(notesStatus: ProcessStatus.loading));
    final result = await _repository
        .listNotes(entityType: 'user', entityId: state.userId)
        .run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            notesStatus: ProcessStatus.error,
            notesErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            notesStatus: ProcessStatus.success,
            notes: page.items,
            notesErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _runAction(
    Emitter<UserDetailState> emit, {
    required String successMessage,
    String? analyticsAction,
    required TaskEither<PortalApiException, UserActionResult> Function() action,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await action().run();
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
        if (analyticsAction != null) {
          diContainer<PortalGaService>().logUserModerate(
            action: analyticsAction,
          );
        }
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: successMessage,
          ),
        );
        await _load(emit);
      },
    );
  }
}
