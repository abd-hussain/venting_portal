import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/cms_page.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'cms_pages_state.freezed.dart';

@freezed
abstract class CmsPagesState with _$CmsPagesState {
  const CmsPagesState._();

  const factory CmsPagesState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<CmsPage>[]) List<CmsPage> pages,
    CmsPageStatus? statusFilter,
    @Default('') String searchQuery,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _CmsPagesState;

  List<CmsPage> get visiblePages {
    final query = searchQuery.trim().toLowerCase();
    return pages.where((page) {
      if (statusFilter != null && page.pageStatus != statusFilter) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return page.slug.toLowerCase().contains(query) ||
          page.title.toLowerCase().contains(query) ||
          page.locale.toLowerCase().contains(query);
    }).toList();
  }
}
