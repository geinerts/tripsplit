// Feature flags (docs/api/feature-flags.md) and the receipt AI budget.
import { get, post } from '../core/api.js?v=33';
import { actionAttrs, html } from '../core/html.js?v=33';
import { navigate, registerActions, registerView } from '../core/router.js?v=33';
import { can, state } from '../core/state.js?v=33';
import { askInModal, clockTime, meter, relTime, secHead, toast } from '../core/ui.js?v=33';
import { openUserDetail } from './users.js?v=33';

const FEATURE_MODE_LABELS = { off: 'Off for everyone', allowlist: 'Allowed accounts only', everyone: 'Everyone' };
const FEATURE_MODE_BADGES = { off: 'badge-gray', allowlist: 'badge-amber', everyone: 'badge-green' };

export function userFeaturesHtml(features, u) {
  if (!features.length) return '';
  return features.map(f => {
    const status = f.effective ? html`<span class="badge badge-green">On now</span>`
      : f.granted ? html`<span class="badge badge-amber">Allowed · feature off</span>`
      : html`<span class="badge badge-gray">Not allowed</span>`;
    const button = can('superadmin')
      ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs('setUserFeature', u.id, f.key, !f.granted, u.nickname, f.label)}>${f.granted ? 'Remove access' : 'Allow'}</button>`
      : '';
    return html`<div class="detail-row"><span class="detail-label">${f.label}</span><span class="detail-value">${status} ${button}</span></div>`;
  });
}

async function setUserFeature(userId, key, enabled, name, label) {
  const reason = await askInModal({
    title: `${enabled ? 'Allow' : 'Remove'} ${label} for ${name}?`,
    confirmLabel: enabled ? 'Allow' : 'Remove access', danger: !enabled,
    message: enabled
      ? 'The account gets the feature while the feature is set to "Allowed accounts only" or "Everyone".'
      : 'The account loses the feature unless it is set to "Everyone".',
    input: { label: 'Reason', required: true } });
  if (!reason) return;
  const res = await post('admin_panel_user_feature_set', { user_id: userId, key, enabled, reason });
  if (!res.ok) { toast(res.error || 'Failed', 'error'); return; }
  toast(enabled ? `${label} allowed for ${name}` : `${label} removed for ${name}`, 'success');
  if (state.view === 'features') navigate('features'); else openUserDetail(userId);
}

async function setFeatureMode(key, mode, label) {
  const messages = {
    off: 'Emergency stop: nobody can use it, allowed accounts included. Their access is kept for later.',
    allowlist: 'Only the allowed accounts listed below can use it.',
    everyone: 'Every active account can use it. Limits and budget still apply.',
  };
  const reason = await askInModal({ title: `${label}: ${FEATURE_MODE_LABELS[mode]}?`,
    confirmLabel: mode === 'off' ? 'Turn off for everyone' : 'Change', danger: mode !== 'allowlist',
    message: messages[mode], input: { label: 'Reason', required: true } });
  if (!reason) return;
  const res = await post('admin_panel_feature_set_mode', { key, mode, reason });
  if (!res.ok) { toast(res.error || 'Failed', 'error'); return; }
  toast(`${label}: ${FEATURE_MODE_LABELS[mode]}`, 'success');
  navigate('features');
}

// Layout, built to grow: every flag first, one row each in a table-like list,
// so no switch sits below usage data; allowed accounts fold open under the row.
// Usage sections follow, one per flag that has one (FEATURE_USAGE), in flag
// order: the numbers panel on the left, the scan log on the right.
// From FILTER_FROM flags on, a filter by name and mode appears above the list.
const RECENT_SCANS_SHOWN = 5;
const FILTER_FROM = 6;
const filter = { text: '', mode: '' };
const MODE_SHORT = { off: 'Off', allowlist: 'Allowed accounts', everyone: 'Everyone' };

const FEATURE_USAGE = {
  receipt_ai: res => {
    const u = res.receipt_ai_usage;
    return {
      note: u ? [u.configured ? u.model : 'API key not set', u.quota ? `${u.quota.day} a day, ${u.quota.month} a month per account` : '']
        .filter(Boolean).join(' · ') : '',
      body: receiptAiUsageHtml(u),
    };
  },
};

function modeSummary(flags) {
  return ['everyone', 'allowlist', 'off'].map(m => [m, flags.filter(f => f.mode === m).length])
    .filter(([, n]) => n).map(([m, n]) => `${FEATURE_MODE_LABELS[m]}: ${n}`).join(' · ');
}

function applyFilter() {
  const text = filter.text.trim().toLowerCase();
  let shown = 0;
  document.querySelectorAll('.feature-grid .feature-card').forEach(card => {
    const match = (!filter.mode || card.dataset.mode === filter.mode)
      && (!text || card.dataset.search.includes(text));
    card.hidden = !match;
    if (match) shown += 1;
  });
  const none = document.getElementById('feature-filter-empty');
  if (none) none.hidden = shown > 0;
}

registerView('features', {
  title: 'Features',
  async render() {
    const res = await get('admin_panel_features');
    if (!res.ok) return html`<div class="empty-state">${res.error || 'Failed to load features.'}</div>`;
    const manage = can('superadmin');
    const flags = res.flags || [];
    const usage = flags.filter(f => FEATURE_USAGE[f.key]).map(f => ({ flag: f, ...FEATURE_USAGE[f.key](res) }));
    return html`
      <section class="sec" aria-labelledby="flags-title">
        <div class="section-header sec-head">
          <h2 id="flags-title">Feature flags (${flags.length})</h2>
          <span class="sec-meta">${modeSummary(flags)}</span>
        </div>
        ${flags.length >= FILTER_FROM ? html`
          <div class="toolbar feature-filter">
            <div class="toolbar-search">
              <input type="search" id="feature-filter-text" placeholder="Filter flags…" aria-label="Filter flags" value="${filter.text}"/>
            </div>
            <select class="form-input w-auto" id="feature-filter-mode" aria-label="Mode">
              <option value="">All modes</option>
              ${['everyone', 'allowlist', 'off'].map(m =>
                html`<option value="${m}" ${filter.mode === m ? 'selected' : ''}>${FEATURE_MODE_LABELS[m]}</option>`)}
            </select>
          </div>` : ''}
        ${flags.length ? html`<div class="panel feature-grid">
          <div class="flag-head" aria-hidden="true"><span>Feature</span><span>Who gets it</span><span>Allowed accounts</span><span>Changed</span></div>
          ${flags.map(f => featureCardHtml(f, (res.grants || []).filter(g => g.key === f.key), manage))}
          <div class="panel-empty" id="feature-filter-empty" hidden>No flags match the filter.</div>
        </div>` : html`<div class="empty-state">No feature flags.</div>`}
      </section>
      ${usage.map(u => html`
        <section class="sec feature-usage-section" data-feature="${u.flag.key}" aria-label="${u.flag.label} usage">
          ${secHead(`${u.flag.label} · usage`, u.note)}
          ${u.body}
        </section>`)}`;
  },
  init() {
    const text = document.getElementById('feature-filter-text');
    const mode = document.getElementById('feature-filter-mode');
    if (!text || !mode) return;
    text.addEventListener('input', () => { filter.text = text.value; applyFilter(); });
    mode.addEventListener('change', () => { filter.mode = mode.value; applyFilter(); });
    applyFilter();
  },
});

function modeSwitchHtml(f, manage) {
  if (!manage) {
    return html`<span class="badge ${FEATURE_MODE_BADGES[f.mode] || 'badge-gray'}">${FEATURE_MODE_LABELS[f.mode] || f.mode}</span>`;
  }
  return html`<div class="mode-switch" role="group" aria-label="Who gets ${f.label}">${['off', 'allowlist', 'everyone'].map(m => m === f.mode
    ? html`<button type="button" class="mode-${m}" aria-pressed="true" title="${FEATURE_MODE_LABELS[m]}">${MODE_SHORT[m]}</button>`
    : html`<button type="button" class="mode-${m}" aria-pressed="false" title="Switch to: ${FEATURE_MODE_LABELS[m]}" ${actionAttrs('setFeatureMode', f.key, m, f.label)}>${MODE_SHORT[m]}</button>`)}</div>`;
}

function toggleGrants(key) {
  const button = document.querySelector(`.feature-card[data-feature="${CSS.escape(key)}"] .grants-toggle`);
  const list = document.getElementById(button?.getAttribute('aria-controls') || '');
  if (!button || !list) return;
  const open = button.getAttribute('aria-expanded') !== 'true';
  button.setAttribute('aria-expanded', String(open));
  list.hidden = !open;
}

function featureCardHtml(f, grants, manage) {
  const rows = grants.length ? grants.map(g => html`
    <div class="panel-row">
      <div class="grow">
        <div>${accountLink(g.user_id, g.nickname)} <span class="muted mono">#${g.user_id}</span></div>
        <div class="row-sub">${g.email || '—'} · ${g.account_status} · allowed ${relTime(g.granted_at)}${g.granted_by ? ` by ${g.granted_by}` : ''}</div>
      </div>
      ${manage ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs('setUserFeature', g.user_id, f.key, false, g.nickname, f.label)}>Remove</button>` : ''}
    </div>`)
    : html`<div class="panel-empty">No accounts allowed yet. Open a user in Users and choose Allow.</div>`;
  const listId = `grants-${f.key}`;
  return html`
    <div class="feature-card" data-feature="${f.key}" data-mode="${f.mode}"
      data-search="${`${f.label} ${f.key} ${f.description || ''}`.toLowerCase()}">
      <div class="flag-name">
        <div class="flag-label">${f.label} <span class="flag-key">${f.key}</span></div>
        ${f.description ? html`<div class="feature-desc">${f.description}</div>` : ''}
      </div>
      <div class="flag-mode">${modeSwitchHtml(f, manage)}</div>
      <div class="flag-grants">
        <button type="button" class="link-btn grants-toggle" aria-expanded="false" aria-controls="${listId}"
          ${actionAttrs('toggleGrants', f.key)}>Allowed accounts (${grants.length})</button>
      </div>
      <div class="flag-changed">${f.updated_at ? html`${relTime(f.updated_at)}${f.updated_by ? html` · ${f.updated_by}` : ''}` : 'Never changed'}</div>
      <div class="feature-grants" id="${listId}" hidden>${rows}</div>
    </div>`;
}

