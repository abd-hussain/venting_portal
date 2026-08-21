enum CmsPageStatus {
  draft('draft', 'Draft'),
  published('published', 'Published'),
  archived('archived', 'Archived');

  const CmsPageStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static CmsPageStatus fromApi(String value) {
    return CmsPageStatus.values.firstWhere(
      (status) => status.apiValue == value,
      orElse: () => CmsPageStatus.draft,
    );
  }
}
