import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';

part 'cms_page.freezed.dart';
part 'cms_page.g.dart';

@freezed
abstract class CmsPage with _$CmsPage {
  const CmsPage._();

  const factory CmsPage({
    required String id,
    required String slug,
    required String title,
    @Default('en') String locale,
    @JsonKey(name: 'body_markdown') @Default('') String bodyMarkdown,
    required String status,
    @JsonKey(name: 'published_at') DateTime? publishedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _CmsPage;

  CmsPageStatus get pageStatus => CmsPageStatus.fromApi(status);

  factory CmsPage.fromJson(Map<String, dynamic> json) =>
      _$CmsPageFromJson(json);
}
