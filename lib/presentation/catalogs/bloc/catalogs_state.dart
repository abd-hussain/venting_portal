import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'catalogs_state.freezed.dart';

@freezed
abstract class CatalogsState with _$CatalogsState {
  const CatalogsState._();

  const factory CatalogsState({
    @Default(CatalogType.languages) CatalogType selectedType,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<CatalogItem>[]) List<CatalogItem> languages,
    @Default(<CatalogItem>[]) List<CatalogItem> comfortAreas,
    @Default(<CatalogItem>[]) List<CatalogItem> lifeExperiences,
    @Default(<CatalogItem>[]) List<CatalogItem> boundaries,
    @Default('') String searchQuery,
    @Default(true) bool showInactive,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _CatalogsState;

  List<CatalogItem> itemsFor(CatalogType type) => switch (type) {
    CatalogType.languages => languages,
    CatalogType.comfortAreas => comfortAreas,
    CatalogType.lifeExperiences => lifeExperiences,
    CatalogType.boundaries => boundaries,
  };

  List<CatalogItem> get visibleItems {
    final query = searchQuery.trim().toLowerCase();
    return itemsFor(selectedType).where((item) {
      if (!showInactive && !item.isActive) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return item.id.toLowerCase().contains(query) ||
          item.nameEn.toLowerCase().contains(query) ||
          item.nameAr.toLowerCase().contains(query) ||
          (item.nameNative?.toLowerCase().contains(query) ?? false) ||
          (item.topicGroup?.toLowerCase().contains(query) ?? false);
    }).toList();
  }
}
