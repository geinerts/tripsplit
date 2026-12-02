import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tripsplit/core/app_update/app_update_checker.dart';
import 'package:tripsplit/core/app_update/app_update_gate.dart';
import 'package:tripsplit/core/network/api_client.dart';
import 'package:tripsplit/core/network/http_method.dart';
import 'package:tripsplit/l10n/app_localizations.dart';

class _FakeApi implements ApiClient {
  Object? Function(Map<String, dynamic>? query) answer = (_) => {
    'ok': true,
    'update': 'none',
  };
  final List<Map<String, dynamic>?> queries = [];

  @override
  Future<Map<String, dynamic>> request({
    required String path,
    required HttpMethod method,
    Map<String, dynamic>? query,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    expect(path, 'api/api.php?action=app_status');
    expect(method, HttpMethod.get);
    queries.add(query);
    final result = answer(query);
    if (result is Exception) throw result;
    return result! as Map<String, dynamic>;
  }

  @override
  Future<void> revokeCurrentSession({String? pushToken}) async {}
}

const _store = 'https://apps.apple.com/app/id1';

void main() {
  late _FakeApi api;
  late DateTime now;

  AppUpdateChecker checker({int build = 100}) => AppUpdateChecker(
    apiClient: api,
    buildInfo: () async => (platform: 'ios', build: build),
    now: () => now,
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    api = _FakeApi();
    now = DateTime(2026, 12, 1, 12);
  });

  test('sends platform and build and follows the answer', () async {
    api.answer = (_) => {
      'ok': true,
      'update': 'required',
      'min_build': 200,
      'recommended_build': 0,
      'store_url': _store,
    };
    final c = checker();
    await c.start();
    expect(api.queries.single, {'platform': 'ios', 'build': '100'});
    expect(c.state.level, AppUpdateLevel.required);
    expect(c.state.storeUrl, _store);
  });

  test('offline or odd answers never block', () async {
    api.answer = (_) => Exception('offline');
    final c = checker();
    await c.start();
    expect(c.state.level, AppUpdateLevel.none);
    api.answer = (_) => {'ok': true, 'update': 'maybe'};
    await c.check(force: true);
    expect(c.state.level, AppUpdateLevel.none);
  });

  test('a required answer is remembered for offline restarts', () async {
    api.answer = (_) => {
      'ok': true,
      'update': 'required',
      'min_build': 200,
      'store_url': _store,
    };
    await checker().start();
    api.answer = (_) => Exception('offline');
    final restarted = checker();
    await restarted.start();
    expect(restarted.state.level, AppUpdateLevel.required);
    expect(restarted.state.storeUrl, _store);

    // The newer build installed: the remembered block no longer applies.
    final updated = checker(build: 200);
    await updated.start();
    expect(updated.state.level, AppUpdateLevel.none);
  });

  test('the server lowering the minimum lifts the block', () async {
    api.answer = (_) => {'ok': true, 'update': 'required', 'min_build': 200};
    await checker().start();
    api.answer = (_) => {'ok': true, 'update': 'none'};
    final c = checker();
    await c.start();
    expect(c.state.level, AppUpdateLevel.none);
    api.answer = (_) => Exception('offline');
    final again = checker();
    await again.start();
    expect(again.state.level, AppUpdateLevel.none);
  });

  test('checks at most once an hour unless forced', () async {
    final c = checker();
    await c.start();
    await c.check();
    expect(api.queries, hasLength(1));
    now = now.add(const Duration(minutes: 61));
    await c.check();
    expect(api.queries, hasLength(2));
  });

  test('Later hides a recommendation for three days', () async {
    api.answer = (_) => {
      'ok': true,
      'update': 'recommended',
      'recommended_build': 150,
      'store_url': _store,
    };
    final c = checker();
    await c.start();
    expect(c.showRecommendation, isTrue);
    await c.dismissRecommendation();
    expect(c.showRecommendation, isFalse);

    now = now.add(const Duration(days: 2));
    final soon = checker();
    await soon.start();
    expect(soon.showRecommendation, isFalse);

    now = now.add(const Duration(days: 2));
    final later = checker();
    await later.start();
    expect(later.showRecommendation, isTrue);
  });

  test('only https store links are used', () async {
    api.answer = (_) => {
      'ok': true,
      'update': 'required',
      'min_build': 200,
      'store_url': 'javascript:alert(1)',
    };
    final c = checker();
    await c.start();
    expect(c.state.level, AppUpdateLevel.required);
    expect(c.state.storeUrl, isEmpty);
  });

  testWidgets('required covers the app but keeps its state', (tester) async {
    final c = checker();
    var builds = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => AppUpdateGate(checker: c, child: child!),
        home: StatefulBuilder(
          builder: (context, _) {
            builds++;
            return const Scaffold(body: Text('trips'));
          },
        ),
      ),
    );
    await tester.runAsync(c.start);
    await tester.pump();
    expect(find.text('trips'), findsOneWidget);
    final buildsBefore = builds;

    api.answer = (_) => {
      'ok': true,
      'update': 'required',
      'min_build': 200,
      'store_url': _store,
    };
    await tester.runAsync(() => c.check(force: true));
    await tester.pump();
    expect(find.byKey(const ValueKey('app-update-required')), findsOneWidget);
    expect(find.text('Update Splyto'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('app-update-required-action')),
      findsOneWidget,
    );
    expect(find.text('trips'), findsNothing);
    expect(builds, buildsBefore, reason: 'the app below is not rebuilt');
  });

  testWidgets('recommendation pop-up stays on outside tap, closes with Later', (
    tester,
  ) async {
    api.answer = (_) => {
      'ok': true,
      'update': 'recommended',
      'recommended_build': 150,
      'store_url': _store,
    };
    final c = checker();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => AppUpdateGate(checker: c, child: child!),
        home: const Scaffold(body: Text('trips')),
      ),
    );
    await tester.runAsync(c.start);
    await tester.pump();
    expect(find.text('trips'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('app-update-recommended')),
      findsOneWidget,
    );
    expect(find.text('Update available'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('app-update-recommended-action')),
      findsOneWidget,
    );
    await tester.tapAt(const Offset(4, 4));
    await tester.pump();
    expect(
      find.byKey(const ValueKey('app-update-recommended')),
      findsOneWidget,
      reason: 'tapping outside does not close it',
    );
    await tester.tap(find.byKey(const ValueKey('app-update-later')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(find.byKey(const ValueKey('app-update-recommended')), findsNothing);
  });
}
