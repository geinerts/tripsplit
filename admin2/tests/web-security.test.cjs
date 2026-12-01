// Run: node --test admin2/tests/web-security.test.cjs
// Requires PHP CLI, plus Playwright and Chrome (or PLAYWRIGHT_CHANNEL) for the browser test.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { adminSources, exposeAdmin, fulfillAdmin } = require('./admin-page.cjs');
const vm = require('node:vm');
const { execFileSync } = require('node:child_process');
const root = path.resolve(__dirname, '../..');

function landing(file, query, platform = 'ios', renderedHtml) {
  const html = renderedHtml ?? fs.readFileSync(path.join(root, file), 'utf8');
  const elements = new Map();
  const listeners = {};
  const timers = new Map();
  const navigations = [];
  let timerId = 0;
  const element = id => {
    if (!elements.has(id)) elements.set(id, { addEventListener(type, fn) { this[type] = fn; } });
    return elements.get(id);
  };
  const document = {
    hidden: false, getElementById: element, querySelector: element,
    addEventListener(type, fn) { listeners[type] = fn; },
  };
  const window = {
    location: { search: query, set href(value) { navigations.push(value); } },
    setTimeout(fn) { timers.set(++timerId, fn); return timerId; },
    clearTimeout(id) { timers.delete(id); },
    addEventListener(type, fn) { listeners[type] = fn; },
  };
  vm.runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1], {
    window, document,
    navigator: { userAgent: { ios: 'iPhone', android: 'Android', desktop: 'Macintosh' }[platform] },
    URLSearchParams, encodeURIComponent,
  });
  return {
    html, document, listeners, timers, navigations, link: element('openAppLink'),
    tick() {
      const next = timers.entries().next().value;
      if (next) { timers.delete(next[0]); next[1](); }
    },
  };
}

function renderPhpScript(file, value, valid = true) {
  const source = fs.readFileSync(path.join(root, file), 'utf8');
  const script = source.match(/<script>[\s\S]*?<\/script>/)[0];
  // Render the real template's script with fixture variables only: no config, secrets, or DB.
  return execFileSync(process.env.PHP_BINARY || 'php', ['-n', '-r', `
    $fixture = json_decode(stream_get_contents(STDIN), true, 512, JSON_THROW_ON_ERROR);
    $appQuery = $fixture['value'];
    $inviteForApp = $fixture['value'];
    $hasInvite = $fixture['valid'];
    $isValid = $fixture['valid'];
    eval('?>' . $fixture['script']);
  `], { input: JSON.stringify({ script, value, valid }), encoding: 'utf8' });
}

const PLAY = 'https://play.google.com/store/apps/details?id=com.tripsplit.app.tripsplit';
const sample = file => (file === 'friend.php' ? 'code=ABCDEFGHIJKLMNOPQRSTUVWX' : 'trip-abcdefghij');
const appPath = (file, value) => (file === 'friend.php'
  ? `/friend?${value}` : `/invite?invite=${encodeURIComponent(value)}`);

