import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' show Either, TaskEither;
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/theme/app_colors.dart';

typedef IdentityImageLoader =
    TaskEither<PortalApiException, Uint8List> Function(String path);

String identityImageErrorMessage(PortalApiException error) {
  return switch (error.statusCode) {
    401 => 'Your session ended. Sign in again.',
    403 => 'You do not have permission to view this photo.',
    404 => 'This photo is not available on the server.',
    429 => 'Too many photo requests. Wait a minute, then retry.',
    _ =>
      error.code == 'connection_error' || error.code == 'timeout'
          ? 'Cannot reach the server. Check your connection.'
          : 'Could not load this photo.',
  };
}

/// A private ID photo, fetched with the admin token and shown from memory.
class PrivateIdentityImage extends StatefulWidget {
  const PrivateIdentityImage({
    required this.path,
    required this.loadImage,
    this.fit = BoxFit.contain,
    this.wrapImage,
    super.key,
  });

  final String path;
  final IdentityImageLoader loadImage;
  final BoxFit fit;

  /// Wraps the loaded photo only (zoom, rotate), never the error state.
  final Widget Function(Widget image)? wrapImage;

  @override
  State<PrivateIdentityImage> createState() => _PrivateIdentityImageState();
}

class _PrivateIdentityImageState extends State<PrivateIdentityImage> {
  late Future<Either<PortalApiException, Uint8List>> _result;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(PrivateIdentityImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path) _load();
  }

  // Block body: `setState` rejects a callback that returns the future.
  void _load() {
    _result = widget.loadImage(widget.path).run();
  }

  void _retry() => setState(_load);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _result,
      builder: (context, snapshot) {
        final result = snapshot.data;
        if (snapshot.connectionState != ConnectionState.done ||
            result == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return result.fold(
          (error) => _error(identityImageErrorMessage(error)),
          (bytes) {
            final image = Image.memory(
              bytes,
              fit: widget.fit,
              errorBuilder: (_, _, _) =>
                  _error('The file is not a readable image.'),
            );
            return widget.wrapImage?.call(image) ?? image;
          },
        );
      },
    );
  }

  Widget _error(String message) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.broken_image_outlined,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
