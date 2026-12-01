import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tripsplit/core/media/pdf_receipt_renderer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('app.splyto/pdf_receipt');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final pdf = Uint8List.fromList(utf8.encode('%PDF-1.7\n% test'));

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('recognises only the PDF signature', () {
    expect(PdfReceiptRenderer.isPdf(pdf), isTrue);
    expect(
      PdfReceiptRenderer.isPdf(Uint8List.fromList(utf8.encode('%PDF'))),
      isFalse,
    );
    expect(
      PdfReceiptRenderer.isPdf(Uint8List.fromList([0xFF, 0xD8, 0xFF, 0, 0])),
      isFalse,
    );
  });

  test('sends the limits and returns the image', () async {
    MethodCall? seen;
    messenger.setMockMethodCallHandler(channel, (call) async {
      seen = call;
      return {
        'jpeg': Uint8List.fromList([1, 2, 3]),
        'pages': 3,
        'totalPages': 5,
      };
    });
    final image = await PdfReceiptRenderer.render(pdf);
    expect(seen?.method, 'render');
    final args = seen?.arguments as Map<Object?, Object?>;
    expect(args['maxPages'], PdfReceiptRenderer.maxPages);
    expect(args['width'], PdfReceiptRenderer.width);
    expect(args['maxHeight'], PdfReceiptRenderer.maxHeight);
    expect(image.jpeg, [1, 2, 3]);
    expect(image.pages, 3);
    expect(image.totalPages, 5);
  });

  test('a protected PDF is reported as locked', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => throw PlatformException(code: 'locked'),
    );
    expect(
      () => PdfReceiptRenderer.render(pdf),
      throwsA(
        isA<PdfReceiptException>().having(
          (e) => e.failure,
          'failure',
          PdfReceiptFailure.locked,
        ),
      ),
    );
  });

  test('other native errors and empty answers are unreadable', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => throw PlatformException(code: 'unreadable'),
    );
    await expectLater(
      PdfReceiptRenderer.render(pdf),
      throwsA(
        isA<PdfReceiptException>().having(
          (e) => e.failure,
          'failure',
          PdfReceiptFailure.unreadable,
        ),
      ),
    );
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => {'jpeg': Uint8List(0), 'pages': 1, 'totalPages': 1},
    );
    await expectLater(
      PdfReceiptRenderer.render(pdf),
      throwsA(isA<PdfReceiptException>()),
    );
  });

  test(
    'non-PDF bytes and oversized files never reach the native side',
    () async {
      var calls = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls++;
        return null;
      });
      await expectLater(
        PdfReceiptRenderer.render(Uint8List.fromList(utf8.encode('hello'))),
        throwsA(
          isA<PdfReceiptException>().having(
            (e) => e.failure,
            'failure',
            PdfReceiptFailure.unreadable,
          ),
        ),
      );
      final big = Uint8List(PdfReceiptRenderer.maxFileBytes + 1)
        ..setAll(0, pdf);
      await expectLater(
        PdfReceiptRenderer.render(big),
        throwsA(
          isA<PdfReceiptException>().having(
            (e) => e.failure,
            'failure',
            PdfReceiptFailure.tooLarge,
          ),
        ),
      );
      expect(calls, 0);
    },
  );
}