for (const file of ['friend.php', 'invite.php']) {
  test(`${file}: no link, no open button, nothing navigates`, () => {
    for (const platform of ['ios', 'android']) {
      const page = landing(file, '', platform, renderPhpScript(file, ''));
      assert.equal(page.link.hidden, undefined);
      assert.equal(page.link.href, undefined);
      assert.deepEqual(page.navigations, []);
    }
  });

  test(`${file}: PHP JSON cannot terminate the script element`, () => {
    const payload = '</script><script>window.xss=1</script>\"&\'';
    const rendered = renderPhpScript(file, payload);
    assert.equal((rendered.match(/<\/script>/gi) || []).length, 1);
    assert.equal((rendered.match(/<script>/gi) || []).length, 1);
    const page = landing(file, '', 'ios', rendered);
    assert.equal(page.link.href, `https://www.splyto.eu${appPath(file, payload)}`);
  });

  test(`${file}: iOS opens the app through a verified www link`, () => {
    const page = landing(file, '', 'ios', renderPhpScript(file, sample(file)));
    assert.equal(page.link.hidden, false);
    assert.equal(page.link.href, `https://www.splyto.eu${appPath(file, sample(file))}`);
    assert.deepEqual(page.navigations, []);
  });

  test(`${file}: Android names the app package and falls back to Play`, () => {
    const page = landing(file, '', 'android', renderPhpScript(file, sample(file)));
    assert.equal(page.link.hidden, false);
    assert.equal(page.link.href, `intent://splyto.eu${appPath(file, sample(file))}`
      + `#Intent;scheme=https;package=com.tripsplit.app.tripsplit;S.browser_fallback_url=${encodeURIComponent(PLAY)};end`);
  });

  test(`${file}: a computer gets no open button`, () => {
    const page = landing(file, '', 'desktop', renderPhpScript(file, sample(file)));
    assert.equal(page.link.hidden, undefined);
    assert.equal(page.link.href, undefined);
  });

  test(`${file}: never hands a link to a custom URL scheme`, () => {
    const source = fs.readFileSync(path.join(root, file), 'utf8');
    assert.doesNotMatch(source, /splyto:\/\/|tripsplit:\/\/|scheme=splyto|scheme=tripsplit/);
  });
}

test('invite.php: an invalid invite shows no open button', () => {
  const page = landing('invite.php', '', 'ios', renderPhpScript('invite.php', 'invalid-invite', false));
  assert.equal(page.link.hidden, undefined);
  assert.equal(page.link.href, undefined);
});

