import 'package:flutter/services.dart';

/// Why a PDF receipt could not be turned into an image.
enum PdfReceiptFailure { unreadable, locked, tooLarge }

class PdfReceiptException implements Exception {
  const PdfReceiptException(this.failure);

  final PdfReceiptFailure failure;

  @override
  String toString() => 'PdfReceiptException(${failure.name})';
}

/// One JPEG drawn from the first pages of a PDF.
typedef PdfReceiptImage = ({Uint8List jpeg, int pages, int totalPages});

/// Turns a PDF receipt into one image on the phone, so only an image is ever
/// uploaded. iOS draws with CoreGraphics and Android with PdfRenderer; neither
/// runs anything inside the PDF. The pages are stacked top to bottom.
class PdfReceiptRenderer {
  const PdfReceiptRenderer._();

  static const MethodChannel _channel = MethodChannel('app.splyto/pdf_receipt');

  /// Larger files are refused before they are copied to the native side.
  static const maxFileBytes = 20 * 1024 * 1024;

  /// Hotel and ticket invoices rarely need more; more pages would make the
  /// text too small within the upload size.
  static const maxPages = 3;

  /// About 150 dpi for an A4 page.
  static const width = 1240;

  /// Keeps the image within the receipt preparer's pixel budget.
  static const maxHeight = 8000;

  /// True when the bytes start with the PDF signature `%PDF-`.
  static bool isPdf(Uint8List bytes) =>
      bytes.length >= 5 &&
      bytes[0] == 0x25 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x44 &&
      bytes[3] == 0x46 &&
      bytes[4] == 0x2D;

  static Future<PdfReceiptImage> render(Uint8List bytes) async {
    if (bytes.lengthInBytes > maxFileBytes) {
      throw const PdfReceiptException(PdfReceiptFailure.tooLarge);
    }
    if (!isPdf(bytes)) {
      throw const PdfReceiptException(PdfReceiptFailure.unreadable);
    }
    final Map<String, Object?>? result;
    try {
      result = await _channel.invokeMapMethod<String, Object?>('render', {
        'bytes': bytes,
        'maxPages': maxPages,
        'width': width,
        'maxHeight': maxHeight,
      });
    } on PlatformException catch (error) {
      throw PdfReceiptException(
        error.code == 'locked'
            ? PdfReceiptFailure.locked
            : PdfReceiptFailure.unreadable,
      );
    } on MissingPluginException {
      throw const PdfReceiptException(PdfReceiptFailure.unreadable);
    }
    final jpeg = result?['jpeg'];
    final pages = result?['pages'];
    final totalPages = result?['totalPages'];
    if (jpeg is! Uint8List || jpeg.isEmpty || pages is! int || pages < 1) {
      throw const PdfReceiptException(PdfReceiptFailure.unreadable);
    }
    return (
      jpeg: jpeg,
      pages: pages,
      totalPages: totalPages is int && totalPages >= pages ? totalPages : pages,
    );
  }
}
