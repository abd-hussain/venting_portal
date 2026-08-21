import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/notification_enums.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/notifications_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_event.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc(this._repository) : super(const NotificationsState()) {
    on<NotificationsEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _load(emit);
        },
        broadcastRequested: (e) => _broadcast(
          emit,
          title: e.title,
          body: e.body,
          audience: e.audience,
          userIds: e.userIds,
        ),
        sendToUserRequested: (e) =>
            _sendToUser(emit, userId: e.userId, title: e.title, body: e.body),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final NotificationsRepository _repository;

  Future<void> _load(Emitter<NotificationsState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final result = await _repository
        .listNotifications(page: state.page, pageSize: state.pageSize)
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
            notifications: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _broadcast(
    Emitter<NotificationsState> emit, {
    required String title,
    required String body,
    required BroadcastAudience audience,
    List<String>? userIds,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .broadcast(
          title: title,
          body: body,
          audience: audience,
          userIds: userIds,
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
      (broadcast) async {
        diContainer<PortalGaService>().logBroadcastSent(
          audienceSize: broadcast.createdCount,
        );
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage:
                'Broadcast sent to ${broadcast.createdCount} users.',
          ),
        );
        await _load(emit);
      },
    );
  }

  Future<void> _sendToUser(
    Emitter<NotificationsState> emit, {
    required String userId,
    required String title,
    required String body,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .sendToUser(userId: userId, title: title, body: body)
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
            successMessage: 'Notification sent to user.',
          ),
        );
        await _load(emit);
      },
    );
  }
}
