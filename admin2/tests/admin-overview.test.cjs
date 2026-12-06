// Run: node --test admin2/tests/admin-overview.test.cjs
// Requires Playwright and Chrome (or PLAYWRIGHT_CHANNEL). The API is mocked.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { exposeAdmin, fulfillAdmin } = require('./admin-page.cjs');
const root = path.resolve(__dirname, '../..');

const hostile = '<img src=x onerror=window.xss=1>';
const users = [
  { id: 12, nickname: `Anna ${hostile}`, email: 'anna@example.test', account_status: 'active', created_at: '2026-11-11 09:00:00',
    sign_in_methods: ['apple'], platforms: ['ios'], email_verified: true, trips_count: 4, last_active_at: '2026-11-12 07:10:00', premium_grant: true },
  { id: 11, nickname: 'Jānis', email: null, account_status: 'deactivated', created_at: '2026-11-09 09:00:00',
    sign_in_methods: [], platforms: [], email_verified: null, trips_count: 0, last_active_at: null, premium_grant: false },
];
const growth = Array.from({ length: 30 }, (_, i) => ({
  date: new Date(Date.UTC(2026, 9, 14 + i)).toISOString().slice(0, 10), signups: i % 4, active: 5 + (i % 3), trips: i % 2,
}));

async function openPanel(browser, width) {
  const page = await browser.newPage({ viewport: { width, height: 900 } });
  const errors = [];
  const requests = [];
  page.on('pageerror', error => errors.push(error.message));
  await page.route('**/*', async route => {
    const url = new URL(route.request().url());
    if (url.pathname === '/api/api.php') {
      const action = url.searchParams.get('action');
      requests.push({ action, query: Object.fromEntries(url.searchParams), body: route.request().postDataJSON() });
      const responses = {
        admin_panel_session_check: { ok: true, authenticated: true, full_auth: true,
          user: { id: 1, username: 'owner', role: 'superadmin', totp_enabled: true } },
        admin_panel_user_search: { ok: true, users, total: 2, premium_for_everyone: false },
        admin_panel_dashboard: { ok: true, stats: { growth,
          // All-time counts include old failures; the card uses only the last 7 days.
          push_queue: { sent: 120, failed: 4 }, push_failures_7d: { failed: 1, dead: 0, days: 7 } } },
        admin_panel_sentry_summary: { ok: true, configured: true, available: true, issues_24h: 3, new_24h: 2, new_complete: true,
          link: 'https://splyto.sentry.io/issues/?query=is%3Aunresolved&statsPeriod=24h',
          issues: [{ title: `StateError ${hostile}`, culprit: 'workspace_page.dart', level: 'error', events: 5, users: 2,
            first_seen: '2026-11-12 06:00:00', last_seen: '2026-11-12 07:30:00', link: 'https://splyto.sentry.io/issues/42/' },
          { title: 'Timeout', culprit: '', level: 'warning', events: 1, users: 1, first_seen: null, last_seen: null, link: null }] },
        admin_panel_audit_log: { ok: true, log: [], total: 0 },
        admin_panel_app_events: { ok: true, events: [], total: 0 },
        admin_panel_user_detail: { ok: true, user: users[0], trips: [{ id: 3, name: 'Rome', status: 'active', members_count: 3 }],
          premium: { can_manage: false }, push_tokens: [], unread_notifs: 0,
          sessions: [{ id: 1, created_at: '2026-11-01 08:00:00', last_used_at: '2026-11-12 07:00:00', user_agent: hostile }],
          timeline: [{ event_type: hostile, trip_name: hostile, created_at: '2026-11-12 07:05:00' }],
          emails: [
            { kind: 'password_reset', status: 'failed', reason: 'rejected', http_status: 422, error: 'validation_error', at: '2026-11-12 07:20:00' },
            { kind: 'verification', status: 'sent', provider_id: '4ef9a417-02e9-4d39-ad75-9611e0fcc33c', at: '2026-11-12 07:10:00' },
            { kind: 'trip_report', status: 'pending', trip_id: 3, trip_name: hostile, attempts: 1, at: '2026-11-12 07:00:00' },
            { kind: 'account_deletion', status: 'failed', reason: 'network', at: '2026-11-11 07:00:00' }] },
        admin_panel_user_sign_out_everywhere: { ok: true, revoked: 1 },
        admin_panel_user_data_export: { ok: true, export: { export: { format: 'splyto-user-data-export', generated_at: '2026-12-06T12:00:00Z',
          unavailable_sections: [], truncated_sections: ['notifications'] }, account: { id: 12, nickname: hostile } } },
        admin_panel_system_health: { ok: true,
          jobs: [{ job: 'backup', label: 'Database & files backup', schedule: 'daily', state: 'failed', last_run: '2026-11-12 03:20:00', details: { db_bytes: 2048 } },
            { job: 'push_delivery', label: 'Push delivery', schedule: 'every minute', state: 'ok', last_run: '2026-11-12 07:59:00', details: {} },
            { job: 'image_originals_cleanup', label: 'Image originals cleanup', schedule: 'weekly', state: 'unknown', last_run: null, details: [] }],
          system: { disk_total_bytes: 100, disk_free_bytes: 10, database_bytes: 1048576, php_version: '8.3', mysql_version: '8.4', commit: 'abc1234' },
          limits: { request_limits: true, upload_daily_usage: false },
          push: { pending: 0, failed_24h: 0, oldest_pending_at: null, last_sent_at: null },
          server_errors: { available: true, window_hours: 24, total: 4, counts: { fatal: 1, warning: 2, other: 0, notice: 1 }, complete: false,
            top: [{ level: 'fatal', message: `PHP Fatal error: Uncaught PDOException ${hostile}`, count: 1, last_at: '2026-11-12T07:00:00Z' },
              { level: 'warning', message: 'PHP Warning: Undefined array key "x" in /var/www/splyto/api/lib/actions/trips_actions.php on line 12 '.repeat(3), count: 2, last_at: '2026-11-12T06:00:00Z' }] } },
        admin_panel_features: { ok: true,
          flags: [{ key: 'receipt_ai', label: 'AI receipt reading', description: hostile, mode: 'allowlist',
            updated_at: '2026-11-20 08:00:00', updated_by: 'owner' },
            { key: 'year_summary', label: 'Year summary', description: 'The year in travel card on Home.', mode: 'off',
              updated_at: null, updated_by: null }],
          grants: [{ key: 'receipt_ai', user_id: 1, nickname: hostile, email: 'owner@example.invalid',
            account_status: 'active', granted_at: '2026-11-20 08:00:00', granted_by: 'owner' }],
          receipt_ai_usage: { model: 'gpt-5.4-mini-2026-03-17', configured: true, scans_today: 3, failed_today: 1,
            quota: { day: 20, month: 200 },
            budget: { hour: { spent_microusd: 6600, reserved_microusd: 0, limit_microusd: 500000 },
              day: { spent_microusd: 21600, reserved_microusd: 15000, limit_microusd: 2000000 },
              month: { spent_microusd: 21600, reserved_microusd: 0, limit_microusd: 15000000 } },
            last_7_days: { scans: 40, failed: 4, cost_microusd: 540000, avg_cost_microusd: 13500, avg_duration_ms: 4200 },
            errors_7_days: [{ error_code: 'provider_incomplete', count: 3 }, { error_code: hostile, count: 1 }],
            top_accounts_month: [{ user_id: 12, nickname: hostile, scans: 170, failed: 1, cost_microusd: 418500 },
              { user_id: 11, nickname: null, scans: 3, failed: 0, cost_microusd: 9000 }],
            // The server sends the 20 newest scans.
            recent: Array.from({ length: 20 }, (_, i) => ({ id: 40 - i, user_id: 1, status: i ? 'done' : 'failed',
              cost_microusd: 15000, duration_ms: 30000, error_code: i ? null : hostile, created_at: '2026-11-20 09:00:00' })) } },
        admin_panel_security_overview: { ok: true, counts_7d: { failed_logins: 2, failed_2fa: 0, locked: 0, successful_logins: 1 },
          events: [{ admin_username: hostile, action: 'admin.auth.login_failed', ip_address: '192.0.2.1', created_at: '2026-11-12 07:00:00' }],
          rate_limits_24h: [{ scope: 'login_ip', windows: 2, requests: 9, peak: 7 }], active_admin_sessions: 1 },
      };
      return route.fulfill({ json: responses[action] || { ok: true } });
    }
    return fulfillAdmin(route, url);
  });
  await page.goto('http://splyto.test/admin2/');
  await exposeAdmin(page);
  await page.locator('#app').waitFor();
  return { page, errors, requests };
}

