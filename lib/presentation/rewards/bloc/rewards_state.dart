import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/point_package.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/entities/reward_trade.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'rewards_state.freezed.dart';

@freezed
abstract class RewardsState with _$RewardsState {
  const factory RewardsState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<RewardOffer>[]) List<RewardOffer> offers,
    @Default(0) int offersTotal,
    @Default(1) int offersPage,
    @Default(20) int offersPageSize,
    @Default(<RewardTrade>[]) List<RewardTrade> trades,
    @Default(0) int tradesTotal,
    @Default(1) int tradesPage,
    @Default(20) int tradesPageSize,
    @Default(<PointPackage>[]) List<PointPackage> packages,
    @Default(0) int packagesTotal,
    @Default(1) int packagesPage,
    @Default(20) int packagesPageSize,
    @Default(<PointPurchase>[]) List<PointPurchase> purchases,
    @Default(0) int purchasesTotal,
    @Default(1) int purchasesPage,
    @Default(20) int purchasesPageSize,
    String? purchasesVentorId,
    DateTime? purchasesFrom,
    DateTime? purchasesTo,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _RewardsState;
}