function usd(micro) {
  return '$' + ((Number(micro) || 0) / 1e6).toFixed(micro && micro < 10000 ? 4 : 2);
}

function accountLink(userId, name) {
  return html`<button class="link-btn" ${actionAttrs('openUserDetail', userId)}>${name || `account #${userId}`}</button>`;
}

// A single scan costs about a cent, so whole cents would hide the difference.
function usd4(micro) {
  return '$' + ((Number(micro) || 0) / 1e6).toFixed(4);
}

function seconds(ms) {
  return ms === null || ms === undefined ? '—' : (ms / 1000).toFixed(1) + ' s';
}

function pctOf(used, limit) {
  return limit ? Math.round(used / limit * 100) : 0;
}

// Budget meters, today's and the last 7 days' scans. The 7-day rows are missing
// on a server from before 2026-12-05.
function receiptAiNumbersHtml(u) {
  const budgetRow = (label, b) => {
    const used = (b.spent_microusd || 0) + (b.reserved_microusd || 0);
    return html`<div class="meter-row"><span>Budget ${label}</span>${meter(pctOf(used, b.limit_microusd))}
      <span>${usd(b.spent_microusd)} of ${usd(b.limit_microusd)}${b.reserved_microusd ? ` · ${usd(b.reserved_microusd)} reserved` : ''}</span></div>`;
  };
  const w = u.last_7_days;
  const failPct = w?.scans ? Math.round(w.failed / w.scans * 100) : 0;
  return html`<div class="panel usage-numbers">
    <div class="panel-head">Budget and scans</div>
    ${budgetRow('this hour', u.budget.hour)}
    ${budgetRow('today', u.budget.day)}
    ${budgetRow('this month', u.budget.month)}
    <div class="meter-row"><span>Scans today</span>
      <span class="${u.failed_today ? 't-amber' : ''}">${u.scans_today} · ${u.failed_today} failed</span></div>
    ${w ? html`
      <div class="meter-row"><span>Scans · last 7 days</span>${meter(failPct, failPct >= 20 ? 'red' : failPct >= 5 ? 'amber' : '')}
        <span class="${failPct >= 20 ? 't-red' : failPct >= 5 ? 't-amber' : ''}">${w.scans} · ${w.failed} failed${w.scans ? ` (${failPct}%)` : ''}</span></div>
      <div class="meter-row"><span>Cost · last 7 days</span>
        <span>${usd(w.cost_microusd)} · ${w.avg_cost_microusd === null ? 'no finished scans' : `${usd4(w.avg_cost_microusd)} a scan on average`}</span></div>
      <div class="meter-row"><span>Scan time · last 7 days</span><span>${seconds(w.avg_duration_ms)} average</span></div>` : ''}
  </div>`;
}

