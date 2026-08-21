import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/payout.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/payouts_repository.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_event.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_state.dart';

class PayoutsBloc extends Bloc<PayoutsEvent, PayoutsState> {
  PayoutsBloc(this._repository) : super(const PayoutsState()) {
    on<PayoutsEvent>((event, emit) async {
      await event.map(
        started: (_) async {
          await _loadPayouts(emit);
          await _loadTiers(emit);
        },
        refreshRequested: (_) async {
          if (state.tabIndex == 0) {
            await _loadPayouts(emit);
          } else if (state.listenerIdInput.trim().isNotEmpty) {
            await _loadWallet(emit);
          }
          await _loadTiers(emit);
        },
        tabChanged: (e) async => emit(state.copyWith(tabIndex: e.index)),
        statusFilterChanged: (e) async {
          emit(state.copyWith(statusFilter: e.status, page: 1));
          await _loadPayouts(emit);
        },
        pageChanged: (e) async {
          emit(state.copyWith(page: e.page));
          await _loadPayouts(emit);
        },
        openPayoutRequested: (e) => _openPayout(emit, payoutId: e.payoutId),
        clearSelectedPayout: (_) async => emit(
          state.copyWith(
            selectedPayout: null,
            detailErrorMessage: null,
            detailStatus: ProcessStatus.idle,
          ),
        ),
        approveRequested: (e) =>
            _approve(emit, payoutId: e.payoutId, reference: e.reference),
        rejectRequested: (e) =>
            _reject(emit, payoutId: e.payoutId, reason: e.reason),
        listenerIdChanged: (e) async =>
            emit(state.copyWith(listenerIdInput: e.listenerId)),
        loadWalletRequested: (_) => _loadWallet(emit),
        walletPageChanged: (e) => _loadWallet(emit, page: e.page),
        adjustWalletRequested: (e) =>
            _adjustWallet(emit, amount: e.amount, note: e.note),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final PayoutsRepository _repository;

  Future<void> _loadPayouts(Emitter<PayoutsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listPayouts(
          status: state.statusFilter,
          page: state.page,
          pageSize: state.pageSize,
        )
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
            payouts: page.items,
            total: page.total,
            page: page.page,
            pageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadTiers(Emitter<PayoutsState> emit) async {
    final result = await _repository.getEarningsTiers().run();
    result.fold((_) {}, (tiers) => emit(state.copyWith(earningsTiers: tiers)));
  }

  Future<void> _openPayout(
    Emitter<PayoutsState> emit, {
    required String payoutId,
  }) async {
    Payout? selected;
    for (final payout in state.payouts) {
      if (payout.id == payoutId) {
        selected = payout;
        break;
      }
    }
    selected ??= state.selectedPayout;

    emit(
      state.copyWith(
        detailStatus: ProcessStatus.loading,
        detailErrorMessage: null,
        selectedPayout: selected,
      ),
    );

    final result = await _repository.getPayout(payoutId).run();
    result.fold(
      (error) {
        emit(
          state.copyWith(
            detailStatus: ProcessStatus.error,
            detailErrorMessage: error.message,
          ),
        );
      },
      (payout) {
        emit(
          state.copyWith(
            detailStatus: ProcessStatus.success,
            selectedPayout: payout,
            detailErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _approve(
    Emitter<PayoutsState> emit, {
    required String payoutId,
    String? reference,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .approvePayout(payoutId: payoutId, reference: reference)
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
      (payout) async {
        diContainer<PortalGaService>().logPayoutDecide(
          status: 'approved',
          amount: double.tryParse(payout.amount) ?? 0,
        );
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            selectedPayout: payout,
            successMessage: 'Payout approved.',
          ),
        );
        await _loadPayouts(emit);
      },
    );
  }

  Future<void> _reject(
    Emitter<PayoutsState> emit, {
    required String payoutId,
    required String reason,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .rejectPayout(payoutId: payoutId, reason: reason)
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
      (payout) async {
        diContainer<PortalGaService>().logPayoutDecide(
          status: 'rejected',
          amount: double.tryParse(payout.amount) ?? 0,
        );
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            selectedPayout: payout,
            successMessage: 'Payout rejected.',
          ),
        );
        await _loadPayouts(emit);
      },
    );
  }

  Future<void> _loadWallet(Emitter<PayoutsState> emit, {int? page}) async {
    final listenerId = state.listenerIdInput.trim();
    if (listenerId.isEmpty) {
      emit(
        state.copyWith(
          walletStatus: ProcessStatus.error,
          walletErrorMessage: 'Enter a listener ID.',
          wallet: null,
        ),
      );
      return;
    }

    final ledgerPage = page ?? state.wallet?.ledger.page ?? 1;

    emit(
      state.copyWith(
        walletStatus: ProcessStatus.loading,
        walletErrorMessage: null,
      ),
    );

    final result = await _repository
        .getWallet(listenerId: listenerId, page: ledgerPage)
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            walletStatus: ProcessStatus.error,
            walletErrorMessage: error.message,
            wallet: null,
          ),
        );
      },
      (wallet) {
        emit(
          state.copyWith(
            walletStatus: ProcessStatus.success,
            wallet: wallet,
            walletErrorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _adjustWallet(
    Emitter<PayoutsState> emit, {
    required String amount,
    required String note,
  }) async {
    final listenerId = state.wallet?.listenerId ?? state.listenerIdInput.trim();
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

    final idempotencyKey =
        'portal-adj-${listenerId.substring(0, listenerId.length.clamp(0, 8))}-'
        '${DateTime.now().millisecondsSinceEpoch}';

    final result = await _repository
        .adjustWallet(
          listenerId: listenerId,
          amount: amount,
          note: note,
          idempotencyKey: idempotencyKey,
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
      (wallet) async {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            wallet: wallet,
            walletStatus: ProcessStatus.success,
            successMessage: 'Wallet adjusted.',
          ),
        );
      },
    );
  }
}
