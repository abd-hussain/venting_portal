import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/users_repository.dart';
import 'package:venting_portal/presentation/users/bloc/users_event.dart';
import 'package:venting_portal/presentation/users/bloc/users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  UsersBloc(this._repository) : super(const UsersState()) {
    on<UsersEvent>((event, emit) async {
      await event.map(
        started: (_) async {
          await _loadUsers(emit);
          await _loadVentors(emit);
          await _loadListeners(emit);
        },
        refreshRequested: (_) async {
          switch (state.tabIndex) {
            case 1:
              await _loadVentors(emit);
            case 2:
              await _loadListeners(emit);
            default:
              await _loadUsers(emit);
          }
        },
        tabChanged: (e) async {
          emit(state.copyWith(tabIndex: e.index));
          switch (e.index) {
            case 1:
              await _loadVentors(emit);
            case 2:
              await _loadListeners(emit);
            default:
              await _loadUsers(emit);
          }
        },
        queryChanged: (e) async => emit(state.copyWith(query: e.query)),
        roleFilterChanged: (e) async {
          emit(state.copyWith(roleFilter: e.role, usersPage: 1));
          await _loadUsers(emit);
        },
        activeFilterChanged: (e) async {
          emit(state.copyWith(activeFilter: e.isActive, usersPage: 1));
          await _loadUsers(emit);
        },
        applyUserFiltersRequested: (_) async {
          emit(state.copyWith(usersPage: 1));
          await _loadUsers(emit);
        },
        usersPageChanged: (e) async {
          emit(state.copyWith(usersPage: e.page));
          await _loadUsers(emit);
        },
        ventorQueryChanged: (e) async =>
            emit(state.copyWith(ventorQuery: e.query)),
        applyVentorFiltersRequested: (_) async {
          emit(state.copyWith(ventorsPage: 1));
          await _loadVentors(emit);
        },
        ventorsPageChanged: (e) async {
          emit(state.copyWith(ventorsPage: e.page));
          await _loadVentors(emit);
        },
        listenerStatusFilterChanged: (e) async {
          emit(
            state.copyWith(listenerStatusFilter: e.status, listenersPage: 1),
          );
          await _loadListeners(emit);
        },
        listenerQueryChanged: (e) async =>
            emit(state.copyWith(listenerQuery: e.query)),
        applyListenerFiltersRequested: (_) async {
          emit(state.copyWith(listenersPage: 1));
          await _loadListeners(emit);
        },
        listenersPageChanged: (e) async {
          emit(state.copyWith(listenersPage: e.page));
          await _loadListeners(emit);
        },
      );
    });
  }

  final UsersRepository _repository;

  Future<void> _loadUsers(Emitter<UsersState> emit) async {
    emit(
      state.copyWith(
        usersStatus: ProcessStatus.loading,
        usersErrorMessage: null,
      ),
    );

    final result = await _repository
        .listUsers(
          role: state.roleFilter,
          isActive: state.activeFilter,
          email: state.query,
          page: state.usersPage,
          pageSize: state.usersPageSize,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            usersStatus: ProcessStatus.error,
            usersErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            usersStatus: ProcessStatus.success,
            users: page.items,
            usersTotal: page.total,
            usersPage: page.page,
            usersPageSize: page.pageSize,
            usersErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadVentors(Emitter<UsersState> emit) async {
    emit(
      state.copyWith(
        ventorsStatus: ProcessStatus.loading,
        ventorsErrorMessage: null,
      ),
    );

    final result = await _repository
        .listVentors(
          email: state.ventorQuery,
          page: state.ventorsPage,
          pageSize: state.ventorsPageSize,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            ventorsStatus: ProcessStatus.error,
            ventorsErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            ventorsStatus: ProcessStatus.success,
            ventors: page.items,
            ventorsTotal: page.total,
            ventorsPage: page.page,
            ventorsPageSize: page.pageSize,
            ventorsErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadListeners(Emitter<UsersState> emit) async {
    emit(
      state.copyWith(
        listenersStatus: ProcessStatus.loading,
        listenersErrorMessage: null,
      ),
    );

    final result = await _repository
        .listListeners(
          profileStatus: state.listenerStatusFilter,
          email: state.listenerQuery,
          page: state.listenersPage,
          pageSize: state.listenersPageSize,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            listenersStatus: ProcessStatus.error,
            listenersErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            listenersStatus: ProcessStatus.success,
            listeners: page.items,
            listenersTotal: page.total,
            listenersPage: page.page,
            listenersPageSize: page.pageSize,
            listenersErrorMessage: null,
          ),
        );
      },
    );
  }
}
