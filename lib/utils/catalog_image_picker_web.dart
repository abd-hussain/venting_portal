import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:venting_portal/domain/catalog_image_formats.dart';
import 'package:venting_portal/utils/catalog_image_picker_stub.dart'
    show CatalogImagePickException;
import 'package:web/web.dart' as web;

export 'catalog_image_picker_stub.dart' show CatalogImagePickException;

Future<({Uint8List bytes, String fileName})?> pickCatalogImageFile() async {
  final input = web.document.createElement('input') as web.HTMLInputElement
    ..type = 'file'
    ..accept = '.png,.jpg,.jpeg,image/png,image/jpeg'
    ..multiple = false
    ..style.display = 'none';

  web.document.body!.appendChild(input);

  final completer = Completer<({Uint8List bytes, String fileName})?>();
  var resolved = false;

  void cleanup() {
    input.remove();
  }

  void completeCancel() {
    if (resolved) {
      return;
    }
    resolved = true;
    cleanup();
    if (!completer.isCompleted) {
      completer.complete(null);
    }
  }

  void onWindowFocus(web.Event _) {
    Future<void>.delayed(const Duration(milliseconds: 500), () {
      if (resolved) {
        return;
      }
      final files = input.files;
      if (files == null || files.length == 0) {
        web.window.removeEventListener('focus', onWindowFocus.toJS);
        completeCancel();
      }
    });
  }

  input.addEventListener(
    'change',
    ((web.Event event) {
      web.window.removeEventListener('focus', onWindowFocus.toJS);

      final files = input.files;
      if (files == null || files.length == 0) {
        completeCancel();
        return;
      }

      final file = files.item(0)!;
      final fileName = file.name;

      if (!CatalogImageFormats.isAllowedFileName(fileName)) {
        resolved = true;
        cleanup();
        completer.completeError(
          CatalogImagePickException(
            'Unsupported file type. Use ${CatalogImageFormats.allowedLabel}.',
          ),
        );
        return;
      }

      final reader = web.FileReader();
      reader.addEventListener(
        'loadend',
        ((web.Event _) {
          resolved = true;
          cleanup();

          final result = reader.result;
          if (result == null) {
            completer.completeError(
              CatalogImagePickException('Could not read the selected file.'),
            );
            return;
          }

          final buffer = result as JSArrayBuffer;
          completer.complete((
            bytes: buffer.toDart.asUint8List(),
            fileName: fileName,
          ));
        }).toJS,
      );
      reader.addEventListener(
        'error',
        ((web.Event _) {
          resolved = true;
          cleanup();
          completer.completeError(
            CatalogImagePickException('Could not read the selected file.'),
          );
        }).toJS,
      );
      reader.readAsArrayBuffer(file);
    }).toJS,
  );

  web.window.addEventListener('focus', onWindowFocus.toJS);
  input.click();

  try {
    return await completer.future;
  } finally {
    web.window.removeEventListener('focus', onWindowFocus.toJS);
  }
}
