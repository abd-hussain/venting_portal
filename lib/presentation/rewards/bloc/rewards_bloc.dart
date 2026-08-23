import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
import 'package:venting_portal/domain/repositories/rewards_repository.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_event.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_state.dart';

class RewardsBloc extends Bloc<RewardsEvent, RewardsState> {
  RewardsBloc(this._repository) : super(const RewardsState()) {
    on<RewardsEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadCurrentTab(emit),
        refreshRequested: (_) => _loadCurrentTab(emit),
        tabChanged: (e) async {
          emit(state.copyWith(tabIndex: e.index));
          await _loadCurrentTab(emit);
        },
        offersPageChanged: (e) async {
          emit(state.copyWith(offersPage: e.page));
          await _loadOffers(emit);
        },
        tradesPageChanged: (e) async {
          emit(state.copyWith(tradesPage: e.page));
          await _loadTrades(emit);
        },
        createOfferRequested: (e) => _createOffer(
          emit,
          code: e.code,
          kind: e.kind,
          pointsCost: e.pointsCost,
          percentOff: e.percentOff,
          freeMinutes: e.freeMinutes,
          minTier: e.minTier,
          maxTier: e.maxTier,
          isWelcomeGift: e.isWelcomeGift,
          isActive: e.isActive,
          expiresAt: e.expiresAt,
        ),
        updateOfferRequested: (e) => _updateOffer(
          emit,
          offerId: e.offerId,
          code: e.code,
          kind: e.kind,
          pointsCost: e.pointsCost,
          percentOff: e.percentOff,
          freeMinutes: e.freeMinutes,
          minTier: e.minTier,
          maxTier: e.maxTier,
          isWelcomeGift: e.isWelcomeGift,
          isActive: e.isActive,
          expiresAt: e.expiresAt,
          clearExpiresAt: e.clearExpiresAt,
        ),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final RewardsRepository _repository;

  Future<void> _loadCurrentTab(Emitter<RewardsState> emit) async {
    if (state.tabIndex == 0) {
      await _loadOffers(emit);
    } else {
      await _loadTrades(emit);
    }
  }

  Future<void> _loadOffers(Emitter<RewardsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listOffers(page: state.offersPage, pageSize: state.offersPageSize)
        .run();

    // Soft-load first page of trades for the impact strip (non-blocking on failure).
    final tradesResult = await _repository
        .listTrades(page: 1, pageSize: state.tradesPageSize)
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
            offers: page.items,
            offersTotal: page.total,
            offersPage: page.page,
            offersPageSize: page.pageSize,
            trades: tradesResult.fold((_) => state.trades, (t) => t.items),
            tradesTotal: tradesResult.fold(
              (_) => state.tradesTotal,
              (t) => t.total,
            ),
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _loadTrades(Emitter<RewardsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final result = await _repository
        .listTrades(page: state.tradesPage, pageSize: state.tradesPageSize)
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
            trades: page.items,
            tradesTotal: page.total,
            tradesPage: page.page,
            tradesPageSize: page.pageSize,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> _createOffer(
    Emitter<RewardsState> emit, {
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    required bool isWelcomeGift,
    required bool isActive,
    DateTime? expiresAt,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .createOffer(
          code: code,
          kind: kind,
          pointsCost: pointsCost,
          percentOff: percentOff,
          freeMinutes: freeMinutes,
          minTier: minTier,
          maxTier: maxTier,
          isWelcomeGift: isWelcomeGift,
          isActive: isActive,
          expiresAt: expiresAt,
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
            successMessage: 'Reward offer created.',
            offersPage: 1,
          ),
        );
        await _loadOffers(emit);
      },
    );
  }

  Future<void> _updateOffer(
    Emitter<RewardsState> emit, {
    required String offerId,
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    required bool isWelcomeGift,
    required bool isActive,
    DateTime? expiresAt,
    bool clearExpiresAt = false,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .updateOffer(
          offerId: offerId,
          code: code,
          kind: kind,
          pointsCost: pointsCost,
          percentOff: percentOff,
          clearPercentOff: percentOff == null,
          freeMinutes: freeMinutes,
          clearFreeMinutes: freeMinutes == null,
          minTier: minTier,
          clearMinTier: minTier == null,
          maxTier: maxTier,
          clearMaxTier: maxTier == null,
          isWelcomeGift: isWelcomeGift,
          isActive: isActive,
          expiresAt: expiresAt,
          clearExpiresAt: clearExpiresAt,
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
            successMessage: 'Reward offer updated.',
          ),
        );
        await _loadOffers(emit);
      },
    );
  }
}
