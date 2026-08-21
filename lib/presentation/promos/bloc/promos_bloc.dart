import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/promos_repository.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_event.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_state.dart';

class PromosBloc extends Bloc<PromosEvent, PromosState> {
  PromosBloc(this._repository) : super(const PromosState()) {
    on<PromosEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadCodes(emit),
        refreshRequested: (_) => _loadCodes(emit),
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _loadCodes(emit);
        },
        createRequested: (e) => _create(
          emit,
          code: e.code,
          percentOff: e.percentOff,
          fixedAmount: e.fixedAmount,
          maxRedemptions: e.maxRedemptions,
          validFrom: e.validFrom,
          validTo: e.validTo,
          isActive: e.isActive,
        ),
        updateRequested: (e) => _update(
          emit,
          promoId: e.promoId,
          code: e.code,
          percentOff: e.percentOff,
          fixedAmount: e.fixedAmount,
          maxRedemptions: e.maxRedemptions,
          validFrom: e.validFrom,
          validTo: e.validTo,
          isActive: e.isActive,
        ),
        redemptionsRequested: (e) => _loadRedemptions(emit, promoId: e.promoId),
        redemptionsPageChanged: (e) async {
          emit(state.copyWith(redemptionsPage: e.page));
          final selected = state.selectedPromo;
          if (selected != null) {
            await _loadRedemptions(
              emit,
              promoId: selected.id,
              resetPage: false,
            );
          }
        },
        clearSelectedPromo: (_) async => emit(
          state.copyWith(
            selectedPromo: null,
            redemptions: const [],
            redemptionsTotal: 0,
            redemptionsPage: 1,
            redemptionsErrorMessage: null,
            redemptionsStatus: ProcessStatus.idle,
          ),
        ),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final PromosRepository _repository;

  Future<void> _loadCodes(Emitter<PromosState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listCodes(page: state.page, pageSize: state.pageSize)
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
            codes: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _create(
    Emitter<PromosState> emit, {
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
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
        .createCode(
          code: code,
          percentOff: percentOff,
          fixedAmount: fixedAmount,
          maxRedemptions: maxRedemptions,
          validFrom: validFrom,
          validTo: validTo,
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
            successMessage: 'Promo code created.',
            page: 1,
          ),
        );
        await _loadCodes(emit);
      },
    );
  }

  Future<void> _update(
    Emitter<PromosState> emit, {
    required String promoId,
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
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
        .updateCode(
          promoId: promoId,
          code: code,
          percentOff: percentOff,
          clearPercentOff: percentOff == null,
          fixedAmount: fixedAmount,
          clearFixedAmount: fixedAmount == null,
          maxRedemptions: maxRedemptions,
          clearMaxRedemptions: maxRedemptions == null,
          validFrom: validFrom,
          clearValidFrom: validFrom == null,
          validTo: validTo,
          clearValidTo: validTo == null,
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
            successMessage: 'Promo code updated.',
          ),
        );
        await _loadCodes(emit);
      },
    );
  }

  Future<void> _loadRedemptions(
    Emitter<PromosState> emit, {
    required String promoId,
    bool resetPage = true,
  }) async {
    PromoCode? selected;
    for (final code in state.codes) {
      if (code.id == promoId) {
        selected = code;
        break;
      }
    }
    selected ??= state.selectedPromo;

    emit(
      state.copyWith(
        selectedPromo: selected,
        redemptionsStatus: ProcessStatus.loading,
        redemptionsErrorMessage: null,
        redemptionsPage: resetPage ? 1 : state.redemptionsPage,
        redemptions: resetPage ? const [] : state.redemptions,
      ),
    );

    final result = await _repository
        .listRedemptions(
          promoId: promoId,
          page: resetPage ? 1 : state.redemptionsPage,
          pageSize: state.redemptionsPageSize,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            redemptionsStatus: ProcessStatus.error,
            redemptionsErrorMessage: error.message,
          ),
        );
      },
      (page) {
        emit(
          state.copyWith(
            redemptionsStatus: ProcessStatus.success,
            redemptions: page.items,
            redemptionsTotal: page.total,
            redemptionsPage: page.page,
            redemptionsPageSize: page.pageSize,
            redemptionsErrorMessage: null,
          ),
        );
      },
    );
  }
}
