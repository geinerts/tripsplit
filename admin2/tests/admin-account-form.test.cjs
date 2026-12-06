// Run: node --test admin2/tests/admin-account-form.test.cjs
// Requires Playwright and Chrome (or PLAYWRIGHT_CHANNEL). The API is mocked.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { exposeAdmin, fulfillAdmin } = require('./admin-page.cjs');

const hostile = '<img src=x onerror=window.xss=1>';
const admins = [
  { id: 1, username: 'owner', full_name: null, email: 'owner@example.test', role: 'superadmin', is_active: 1,
    totp_enabled: 1, last_login_at: '2026-12-06 08:00:00', active_sessions: 1 },
  { id: 2, username: 'anna.b', full_name: `Anna ${hostile}`, email: 'anna@example.test', role: 'support', is_active: 1,
    totp_enabled: 0, last_login_at: null, active_sessions: 0 },
];

async function openPanel(browser, createResponse) {
  const page = await browser.newPage({ viewport: { width: 1100, height: 900 } });
  const errors = [];
  const posts = [];
  page.on('pageerror', error => errors.push(error.message));
  await page.route('**/*', async route => {
    const url = new URL(route.request().url());
    if (url.pathname === '/api/api.php') {
      const action = url.searchParams.get('action');
      if (route.request().method() === 'POST') posts.push({ action, body: route.request().postDataJSON() });
      const responses = {
        admin_panel_session_check: { ok: true, authenticated: true, full_auth: true,
          user: { id: 1, username: 'owner', role: 'superadmin', totp_enabled: true } },
        admin_panel_admin_users: { ok: true, users: admins },
        admin_panel_create_admin_user: createResponse,
        admin_panel_update_admin_user: { ok: true },
      };
      return route.fulfill({ json: responses[action] ?? { ok: true } });
    }
    return fulfillAdmin(route, url);
  });
  await page.goto('http://splyto.test/admin2/');
  await exposeAdmin(page);
  await page.locator('#app').waitFor();
  await page.evaluate(() => admin.navigate('admin-users'));
  await page.locator('table.ctable').waitFor();
  return { page, errors, posts };
}

const checkStates = page => page.locator('#af-checks li').evaluateAll(items =>
  Object.fromEntries(items.map(li => [li.dataset.check, li.className])));

test('Add admin form: rules, repeat, generate and inline server error', async () => {
  const { chromium } = require('playwright');
  const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
  try {
    const { page, errors, posts } = await openPanel(browser, { ok: false, error: 'Username or email already exists.' });

    // The list shows the full name (escaped) with the username, or the username alone.
    assert.equal(await page.locator('tbody tr').nth(1).locator('.cl-title').textContent(), `Anna ${hostile}`);
    assert.equal(await page.locator('tbody tr').first().locator('.cl-title').textContent(), 'owner');

    await page.getByRole('button', { name: '+ Add admin' }).click();
    await page.locator('#admin-form').waitFor();
    assert.equal(await page.locator('#modal-title').textContent(), 'Add admin');
    assert.equal(await page.evaluate(() => document.activeElement.id), 'af-name');

    // Submitting empty marks the profile fields and sends nothing.
    await page.locator('#modal-footer [type="submit"]').click();
    assert.equal(await page.locator('#af-name').getAttribute('aria-invalid'), 'true');
    assert.equal(await page.locator('#af-name-error').isVisible(), true);
    assert.equal(posts.length, 0);

    await page.fill('#af-name', 'Kārlis Ozols');
    await page.fill('#af-username', 'Karlis.O');
    assert.equal(await page.inputValue('#af-username'), 'karlis.o', 'username is lower-cased while typing');
    await page.fill('#af-email', 'karlis@example.test');
    await page.selectOption('#af-role', 'ops');
    assert.match(await page.locator('#af-role-help').textContent(), /push/);

    // Live checklist.
    await page.fill('#af-password', 'Password123!');
    let states = await checkStates(page);
    assert.equal(states.length, 'ok');
    assert.equal(states.common, 'bad');
    assert.equal(states.match, 'bad');
    await page.fill('#af-password', 'karlis-blue-ferry');
    states = await checkStates(page);
    assert.equal(states.personal, 'bad');
    await page.fill('#af-password', 'blue cactus ferry window');
    await page.fill('#af-repeat', 'blue cactus ferry windo');
    states = await checkStates(page);
    assert.deepEqual([states.length, states.personal, states.common, states.match], ['ok', 'ok', 'ok', 'bad']);
    await page.locator('#modal-footer [type="submit"]').click();
    assert.match(await page.locator('#af-error').textContent(), /does not meet every rule/);
    assert.equal(posts.length, 0);

    // Show reveals both fields; Generate fills both with a matching password.
    await page.click('#af-show');
    assert.equal(await page.locator('#af-repeat').getAttribute('type'), 'text');
    assert.equal(await page.locator('#af-show').getAttribute('aria-pressed'), 'true');
    await page.click('#af-show');
    assert.equal(await page.locator('#af-password').getAttribute('type'), 'password');
    await page.click('#af-generate');
    const generated = await page.inputValue('#af-password');
    assert.match(generated, /^[a-zA-Z2-9]{5}(-[a-zA-Z2-9]{5}){3}$/);
    assert.equal(await page.inputValue('#af-repeat'), generated);
    states = await checkStates(page);
    assert.deepEqual(Object.values(states), ['ok', 'ok', 'ok', 'ok']);

    // Enter submits; a server error stays in the form.
    await page.press('#af-repeat', 'Enter');
    await page.waitForFunction(() => !document.getElementById('af-error').hidden
      && document.getElementById('af-error').textContent.includes('already exists'));
    assert.equal(posts.length, 1);
    assert.deepEqual(posts[0], { action: 'admin_panel_create_admin_user', body: {
      full_name: 'Kārlis Ozols', username: 'karlis.o', email: 'karlis@example.test', password: generated, role: 'ops' } });
    assert.equal(await page.locator('#modal-backdrop').evaluate(el => el.classList.contains('open')), true);
    assert.deepEqual(errors, []);
    assert.equal(await page.evaluate(() => window.xss), undefined);
  } finally {
    await browser.close();
  }
});