test('admin actions render and operate under CSP without executing untrusted data', async () => {
  const { chromium } = require('playwright');
  const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
  try {
    const page = await browser.newPage();
    const errors = [];
    const violations = [];
    const requests = [];
    const name = `O'Brien');window.xss=1;//\" <img src=x onerror=window.xss=2> &quot;`;
    const target = '<img src=x onerror=window.xss=3>';
    const user = { id: 42, nickname: name, username: name, email: 'fixture@example.test',
      role: 'support', is_active: 1, account_status: 'active', created_at: '2026-01-01 00:00:00' };
    page.on('pageerror', error => errors.push(error.message));
    page.on('console', message => {
      if (/Executing inline|Refused to (execute|apply|load)/.test(message.text())) violations.push(message.text());
    });
    await page.route('**/*', async route => {
      const url = new URL(route.request().url());
      if (url.pathname === '/api/api.php') {
        const action = url.searchParams.get('action');
        requests.push({ action, body: route.request().postDataJSON(), offset: url.searchParams.get('offset') });
        const responses = {
          admin_panel_session_check: { authenticated: false },
          admin_panel_user_search: { ok: true, users: [user], total: 41 },
          admin_panel_user_detail: { ok: true, user, trips: [], unread_notifs: 0 },
          admin_panel_admin_users: { ok: true, users: [user] },
          admin_panel_active_sessions: { ok: true, sessions: [{ session_id: name, username: name }] },
          admin_panel_audit_log: { ok: true, log: [{ action: 'session.revoke', target_type: 'session', target_id: target }], total: 1 },
          admin_panel_app_events: { ok: true, events: [{ event_type: 'trip.update', entity_type: 'trip', entity_id: target }], total: 1 },
        };
        return route.fulfill({ json: responses[action] || { ok: true } });
      }
      return fulfillAdmin(route, url);
    });
    await page.goto('http://splyto.test/admin2/');
    await exposeAdmin(page);
    await page.locator('#auth-screen.visible').waitFor();
    await page.evaluate(() => { admin.state.user = { id: 1, username: 'Test', role: 'superadmin' }; admin.showApp(); admin.navigate('users'); });
    await page.locator('#user-search-btn').click();
    await page.locator('[data-action="suspendUser"]').waitFor();
    assert.equal(await page.locator('.cl-title').textContent(), name);
    assert.equal(await page.locator('#page-content img, #page-content [onclick]').count(), 0);
    // Reasons are asked in the panel's own modal; the hostile name stays text.
    await page.locator('[data-action="suspendUser"]').click();
    await page.locator('#ask-input').waitFor();
    assert.equal(await page.locator('#modal-title').textContent(), `Suspend ${name}?`);
    await page.locator('#ask-input').fill('Regression test');
    await page.locator('#modal-footer [type="submit"]').click();
    await page.waitForFunction(() => document.querySelector('.toast.success'));
    assert.deepEqual(requests.find(r => r.action === 'admin_panel_user_suspend').body,
      { user_id: 42, reason: 'Regression test' });
    await page.locator('[data-action="userSearch"]').click();
    await page.waitForFunction(() => document.querySelector('.pagination')?.textContent.includes('Showing 41'));
    assert.ok(requests.some(r => r.action === 'admin_panel_user_search' && r.offset === '40'));
    await page.locator('[data-action="openUserDetail"]').click();
    await page.locator('#page-content [data-action="deleteUser"]').waitFor();
    assert.equal(await page.locator('.user-page-name').textContent(), name);
    await page.locator('.back-link').click();
    await page.locator('#user-results').waitFor();
    // A crafted address cannot inject markup or open an unregistered view.
    await page.evaluate(() => { location.hash = '#/<img src=x onerror=window.xss=4>'; });
    await page.evaluate(() => { location.hash = '#/users/%3Cimg%20src%3Dx%20onerror%3Dwindow.xss%3D5%3E'; });
    await page.locator('.user-page-head').waitFor();
    await page.evaluate(() => admin.navigate('admin-users'));
    await page.locator('[data-action="editAdminUser"]').click();
    assert.equal(await page.locator('#modal-title').textContent(), 'Edit: ' + name);
    await page.locator('[data-action="saveAdminUser"]').click();
    await page.locator('#modal-backdrop').waitFor({ state: 'hidden' });
    assert.equal(requests.find(r => r.action === 'admin_panel_update_admin_user').body.id, 42);
    await page.evaluate(() => admin.navigate('sessions'));
    await page.locator('[data-action="revokeSession"]').click();
    await page.locator('#modal-footer [type="submit"]').click();
    await page.waitForFunction(() => [...document.querySelectorAll('.toast')].some(el => el.textContent === 'Session revoked'));
    assert.equal(requests.find(r => r.action === 'admin_panel_revoke_session').body.session_id, name);
    for (const view of ['audit-log', 'app-events']) {
      await page.evaluate(view => admin.navigate(view), view);
      await page.locator('.cl-meta').waitFor();
      assert.ok((await page.locator('.cl-meta').textContent()).includes(target));
      assert.equal(await page.locator('#page-content img').count(), 0);
    }
    assert.equal(await page.evaluate(() => window.xss), undefined);
    assert.deepEqual(errors, []);
    assert.deepEqual(violations, []);
    for (const rejectOld of [false, true]) {
      await page.evaluate(async rejectOld => {
        let settleOld;
        admin.registerView('slow-regression', {
          title: 'Slow',
          render: () => new Promise((resolve, reject) => {
            settleOld = () => rejectOld ? reject(new Error('Old failure')) : resolve(admin.html`Old content`);
          }),
          init: () => { window.staleViewInitialized = true; },
        });
        admin.registerView('latest-regression', { title: 'Latest', render: () => admin.html`<div id="latest-view">Latest</div>` });
        const oldNavigation = admin.navigate('slow-regression');
        await Promise.resolve();
        await admin.navigate('latest-regression');
        settleOld();
        await oldNavigation;
      }, rejectOld);
      assert.equal(await page.locator('#latest-view').textContent(), 'Latest');
      assert.equal(await page.evaluate(() => window.staleViewInitialized), undefined);
    }
    for (const file of adminSources()) {
      const source = fs.readFileSync(file, 'utf8');
      assert.doesNotMatch(source, /\bon\w+\s*=/i, file);
      // Markup reaches the DOM only through html`` (js/core/html.js) and never carries inline styles.
      if (!file.endsWith(path.join('core', 'html.js'))) assert.doesNotMatch(source, /innerHTML|outerHTML|insertAdjacentHTML|document\.write/, file);
      assert.doesNotMatch(source, /style="/, file);
    }
  } finally {
    await browser.close();
  }
});
