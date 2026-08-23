abstract final class CatalogImageFormats {
  static const allowedExtensions = ['png', 'jpg', 'jpeg'];

  static bool isAllowedFileName(String fileName) {
    final dot = fileName.lastIndexOf('.');
    if (dot < 0 || dot == fileName.length - 1) {
      return false;
    }
    final ext = fileName.substring(dot + 1).toLowerCase();
    return allowedExtensions.contains(ext);
  }

  static String get allowedLabel => 'PNG, JPG, or JPEG';
}
