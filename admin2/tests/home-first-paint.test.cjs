// Run: node --test admin2/tests/home-first-paint.test.cjs
// Requires Playwright and Chrome (or PLAYWRIGHT_CHANNEL).
// The home page must be drawn in its final layout from the first paint: the deferred
// story.js only brings the phone to life, it must not move what is already on screen.
// story.js is held back here, as on a slow connection, and the page is compared
// before and after it runs.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { chromium } = require('playwright');

const ROOT = path.resolve(__dirname, '..', '..');
const TYPES = {
  '.html': 'text/html', '.js': 'text/javascript', '.css': 'text/css', '.svg': 'image/svg+xml',
  '.webp': 'image/webp', '.png': 'image/png', '.jpg': 'image/jpeg', '.ico': 'image/x-icon',
};

// Serves index.html and /site/ from the repository; nothing else.
function serveSite(route, url, hold) {
  const relative = url.pathname === '/' ? 'index.html' : decodeURIComponent(url.pathname.slice(1));
  const file = path.resolve(ROOT, relative);
  const inside = relative === 'index.html' || file.startsWith(path.join(ROOT, 'site') + path.sep);
  if (!inside || !fs.existsSync(file) || !fs.statSync(file).isFile()) return route.abort();
  const send = () => route.fulfill({ body: fs.readFileSync(file), contentType: TYPES[path.extname(file)] || 'application/octet-stream' });
  return hold && url.pathname === '/site/js/story.js' ? hold.then(send) : send();
}

// What a visitor sees at the top of the page.
function snapshot() {
  const phones = [...document.querySelectorAll('.hero__phone .phone, .story__phone')]
    .filter(el => getComputedStyle(el).visibility === 'visible');
  const box = el => { const r = el.getBoundingClientRect(); return { x: r.left, y: r.top, w: r.width, h: r.height }; };
  return {
    phones: phones.length,
    phone: phones[0] ? box(phones[0]) : null,
    transform: phones[0] ? getComputedStyle(phones[0]).transform : null,
    title: box(document.querySelector('.hero h1')),
    stores: box(document.querySelector('.hero .stores')),
    heroRibbons: getComputedStyle(document.querySelector('.hero > .ribbons')).display,
    background: getComputedStyle(document.querySelector('.story')).backgroundImage,
    pageWidth: document.documentElement.scrollWidth,
  };
}

function near(actual, expected, label) {
  for (const key of ['x', 'y', 'w', 'h']) {
    assert.ok(Math.abs(actual[key] - expected[key]) <= 1, `${label} ${key}: ${actual[key]} before, ${expected[key]} after`);
  }
}

const frames = page => page.evaluate(() => new Promise(done => requestAnimationFrame(() => requestAnimationFrame(done))));

for (const [width, height] of [[1440, 900], [1280, 720], [390, 844], [375, 667]]) {
  test(`home page keeps its first paint when story.js runs, at ${width}x${height}`, async () => {
    const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
    try {
      const page = await browser.newPage({ viewport: { width, height } });
      const errors = [];
      page.on('pageerror', error => errors.push(error.message));
      let release;
      const hold = new Promise(resolve => { release = resolve; });
      await page.route('**/*', route => serveSite(route, new URL(route.request().url()), hold));
      // Deferred scripts hold back DOMContentLoaded, so wait for the page itself.
      page.goto('https://splyto.test/').catch(() => {});
      await page.waitForFunction(() => {
        const shot = document.querySelector('.hero__phone .screen-shot');
        return shot && shot.complete && document.styleSheets.length >= 5 && document.querySelector('.site-footer, footer');
      });
      // Let the hero text finish rising in.
      await page.waitForFunction(() => document.getAnimations().every(a => a.playState !== 'running'));
      await frames(page);
      const before = await page.evaluate(snapshot);

      // The moment story.js takes over: still in the task that set the story up, before
      // anything can be painted.
      await page.evaluate(`(() => {
        const story = document.querySelector('.story');
        new MutationObserver((_, observer) => {
          if (!story.classList.contains('story--ready')) return;
          observer.disconnect();
          window.takeOver = (${snapshot})();
        }).observe(story, { attributes: true, attributeFilter: ['class'] });
      })()`);
      release();
      await page.waitForLoadState('load');
      await page.waitForFunction(() => window.takeOver);
      const after = await page.evaluate(() => window.takeOver);

      assert.deepEqual(errors, []);
      assert.equal(before.phones, 1, 'one phone before story.js');
      assert.equal(after.phones, 1, 'one phone after story.js');
      assert.equal(before.transform, 'none', 'the phone is upright from the start');
      near(before.phone, after.phone, 'phone');
      near(before.title, after.title, 'title');
      near(before.stores, after.stores, 'store badges');
      assert.equal(before.heroRibbons, after.heroRibbons, 'hero ribbons');
      assert.equal(before.background, after.background, 'story background');
      assert.ok(before.pageWidth <= width, `no sideways scroll before story.js (${before.pageWidth}px)`);
      assert.ok(after.pageWidth <= width, `no sideways scroll after story.js (${after.pageWidth}px)`);
    } finally {
      await browser.close();
    }
  });
}

test('home page falls back to the plain layout if story.js never runs', async () => {
  const browser = await chromium.launch({ headless: true, channel: process.env.PLAYWRIGHT_CHANNEL || 'chrome' });
  try {
    const page = await browser.newPage({ viewport: { width: 1440, height: 900 } });
    await page.route('**/*', route => {
      const url = new URL(route.request().url());
      return url.pathname === '/site/js/story.js' ? route.abort() : serveSite(route, url);
    });
    await page.goto('https://splyto.test/');
    await page.waitForLoadState('load');
    assert.equal(await page.evaluate(() => document.documentElement.classList.contains('story-on')), false);
    const phone = await page.evaluate(() => getComputedStyle(document.querySelector('.hero__phone .phone')).visibility);
    assert.equal(phone, 'visible');
    const wrap = await page.evaluate(() => getComputedStyle(document.querySelector('.feature > .wrap')).display);
    assert.notEqual(wrap, 'none');
  } finally {
    await browser.close();
  }
});

test('index.html sets the layout class before the stylesheets, from a file', () => {
  const index = fs.readFileSync(path.join(ROOT, 'index.html'), 'utf8');
  const head = index.slice(0, index.indexOf('</head>'));
  const boot = head.indexOf('<script src="/site/js/boot.js?v=');
  assert.ok(boot > 0, 'boot.js is in <head>');
  assert.ok(boot < head.indexOf('<link rel="stylesheet"'), 'boot.js comes before the stylesheets');
  assert.doesNotMatch(head.slice(boot, head.indexOf('>', boot)), /\b(defer|async)\b/, 'boot.js runs at once');
});
