import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';

part 'catalogs_event.freezed.dart';

@freezed
sealed class CatalogsEvent with _$CatalogsEvent {
  const factory CatalogsEvent.started() = _Started;

  const factory CatalogsEvent.refreshRequested() = _RefreshRequested;

  const factory CatalogsEvent.tabChanged(CatalogType type) = _TabChanged;

  const factory CatalogsEvent.searchChanged(String query) = _SearchChanged;

  const factory CatalogsEvent.showInactiveChanged(bool showInactive) =
      _ShowInactiveChanged;

  const factory CatalogsEvent.upsertRequested({
    required CatalogType type,
    required String id,
    required String nameEn,
    required String nameAr,
    required bool isActive,
    String? topicGroup,
    List<int>? imageBytes,
    String? imageFileName,
  }) = _UpsertRequested;

  const factory CatalogsEvent.clearMessages() = _ClearMessages;
}