test('Edit admin: name, email, optional new password and 2FA reset', async () => {
  const { chromium } = require('playwright');
  const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
  try {
    const { page, errors, posts } = await openPanel(browser, { ok: true, id: 3 });
    await page.locator('tbody tr').nth(1).getByRole('button', { name: 'Edit' }).click();
    await page.locator('#admin-form').waitFor();
    assert.equal(await page.inputValue('#af-name'), `Anna ${hostile}`);
    assert.equal(await page.inputValue('#af-role'), 'support');
    assert.equal(await page.locator('#af-checks').isHidden(), true, 'no checklist until a new password is typed');

    // Only the role changes: no name or password in the request.
    await page.selectOption('#af-role', 'ops');
    await page.locator('#modal-footer [type="submit"]').click();
    await page.waitForFunction(() => !document.getElementById('modal-backdrop').classList.contains('open'));
    assert.deepEqual(posts.at(-1), { action: 'admin_panel_update_admin_user', body: { id: 2, role: 'ops', is_active: 1 } });

    await page.locator('table.ctable').waitFor();
    await page.locator('tbody tr').nth(1).getByRole('button', { name: 'Edit' }).click();
    await page.locator('#admin-form').waitFor();
    assert.equal(await page.inputValue('#af-email'), 'anna@example.test');
    await page.fill('#af-email', 'not-an-email');
    await page.locator('#modal-footer [type="submit"]').click();
    assert.equal(await page.locator('#af-email').getAttribute('aria-invalid'), 'true');
    await page.fill('#af-email', 'anna.berzina@example.test');
    assert.equal(await page.locator('#af-email').getAttribute('aria-invalid'), null);
    await page.fill('#af-name', 'Anna Bērziņa');
    await page.fill('#af-password', 'Berzina-green-harbour');
    assert.equal((await checkStates(page)).personal, 'bad', 'the new email counts as personal data');
    await page.fill('#af-password', 'anna-green-harbour');
    assert.equal(await page.locator('#af-checks').isVisible(), true);
    assert.equal((await checkStates(page)).personal, 'bad', 'the username counts as personal data');
    await page.fill('#af-password', 'green harbour lantern');
    await page.fill('#af-repeat', 'green harbour lantern');
    await page.check('#af-reset-2fa');
    await page.locator('#modal-footer [type="submit"]').click();
    await page.waitForFunction(() => !document.getElementById('modal-backdrop').classList.contains('open'));
    assert.deepEqual(posts.at(-1), { action: 'admin_panel_update_admin_user', body: {
      id: 2, role: 'support', is_active: 1, full_name: 'Anna Bērziņa', email: 'anna.berzina@example.test',
      password: 'green harbour lantern', reset_totp: true } });

    // Your own row has no 2FA reset.
    await page.locator('table.ctable').waitFor();
    await page.locator('tbody tr').first().getByRole('button', { name: 'Edit' }).click();
    await page.locator('#admin-form').waitFor();
    assert.equal(await page.locator('#af-reset-2fa').count(), 0);
    assert.deepEqual(errors, []);
  } finally {
    await browser.close();
  }
});
