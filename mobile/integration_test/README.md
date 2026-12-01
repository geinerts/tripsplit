# Integration tests (real app, real server)

These run the whole app on a simulator or phone against **staging**
(`https://staging.splyto.eu`, see the owner's `docs/operations/staging.md`). They create
trips and expenses, so they refuse to run against production.

- `critical_paths_test.dart`: sign in, create a trip, open it, add an expense, see it.
- `app_smoke_test.dart`: sign in and open notifications (without credentials it only
  checks that the app reaches the sign-in form).
- `support/flow.dart`: the shared steps. A step that fails names the texts on screen.

Server paths (invites, personal expenses, quick split share page, payment requests,
settling, tokens) are covered by `scripts/p0_api_smoke.sh`, which also runs against
staging.

## Define file

Create an ignored file, for example `config/env/staging-test.local.json`:

```json
{
  "TRIPSPLIT_API_BASE_URL": "https://staging.splyto.eu",
  "TRIPSPLIT_RELEASE_CHANNEL": "staging",
  "TRIPSPLIT_MONITORING_ENV": "staging",
  "TRIPSPLIT_TEST_EMAIL": "a staging account",
  "TRIPSPLIT_TEST_PASSWORD": "its password"
}
```

Register the account in the staging app (no email confirmation on staging). Rebuilding
the staging database (`setup_staging.sh --rebuild-db`) deletes it.

## On an iPhone (connected, Developer Mode on)

From `mobile/`, with Flutter 3.50.1:

```bash
~/flutter-3.50.1/bin/flutter test integration_test/critical_paths_test.dart -d <device id> --dart-define-from-file=config/env/staging-test.local.json
```

The test app replaces the installed Splyto on that phone; sign in again afterwards.

## On the iOS Simulator (Xcode 27.1 + Flutter 3.50.1)

`flutter test -d <simulator>` cannot start a simulator build on this combination (it asks
Xcode for `arm64e`). Build the test app for `arm64` and drive it:

```bash
FLUTTER_XCODE_ARCHS=arm64 FLUTTER_XCODE_ONLY_ACTIVE_ARCH=NO ~/flutter-3.50.1/bin/flutter build ios --simulator --debug -t integration_test/critical_paths_test.dart --dart-define-from-file=config/env/staging-test.local.json
```

```bash
~/flutter-3.50.1/bin/flutter drive --driver=test_driver/integration_test.dart --target=integration_test/critical_paths_test.dart --use-application-binary=build/ios/iphonesimulator/Runner.app -d <simulator id> --dart-define-from-file=config/env/staging-test.local.json
```

`xcrun simctl list devices` lists simulator ids. Nothing in the project changes for this.