const noOverflow = page => page.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth);

for (const width of [1280, 390]) {
  test(`Users grid, growth chart, user detail, system and security views at ${width}px`, async () => {
    const { chromium } = require('playwright');
    const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
    try {
      const { page, errors, requests } = await openPanel(browser, width);

      // Today: the attention list names the failed backup and missing limit and links to System.
      await page.locator('.attention').waitFor();
      const attention = await page.locator('.attention').textContent();
      assert.ok(attention.includes('Database & files backup failed'), attention);
      assert.ok(attention.includes('Security limits not working: upload_daily_usage'), attention);
      assert.ok(attention.includes('Push notifications in the last 7 days: 1 failed, 0 dead'), attention);
      assert.ok(!attention.includes('4 failed'), attention);
      assert.ok(attention.includes('Sentry: 2 new issues in the last 24 hours'), attention);
      assert.ok(attention.includes('Server: 3 errors in the last 24 hours, 1 fatal'), attention);
      assert.ok(attention.includes('Also checked: push, scheduled jobs, disk, security limits, server errors, AI budget, Sentry.'), attention);

      // Server errors: counts without notices, messages as text, the most serious first.
      const server = page.locator('.server-errors');
      const serverText = await server.textContent();
      assert.ok(serverText.includes('3 errors: 1 fatal, 2 warnings, 0 logged by the app; 1 notice not counted'), serverText);
      assert.ok(serverText.includes('Only the end of the log was read'), serverText);
      assert.deepEqual(await server.locator('.row-sub').evaluateAll(rows => rows.map(r => r.textContent.split(' · ').slice(0, 2).join(' · '))),
        ['Fatal · 1×', 'Warning · 2×']);
      assert.ok(serverText.includes(`Uncaught PDOException ${hostile}`));

      // Sentry card: titles are text, links open sentry.io in a new tab; no incidents remain.
      const sentry = page.locator('.sentry-panel', { hasText: 'Sentry · last 24 hours' });
      assert.ok((await sentry.textContent()).includes(`StateError ${hostile}`));
      assert.ok((await sentry.textContent()).includes('3 unresolved issues with events, 2 new'));
      assert.equal(await sentry.locator('.sentry-issue').count(), 2);
      assert.equal(await sentry.locator('.sentry-issue a').count(), 1);
      assert.equal(await sentry.locator('.sentry-issue a').getAttribute('href'), 'https://splyto.sentry.io/issues/42/');
      assert.equal(await sentry.locator('.sentry-issue a').getAttribute('target'), '_blank');
      assert.equal(await sentry.locator('.sentry-issue a').getAttribute('rel'), 'noopener noreferrer');
      assert.equal(await page.evaluate(() => window.xss), undefined);
      assert.equal(await page.locator('#nav-incidents, #topbar-status').count(), 0);
      assert.ok(!requests.some(r => r.action.includes('incident')));
      assert.equal(await page.locator('.nav-item.active').getAttribute('data-view'), 'dashboard');
      assert.equal(await page.locator('.nav-item.active').getAttribute('aria-current'), 'page');
      assert.equal(await page.locator('.nav-item[aria-current]').count(), 1);
      assert.equal(await page.locator('.nav-item').first().evaluate(el => el.tagName), 'BUTTON');
      // Long Sentry titles must not push the Today page wider than a phone.
      assert.ok(await noOverflow(page));
      if (width === 1280) {
        // "/" jumps to user search, but not while typing in another field.
        await page.keyboard.press('/');
        assert.equal(await page.evaluate(() => document.activeElement.id), 'global-search-input');
        assert.equal(await page.inputValue('#global-search-input'), '');
        await page.keyboard.type('a/b');
        assert.equal(await page.inputValue('#global-search-input'), 'a/b');
        await page.fill('#global-search-input', '');
        await page.evaluate(() => document.activeElement.blur());
      }

      // Growth: three 30-day charts with a hover tooltip and a table view.
      await page.evaluate(() => admin.navigate('growth'));
      await page.locator('.growth-chart').first().waitFor();
      assert.equal(await page.locator('.growth-chart').count(), 3);
      assert.equal(await page.locator('.growth-chart').first().locator('.growth-col').count(), 30);
      await page.locator('.growth-col').nth(3).hover();
      assert.match(await page.locator('.chart-tip').textContent(), /sign-ups$/);
      assert.equal(await page.locator('.growth-table tr').first().isVisible(), false);
      assert.ok(await noOverflow(page));

      // Users: filters reach the API, the grid layout is remembered.
      await page.evaluate(() => admin.navigate('users'));
      await page.locator('.cl-item').first().waitFor();
      await page.selectOption('#user-sort', 'last_active');
      await page.selectOption('#user-platform-filter', 'ios');
      await page.check('#user-premium-filter');
      await page.waitForFunction(() => document.querySelector('.cl-item'));
      const last = requests.filter(r => r.action === 'admin_panel_user_search').at(-1).query;
      assert.equal(last.sort, 'last_active');
      assert.equal(last.platform, 'ios');
      assert.equal(last.premium, '1');
      await page.click('[data-users-layout="grid"]');
      await page.locator('.user-card').first().waitFor();
      assert.equal(await page.locator('.user-card').count(), 2);
      assert.equal(await page.locator('[data-users-layout="grid"]').getAttribute('aria-pressed'), 'true');
      assert.equal(await page.locator('.user-card .user-avatar').first().textContent(), 'AO');
      assert.ok((await page.locator('.user-card').nth(1).textContent()).includes('No session use'));
      assert.ok(await noOverflow(page));
      await page.evaluate(() => admin.navigate('dashboard'));
      await page.evaluate(() => admin.navigate('users'));
      await page.locator('.user-card').first().waitFor();

      // User page: its own address, tabs, reload and the back button keep the place.
      await page.locator('.user-card [data-action="openUserDetail"]').first().click();
      await page.locator('.user-page-head').waitFor();
      assert.equal(await page.evaluate(() => location.hash), '#/users/12');
      assert.equal(await page.locator('#user-panel-overview .danger-zone [data-action="deleteUser"]').count(), 1);
      await page.getByRole('tab', { name: /^Trips/ }).click();
      assert.ok((await page.locator('#user-panel-trips').textContent()).includes('3 members'));
      // Emails: what was sent, why one failed, and the Resend id to look it up.
      await page.getByRole('tab', { name: /^Emails/ }).click();
      const emailsText = await page.locator('#user-panel-emails').textContent();
      for (const label of ['Password reset link', 'Resend refused it (422 validation_error)', 'Failed',
        'Email verification link', 'Resend id 4ef9a417-02e9-4d39-ad75-9611e0fcc33c', 'Sent',
        `Trip report${hostile} · 1 attempt`, 'Waiting', 'Account deletion link', 'Resend could not be reached']) {
        assert.ok(emailsText.includes(label), label);
      }
      assert.equal(await page.getByRole('tab', { name: /^Emails/ }).locator('.tab-count').textContent(), '4');
      assert.ok(await noOverflow(page));
      await page.getByRole('tab', { name: /^Activity/ }).click();
      assert.equal(await page.evaluate(() => location.hash), '#/users/12?tab=activity');
      await page.reload();
      await page.locator('#user-panel-activity .user-timeline').waitFor();
      await exposeAdmin(page);
      assert.equal(await page.locator('#user-panel-trips').isHidden(), true);
      assert.ok(await noOverflow(page));
      await page.click('[data-action="signOutEverywhere"]');
      await page.locator('#modal-footer [type="submit"]').click();
      await page.waitForFunction(() => [...document.querySelectorAll('.toast')].some(t => t.textContent.includes('1 session(s) signed out')));
      assert.deepEqual(requests.find(r => r.action === 'admin_panel_user_sign_out_everywhere').body, { user_id: 12 });

      // Export data: asks for a reason, then saves the server's JSON as a file.
      await page.click('[data-action="exportUserData"]');
      await page.locator('#modal-footer [type="submit"]').click();
      assert.equal(requests.filter(r => r.action === 'admin_panel_user_data_export').length, 0, 'no export without a reason');
      await page.fill('#modal-body input', 'Request by email on 6 Dec');
      const [download] = await Promise.all([page.waitForEvent('download'), page.locator('#modal-footer [type="submit"]').click()]);
      assert.equal(download.suggestedFilename(), 'splyto-user-12-2026-12-06.json');
      const saved = JSON.parse(fs.readFileSync(await download.path(), 'utf8'));
      assert.equal(saved.account.nickname, hostile);
      assert.deepEqual(requests.find(r => r.action === 'admin_panel_user_data_export').body, { user_id: 12, reason: 'Request by email on 6 Dec' });
      await page.waitForFunction(() => [...document.querySelectorAll('.toast')].some(t => t.textContent.includes('incomplete: notifications (newest 5000)')));
      await page.goBack();
      await page.locator('#user-results .user-card').first().waitFor();
      assert.equal(await page.evaluate(() => location.hash), '#/users');

      // Top-bar search (desktop): text searches the list, a number opens that user.
      if (width >= 769) {
        await page.fill('#global-search-input', 'anna');
        await page.press('#global-search-input', 'Enter');
        await page.waitForFunction(() => location.hash === '#/users?q=anna');
        await page.locator('#user-results .cl-item, #user-results .user-card').first().waitFor();
        assert.equal(await page.inputValue('#user-search-inp'), 'anna');
        assert.ok(requests.some(r => r.action === 'admin_panel_user_search' && r.query.q === 'anna'));
        await page.fill('#global-search-input', '#12');
        await page.press('#global-search-input', 'Enter');
        await page.locator('.user-page-head').waitFor();
        assert.equal(await page.evaluate(() => location.hash), '#/users/12');
      }

      // System health: states are labelled, not colour only.
      await page.evaluate(() => admin.navigate('system'));
      await page.locator('.cl-item').first().waitFor();
      const systemText = await page.locator('#page-content').textContent();
      for (const label of ['Failed', 'OK', 'No data yet', '1 need attention', '90%', 'abc1234',
        'Security limits', 'Not working', 'Missing: upload_daily_usage']) {
        assert.ok(systemText.includes(label), label);
      }
      assert.ok(await noOverflow(page));

      // Feature flags: mode is labelled, other modes are offered, allowed accounts listed.
      await page.evaluate(() => admin.navigate('features'));
      await page.locator('.feature-card').first().waitFor();
      const featuresText = await page.locator('#page-content').textContent();
      for (const label of ['AI receipt reading', 'Allowed accounts only', 'Off for everyone', 'Everyone',
        'Allowed accounts (1)', 'owner@example.invalid', 'Budget today', 'Scans today', '3 · 1 failed',
        'gpt-5.4-mini-2026-03-17', 'Recent AI scans', 'Year summary', 'Never changed', 'Allowed accounts (0)',
        '20 a day, 200 a month per account', 'Scans · last 7 days', '4 failed (10%)', '$0.54', '$0.0135 a scan on average',
        '4.2 s', 'Failures by error · last 7 days', 'provider_incomplete', 'Most scans this month', '170 / 200', 'account #11', 'Feature flags (2)', 'Allowed accounts only: 1 · Off for everyone: 1']) {
        assert.ok(featuresText.includes(label), label);
      }
      // Every flag comes before the AI usage and is on screen without scrolling.
      const flagCards = page.locator('.feature-grid .feature-card');
      assert.deepEqual(await flagCards.evaluateAll(cards => cards.map(c => c.dataset.feature)), ['receipt_ai', 'year_summary']);
      assert.ok(await page.evaluate(() => {
        const usage = document.querySelector('.feature-usage-section[data-feature="receipt_ai"]');
        return [...document.querySelectorAll('.feature-card')].every(card =>
          card.compareDocumentPosition(usage) & Node.DOCUMENT_POSITION_FOLLOWING);
      }));
      const yearCard = await page.locator('.feature-card[data-feature="year_summary"]').boundingBox();
      assert.ok(yearCard.y + yearCard.height <= 900, `year summary card ends at ${yearCard.y + yearCard.height}px`);
      // Two flags need no filter.
      assert.equal(await page.locator('#feature-filter-text').count(), 0);
      // The current mode is pressed; the other two are offered.
      const aiSwitch = page.locator('.feature-card[data-feature="receipt_ai"] .mode-switch button');
      assert.deepEqual(await aiSwitch.evaluateAll(b => b.map(x => [x.textContent, x.getAttribute('aria-pressed'), x.dataset.action || ''])),
        [['Off', 'false', 'setFeatureMode'], ['Allowed accounts', 'true', ''], ['Everyone', 'false', 'setFeatureMode']]);
      // Allowed accounts are folded until asked for; the 5 newest scans show, the other 15 are folded.
      const grantsToggle = page.locator('.feature-card[data-feature="receipt_ai"] .grants-toggle');
      assert.equal(await page.locator('#grants-receipt_ai').isVisible(), false);
      await grantsToggle.click();
      assert.equal(await grantsToggle.getAttribute('aria-expanded'), 'true');
      assert.equal(await page.locator('#grants-receipt_ai').isVisible(), true);
      await grantsToggle.click();
      assert.equal(await page.locator('#grants-receipt_ai').isVisible(), false);
      const scans = page.locator('.recent-scans');
      assert.equal(await scans.locator('.cl-item:visible').count(), 5);
      await scans.getByText('Show 15 older scans', { exact: true }).click();
      assert.equal(await scans.locator('.cl-item:visible').count(), 20);
      // The busiest account is amber near its monthly limit; its name opens the user page.
      const busiest = page.locator('.top-scanners .cl-item').first();
      assert.equal(await busiest.locator('.badge').getAttribute('class'), 'badge badge-amber');
      await busiest.locator('.link-btn').click();
      await page.waitForFunction(() => location.hash === '#/users/12');
      assert.ok(await noOverflow(page));

      // Security overview.
      await page.evaluate(() => admin.navigate('security'));
      await page.locator('table').first().waitFor();
      const securityText = await page.locator('#page-content').textContent();
      assert.ok(securityText.includes('Wrong password'));
      assert.ok(securityText.includes('login_ip'));
      assert.ok(await noOverflow(page));

      assert.equal(await page.evaluate(() => window.xss), undefined);
      assert.equal(await page.locator('#page-content img, #modal-body img').count(), 0);
      assert.deepEqual(errors, []);
    } finally {
      await browser.close();
    }
  });
}
