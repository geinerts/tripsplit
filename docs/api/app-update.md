# App update check (minimum version)

Status: approved in principle by the owner on 2026-12-01 ("vajag ieviest"); this document
is the contract for review before merge. Additive: a new public action, no change to
existing actions, responses or errors.

The server can tell an app build that it must update (an emergency brake for a version with
a serious bug) or that a newer version is recommended. Apps released before this feature
never call it and are not affected.

## `app_status` (public, `GET`, no sign-in)

```
GET /api/api.php?action=app_status&platform=ios&build=202612013
```

| Parameter | Value |
|---|---|
| `platform` | `ios` or `android` |
| `build` | the app's build number (`CFBundleVersion` / `versionCode`), 1 to 10 digits |

Response `200`:

```json
{"ok": true, "update": "required", "min_build": 202612020, "recommended_build": 202612030,
 "store_url": "https://apps.apple.com/app/id0000000000"}
```

- `update`: `required` when `build < min_build`, else `recommended` when
  `build < recommended_build`, else `none`.
- `min_build`, `recommended_build`: `0` when not set.
- `store_url`: the page to update from for that platform (the same links the share pages
  use: `TRIP_IOS_INSTALL_URL`, the Play listing for Android); `""` when none is configured.

Errors (usual format): `400 {"ok": false, "error": "Invalid platform."}`,
`400 {"ok": false, "error": "Invalid build."}`.

No database access and no sign-in, so it answers even when the database is down or the old
app cannot sign in. `Cache-Control: no-store` (as every API response).

## Server settings (`/etc/splyto/splyto.env`)

```
TRIP_APP_MIN_BUILD_IOS=0
TRIP_APP_MIN_BUILD_ANDROID=0
TRIP_APP_RECOMMENDED_BUILD_IOS=0
TRIP_APP_RECOMMENDED_BUILD_ANDROID=0
```

Missing or `0` means not set. The file is read on every request, so a change takes effect
at once without a deploy. iOS and Android share build numbers (date + counter), so the
same number usually goes into both. Raise `MIN_BUILD` only after the fixed build is live in
that store, or nobody can update.

## App

- Checks at start and when it returns to the foreground, at most once an hour. Offline or on
  any error it does nothing.
- `required`: a full-screen page over the app, "Update Splyto" with an Update button that
  opens `store_url`. It cannot be dismissed. The app underneath keeps its data. The answer
  is remembered on the device, so the page also shows offline after a restart until a newer
  build is installed or the server lowers `min_build`.
- `recommended`: a pop-up over the dimmed app ("Update available") with Update and Later;
  tapping outside does not close it. Later hides it for 3 days for
  that recommended build.
- `none`: nothing; a remembered `required` is cleared.
- Texts in all 16 languages.

## Not changed

Existing actions, responses and errors. Older apps ignore the new action.
