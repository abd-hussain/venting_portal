import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/repositories/remote_reviews_repository.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/presentation/widgets/identity_doc_viewer.dart';
import 'package:venting_portal/presentation/widgets/private_identity_image.dart';

const _path = '/v1/listeners/identity-files/abc/selfie';

/// A 1x1 PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
  '60e6kgAAAABJRU5ErkJggg==',
);

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status);

  final int status;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (status == 0) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    return ResponseBody.fromBytes(_png, status);
  }

  @override
  void close({bool force = false}) {}
}

RemoteReviewsRepository _repository(_FakeAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))
    ..httpClientAdapter = adapter;
  return RemoteReviewsRepository(dio);
}

void main() {
  group('getIdentityImage', () {
    test('returns the bytes from the API path', () async {
      final adapter = _FakeAdapter(200);

      final result = await _repository(adapter).getIdentityImage(_path).run();

      expect(result.getRight().toNullable(), _png);
      expect(adapter.requests.single.uri.path, _path);
      expect(adapter.requests.single.responseType, ResponseType.bytes);
    });

    test('never requests another host', () async {
      final adapter = _FakeAdapter(200);

      final result = await _repository(
        adapter,
      ).getIdentityImage('https://elsewhere.example.com/a.png').run();

      expect(result.isLeft(), isTrue);
      expect(adapter.requests, isEmpty);
    });

    for (final (status, message) in [
      (403, 'You do not have permission to view this photo.'),
      (404, 'This photo is not available on the server.'),
      (429, 'Too many photo requests. Wait a minute, then retry.'),
      (0, 'Cannot reach the server. Check your connection.'),
    ]) {
      test('explains failure $status', () async {
        final result = await _repository(
          _FakeAdapter(status),
        ).getIdentityImage(_path).run();

        expect(
          identityImageErrorMessage(result.getLeft().toNullable()!),
          message,
        );
      });
    }
  });

  for (final direction in TextDirection.values) {
    testWidgets('shows the error, then the photo after retry ($direction)', (
      tester,
    ) async {
      var calls = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Directionality(
            textDirection: direction,
            child: Scaffold(
              body: PrivateIdentityImage(
                path: _path,
                loadImage: (_) => ++calls == 1
                    ? TaskEither.left(
                        const PortalApiException(
                          message: 'slow down',
                          statusCode: 429,
                        ),
                      )
                    : TaskEither.right(_png),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Too many photo requests'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(calls, 2);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });
  }

  testWidgets('viewer loads the selfie and the ID through the loader', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final paths = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: IdentityDocViewer(
            selfieUrl: _path,
            documentFrontUrl: '/v1/listeners/identity-files/abc/identity_document',
            loadImage: (path) {
              paths.add(path);
              return TaskEither.right(_png);
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(paths, [_path, '/v1/listeners/identity-files/abc/identity_document']);
    expect(find.byType(Image), findsNWidgets(2));
  });
}
