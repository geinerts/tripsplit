# Admin panel (admin2)

Static front end for `https://ops.splyto.eu`, served from `/var/www/splyto/admin2`.
It talks only to `/api/api.php?action=admin_panel_*` with the HttpOnly admin
session cookie. Login, mandatory 2FA, roles and CSRF are enforced by the server
(`docs/security/admin-mfa.md`, `docs/security/admin-api-boundary.md`); the UI
only hides controls a role cannot use.

## Layout

| Path | Contents |
| --- | --- |
| `index.html` | Shell: login, 2FA and enrolment cards, sidebar, modal. CSP meta tag. |
| `app.js` | Entry module: loads the views, then `boot()`. |
| `js/core/html.js` | `html` template tag, `setHtml`, `actionAttrs`. The only place that writes `innerHTML`. |
| `js/core/api.js` | `get`/`post` for admin actions. |
| `js/core/state.js` | Signed-in admin and current view; `can(...roles)`. |
| `js/core/ui.js` | Toast, modal, `askInModal`, badges, time and byte formatting. |
| `js/core/router.js` | `registerView`, `navigate`, click actions (`registerActions`). Every view has an address (`#/users`, `#/users/12?tab=trips`), so reload, back and copied links keep the place. |
| `js/shell.js` | Sidebar by role, topbar clock and user search. |
| `js/auth.js` | Login, 2FA, enrolment, logout and boot. |
| `js/views/*.js` | One file per area: dashboard (Today and Growth), users (list and the user page with tabs, including Emails, and Export data for admins: a JSON copy of the user's personal data, saved as a file, with the reason in the audit log), features, premium, operations (system, push), logs (app activity, admin actions, security, with plain-language descriptions), admin (admin users, sessions, my account). |

Related views share one sidebar item and switch with section tabs (`sectionTabs` in `ui.js`, `nav` in `registerView`): Premium (grants, partners), System & push, Logs, My account (profile, admin sessions). **Today** lists only what needs attention (failed or late jobs, disk, security limits, server errors, push failures in the last 7 days, AI budget, new Sentry issues) and shows a read-only Sentry card (unresolved issues of the last 24 hours, links open sentry.io in a new tab) and a Server errors card (the PHP error log of the last 24 hours, by level, with masked messages), checked as far as the admin's role allows; **Growth** holds the statistics. **Features** lists every flag first, in a grid that wraps (allowed accounts folded in each card, a name and mode filter from 6 flags on), then one usage section per flag that has one (receipt AI: budget, then the 5 newest scans with the rest folded). The top-bar search opens `#/users?q=…`, or a user page for a number.
| `app.css` | All styles. The last section holds the classes that replaced inline styles. |

Server side: `api/lib/actions/admin_panel_actions.php` loads the actions from
`api/lib/actions/admin_panel/` (auth, overview, users, operations, admin_users).
Action names and responses are the API contract; see `docs/api/`.

## Rules

- **Markup only through `html```.** Every interpolated value is escaped unless
  it is itself `html``` output. `setHtml` refuses plain strings, so a forgotten
  escape fails loudly instead of becoming XSS. Do not add `innerHTML` elsewhere.
- **No inline scripts, handlers or styles.** The CSP is `script-src 'self'` and
  `style-src 'self'`. Buttons use `actionAttrs('name', ...args)` with a function
  registered through `registerActions`. Dynamic sizes and colours use
  `data-bar-height` / `data-hue` (applied with CSSOM in `html.js`) or a class.
- **One version for every file.** Cloudflare caches static files, so `app.js`,
  `app.css` and every module import carry `?v=N`. When any JS file changes, bump
  the number everywhere (`index.html`, `app.js`, all `import` lines) at once;
  `tests/modules.test.cjs` fails on a mismatch, which would otherwise load a
  module twice with separate state.
- **Console look.** Graphite background, one teal accent, monospace for numbers,
  IDs and codes. Colour means state only: teal is OK or a link, amber is a
  warning, red is a failure. Use the tokens in `:root` (`--accent`, `--amber`,
  `--red`, `--fg-muted`); the `--green*` names are old aliases of the accent.
  Labels are sentence case, with no emoji, glows, gradients or uppercase. Nav
  icons are inline SVG inside `<button class="nav-item">`.
- **Console layout pieces** (end of `app.css`, helpers in `js/core/ui.js`):
  `secHead()` for a section title with monospace facts, `.panel` with
  `.panel-head` and `.panel-row`, `.ctable` for record lists (add `.stackable`
  and `data-label` on each `<td>` so rows become label/value blocks when the
  table's frame is narrow; `.ctable-wrap.wide` for tables with many columns),
  `.meter-row` with `meter()`, `.log` with `.log-row` and `clockTime()` for event
  lines, and `.stats-grid` for one strip of numbers. Build new pages from these
  instead of new card styles.

## Tests

```bash
NODE_PATH=$(npm root -g) node --test admin2/tests/*.test.cjs
```

Browser tests need Playwright (CI pins 1.59.1). `tests/admin-page.cjs` serves the
folder and exposes the modules to a test page as `window.admin`; the panel itself
has no globals.
