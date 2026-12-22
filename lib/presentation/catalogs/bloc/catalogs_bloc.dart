import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/catalogs_repository.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_event.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_state.dart';

class CatalogsBloc extends Bloc<CatalogsEvent, CatalogsState> {
  CatalogsBloc(this._repository) : super(const CatalogsState()) {
    on<CatalogsEvent>((event, emit) async {
      await event.map(
        started: (_) => _loadAll(emit),
        refreshRequested: (_) => _loadAll(emit),
        tabChanged: (e) async => emit(state.copyWith(selectedType: e.type)),
        searchChanged: (e) async => emit(state.copyWith(searchQuery: e.query)),
        showInactiveChanged: (e) async =>
            emit(state.copyWith(showInactive: e.showInactive)),
        upsertRequested: (e) => _upsert(
          emit,
          type: e.type,
          id: e.id,
          nameEn: e.nameEn,
          nameAr: e.nameAr,
          isActive: e.isActive,
          sortOrder: e.sortOrder,
          topicGroup: e.topicGroup,
          nameNative: e.nameNative,
          flagEmoji: e.flagEmoji,
          flagUrl: e.flagUrl,
          iconEmoji: e.iconEmoji,
          iconUrl: e.iconUrl,
          allowsCustomText: e.allowsCustomText,
          audience: e.audience,
          imageBytes: e.imageBytes,
          imageFileName: e.imageFileName,
        ),
        clearMessages: (_) async => emit(
          state.copyWith(successMessage: null, actionErrorMessage: null),
        ),
      );
    });
  }

  final CatalogsRepository _repository;

  Future<void> _loadAll(Emitter<CatalogsState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final languages = await _repository.list(CatalogType.languages).run();
    final comfort = await _repository.list(CatalogType.comfortAreas).run();
    final experiences = await _repository
        .list(CatalogType.lifeExperiences)
        .run();
    final boundaries = await _repository.list(CatalogType.boundaries).run();

    final error =
        languages.fold<String?>((e) => e.message, (_) => null) ??
        comfort.fold<String?>((e) => e.message, (_) => null) ??
        experiences.fold<String?>((e) => e.message, (_) => null) ??
        boundaries.fold<String?>((e) => e.message, (_) => null);

    if (error != null) {
      emit(state.copyWith(status: ProcessStatus.error, errorMessage: error));
      return;
    }

    emit(
      state.copyWith(
        status: ProcessStatus.success,
        languages: _sorted(languages.getOrElse((_) => const [])),
        comfortAreas: _sorted(comfort.getOrElse((_) => const [])),
        lifeExperiences: _sorted(experiences.getOrElse((_) => const [])),
        boundaries: _sorted(boundaries.getOrElse((_) => const [])),
        errorMessage: null,
      ),
    );
  }

  Future<void> _upsert(
    Emitter<CatalogsState> emit, {
    required CatalogType type,
    required String id,
    required String nameEn,
    required String nameAr,
    required bool isActive,
    required int sortOrder,
    String? topicGroup,
    String? nameNative,
    String? flagEmoji,
    String? flagUrl,
    String? iconEmoji,
    String? iconUrl,
    bool? allowsCustomText,
    String? audience,
    List<int>? imageBytes,
    String? imageFileName,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .upsert(
          type: type,
          id: id,
          nameEn: nameEn,
          nameAr: nameAr,
          isActive: isActive,
          sortOrder: sortOrder,
          topicGroup: topicGroup,
          nameNative: nameNative,
          flagEmoji: flagEmoji,
          flagUrl: flagUrl,
          iconEmoji: iconEmoji,
          iconUrl: iconUrl,
          allowsCustomText: allowsCustomText,
          audience: audience,
          imageBytes: imageBytes,
          imageFileName: imageFileName,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (item) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            languages: _replace(
              state.languages,
              item,
              type,
              CatalogType.languages,
            ),
            comfortAreas: _replace(
              state.comfortAreas,
              item,
              type,
              CatalogType.comfortAreas,
            ),
            lifeExperiences: _replace(
              state.lifeExperiences,
              item,
              type,
              CatalogType.lifeExperiences,
            ),
            boundaries: _replace(
              state.boundaries,
              item,
              type,
              CatalogType.boundaries,
            ),
            successMessage: 'Catalog item saved.',
          ),
        );
      },
    );
  }

  List<CatalogItem> _replace(
    List<CatalogItem> current,
    CatalogItem item,
    CatalogType eventType,
    CatalogType listType,
  ) {
    if (eventType != listType) {
      return current;
    }
    final exists = current.any((row) => row.id == item.id);
    final next = exists
        ? current.map((row) => row.id == item.id ? item : row).toList()
        : [...current, item];
    return _sorted(next);
  }

  List<CatalogItem> _sorted(List<CatalogItem> items) {
    return [...items]..sort((a, b) {
      final byOrder = a.sortOrder.compareTo(b.sortOrder);
      if (byOrder != 0) {
        return byOrder;
      }
      return a.id.compareTo(b.id);
    });
  }
}
