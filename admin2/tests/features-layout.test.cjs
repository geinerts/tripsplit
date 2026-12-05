// Run: node --test admin2/tests/features-layout.test.cjs
// Requires Playwright and Chrome (or PLAYWRIGHT_CHANNEL). The API is mocked.
// The Features page must stay easy to scan as flags and scans grow.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { exposeAdmin, fulfillAdmin } = require('./admin-page.cjs');
const { chromium } = require('playwright');

const hostile = '<img src=x onerror=window.xss=1>';
const modes = ['everyone', 'allowlist', 'off'];
const flags = Array.from({ length: 12 }, (_, i) => ({ key: `flag_${i}`, label: i === 7 ? 'Year summary' : `Flag ${i} ${hostile}`,
  description: i === 7 ? 'The year in travel card on Home.' : hostile, mode: modes[i % 3], updated_at: null, updated_by: null }));

for (const width of [1440, 390]) {
  test(`Features page with 12 flags at ${width}px`, async () => {
    const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
    try {
      const page = await browser.newPage({ viewport: { width, height: 900 } });
      const errors = [];
      page.on('pageerror', error => errors.push(error.message));
      await page.route('**/*', async route => {
        const url = new URL(route.request().url());
        if (url.pathname === '/api/api.php') {
          const action = url.searchParams.get('action');
          if (action === 'admin_panel_session_check') return route.fulfill({ json: { authenticated: false } });
          if (action === 'admin_panel_features') return route.fulfill({ json: { ok: true, flags, grants: [], receipt_ai_usage: null } });
          return route.fulfill({ json: { ok: true, log: [], events: [] } });
        }
        return fulfillAdmin(route, url);
      });
      await page.goto('https://ops.splyto.test/admin2/');
      await exposeAdmin(page);
      await page.locator('#auth-screen.visible').waitFor();
      await page.evaluate(() => { admin.state.user = { id: 1, username: 'Test admin', role: 'superadmin' }; admin.showApp(); admin.navigate('features'); });
      const cards = page.locator('.feature-grid .feature-card');
      await cards.first().waitFor();
      assert.equal(await cards.count(), 12);
      const header = await page.locator('.section-header').first().textContent();
      assert.ok(header.includes('Feature flags (12)'), header);
      assert.ok(header.includes('Everyone: 4 · Allowed accounts only: 4 · Off for everyone: 4'), header);
      // No usage section without a flag that has usage.
      assert.equal(await page.locator('.feature-usage-section').count(), 0);

      // Filter by text, by mode, and both; no match shows a note.
      const text = page.locator('#feature-filter-text');
      await text.fill('year');
      assert.equal(await cards.locator('visible=true').count(), 1);
      assert.equal(await page.locator('.feature-card[data-feature="flag_7"]').isVisible(), true);
      await text.fill('');
      await page.selectOption('#feature-filter-mode', 'off');
      assert.equal(await cards.locator('visible=true').count(), 4);
      await text.fill('nothing like this');
      assert.equal(await cards.locator('visible=true').count(), 0);
      assert.equal(await page.locator('#feature-filter-empty').isVisible(), true);

      // The filter survives a reload of the view (after a change, the page re-renders).
      await page.evaluate(() => admin.navigate('features'));
      await cards.first().waitFor({ state: 'attached' });
      assert.equal(await text.inputValue(), 'nothing like this');
      assert.equal(await page.locator('#feature-filter-mode').inputValue(), 'off');
      assert.equal(await cards.locator('visible=true').count(), 0);
      await text.fill('');
      await page.selectOption('#feature-filter-mode', '');
      assert.equal(await cards.locator('visible=true').count(), 12);

      assert.equal(await page.evaluate(() => document.documentElement.scrollWidth > innerWidth), false);
      assert.equal(await page.evaluate(() => window.xss), undefined);
      assert.equal(await page.locator('#page-content img').count(), 0);
      assert.deepEqual(errors, []);
    } finally { await browser.close(); }
  });
}
