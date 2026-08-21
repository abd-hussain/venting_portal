import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';

part 'cms_pages_event.freezed.dart';

@freezed
sealed class CmsPagesEvent with _$CmsPagesEvent {
  const factory CmsPagesEvent.started() = _Started;

  const factory CmsPagesEvent.refreshRequested() = _RefreshRequested;

  const factory CmsPagesEvent.statusFilterChanged(CmsPageStatus? status) =
      _StatusFilterChanged;

  const factory CmsPagesEvent.searchChanged(String query) = _SearchChanged;

  const factory CmsPagesEvent.createRequested({
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
  }) = _CreateRequested;

  const factory CmsPagesEvent.updateRequested({
    required String pageId,
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
    required CmsPageStatus status,
  }) = _UpdateRequested;

  const factory CmsPagesEvent.publishRequested(String pageId) =
      _PublishRequested;

  const factory CmsPagesEvent.clearMessages() = _ClearMessages;
}
