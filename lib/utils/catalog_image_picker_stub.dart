import 'dart:async';
import 'dart:typed_data';

class CatalogImagePickException implements Exception {
  CatalogImagePickException(this.message);

  final String message;

  @override
  String toString() => message;
}

Future<({Uint8List bytes, String fileName})?> pickCatalogImageFile() async {
  throw UnsupportedError('Catalog image picker is only supported on web.');
}
