import 'dart:convert';
import 'dart:typed_data';

import '../../../core/auth/account_local_storage.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/http_method.dart';
import '../domain/year_summary.dart';

enum TripExportFormat { pdf, csv }

class TripExportFile {
  const TripExportFile({
    required this.name,
    required this.mimeType,
    required this.bytes,
  });

  final String name;
  final String mimeType;
  final Uint8List bytes;
}

abstract interface class TripReportsRepository {
  Future<TripExportFile> exportTrip({
    required int tripId,
    required TripExportFormat format,
    required String locale,
  });

  Future<YearSummary> loadYearSummary({int? year});

  /// Whether this account closed Home's year summary card for [year] on this
  /// device. The summary itself stays in Profile.
  Future<bool> isYearSummaryBannerClosed(int year);

  Future<void> closeYearSummaryBanner(int year);
}

/// Premium access is decided by the server on each call.
class ApiTripReportsRepository implements TripReportsRepository {
  ApiTripReportsRepository(this.api, {this.storage});

  final ApiClient api;

  /// Account-scoped, so another login on this phone still sees the card.
  /// Without it the card is never remembered as closed.
  final AccountLocalStorage? storage;
  static const yearSummaryBannerClosedKey = 'year_summary_banner_closed_v1';

  @override
  Future<bool> isYearSummaryBannerClosed(int year) async {
    final storage = this.storage;
    if (storage == null) return false;
    return await storage.read(yearSummaryBannerClosedKey) == '$year';
  }

  @override
  Future<void> closeYearSummaryBanner(int year) async {
    await storage?.write(yearSummaryBannerClosedKey, '$year');
  }

  @override
  Future<TripExportFile> exportTrip({
    required int tripId,
    required TripExportFormat format,
    required String locale,
  }) async {
    final response = await api.request(
      path: ApiEndpoints.legacyAction('trip_export'),
      method: HttpMethod.get,
      query: <String, dynamic>{'format': format.name, 'locale': locale},
      headers: <String, String>{'X-Trip-Id': '$tripId'},
    );
    return TripExportFile(
      name: '${response['filename'] ?? 'splyto-trip.${format.name}'}',
      mimeType: '${response['mime_type'] ?? ''}',
      bytes: base64Decode('${response['content_base64'] ?? ''}'),
    );
  }

  @override
  Future<YearSummary> loadYearSummary({int? year}) async {
    final response = await api.request(
      path: ApiEndpoints.legacyAction('travel_year_summary'),
      method: HttpMethod.get,
      query: year == null ? null : <String, dynamic>{'year': '$year'},
    );
    final summary = response['summary'];
    if (summary is! Map<String, dynamic>) {
      throw const FormatException('Year summary is missing.');
    }
    return YearSummary.fromMap(summary);
  }
}