function receiptAiTrendsHtml(u) {
  if (!u.last_7_days) return '';
  const monthMax = u.quota?.month || 0;
  const errors = u.errors_7_days || [];
  const top = u.top_accounts_month || [];
  return html`
    <div class="panel scan-errors">
      <div class="panel-head">Failures by error · last 7 days</div>
      ${errors.length ? errors.map(e => html`
        <div class="panel-row"><span class="grow mono event-code">${e.error_code}</span><span class="num t-red">${e.count}</span></div>`)
        : html`<div class="panel-empty">No failed scans in the last 7 days.</div>`}
    </div>
    <div class="panel top-scanners">
      <div class="panel-head">Most scans this month</div>
      ${top.length ? top.map(a => html`
        <div class="panel-row cl-item">
          <div class="grow">
            <div>${accountLink(a.user_id, a.nickname)}${a.nickname ? html` <span class="muted mono">#${a.user_id}</span>` : ''}</div>
            <div class="row-sub">${a.failed} failed · ${usd(a.cost_microusd)}</div>
          </div>
          <span class="badge ${monthMax && a.scans >= monthMax ? 'badge-red' : monthMax && a.scans >= monthMax * 0.8 ? 'badge-amber' : 'badge-gray'}">${a.scans}${monthMax ? ` / ${monthMax}` : ''}</span>
        </div>`) : html`<div class="panel-empty">No scans this month.</div>`}
    </div>`;
}

const SCAN_STATUS_TONE = { done: 't-ok', failed: 't-red' };

function scanRowHtml(r) {
  return html`
    <div class="log-row scan-line cl-item">
      ${clockTime(r.created_at)}
      <span class="log-text"><span class="mono muted">#${r.id}</span> ${accountLink(r.user_id)}
        <span class="mono">${r.cost_microusd === null ? '—' : usd4(r.cost_microusd)} · ${seconds(r.duration_ms)}</span>
        ${r.error_code ? html`<span class="row-sub mono">${r.error_code}</span>` : ''}</span>
      <span class="log-code ${SCAN_STATUS_TONE[r.status] || 't-amber'}">${r.status}</span>
    </div>`;
}

function receiptAiUsageHtml(u) {
  if (!u) return html`<div class="panel"><div class="panel-empty">AI usage appears after the receipt-scans migration.</div></div>`;
  // The server sends at most the 20 newest scans; the first few stay visible.
  const recent = u.recent || [];
  const older = recent.slice(RECENT_SCANS_SHOWN);
  const rows = recent.length ? html`<div class="log">${recent.slice(0, RECENT_SCANS_SHOWN).map(scanRowHtml)}</div>${older.length ? html`
    <details class="scan-more">
      <summary>Show ${older.length} older ${older.length === 1 ? 'scan' : 'scans'}</summary>
      <div class="log">${older.map(scanRowHtml)}</div>
    </details>` : ''}` : html`<div class="panel-empty">No scans yet.</div>`;
  return html`
    <div class="sec-grid">
      <div class="stack">
        ${receiptAiNumbersHtml(u)}
        ${receiptAiTrendsHtml(u)}
      </div>
      <div class="stack">
        <div class="panel recent-scans">
          <div class="panel-head">Recent AI scans <span class="sec-meta">newest first · no receipt content</span></div>
          ${rows}
        </div>
      </div>
    </div>`;
}

registerActions({ setFeatureMode, setUserFeature, toggleGrants });
