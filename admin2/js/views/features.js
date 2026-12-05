// Feature flags (docs/api/feature-flags.md) and the receipt AI budget.
import { get, post } from '../core/api.js?v=28';
import { actionAttrs, html } from '../core/html.js?v=28';
import { navigate, registerActions, registerView } from '../core/router.js?v=28';
import { can, state } from '../core/state.js?v=28';
import { askInModal, relTime, toast } from '../core/ui.js?v=28';
import { openUserDetail } from './users.js?v=28';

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

// Layout, built to grow: every flag first, in a grid that wraps, so no switch
// sits below usage data; allowed accounts are folded inside each card. Usage
// sections follow, one per flag that has one (FEATURE_USAGE), in flag order,
// each with its summary first and its detail rows last.
// From FILTER_FROM flags on, a filter by name and mode appears above the grid.
const RECENT_SCANS_SHOWN = 5;
const FILTER_FROM = 6;
const filter = { text: '', mode: '' };

const FEATURE_USAGE = {
  receipt_ai: res => ({
    note: res.receipt_ai_usage?.quota
      ? `Per account: ${res.receipt_ai_usage.quota.day} a day, ${res.receipt_ai_usage.quota.month} a month` : '',
    body: receiptAiUsageHtml(res.receipt_ai_usage),
  }),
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
      <div class="section-header">
        <div class="section-title">Feature flags (${flags.length})</div>
        <span class="muted-inline">${modeSummary(flags)}</span>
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
      ${flags.length ? html`<div class="feature-grid">${flags.map(f =>
        featureCardHtml(f, (res.grants || []).filter(g => g.key === f.key), manage))}</div>
        <div class="empty-state" id="feature-filter-empty" hidden>No flags match the filter.</div>`
        : html`<div class="empty-state">No feature flags.</div>`}
      ${usage.map(u => html`
        <section class="feature-usage-section" data-feature="${u.flag.key}">
          <div class="section-header">
            <div class="section-title">${u.flag.label} · usage</div>
            ${u.note ? html`<span class="muted-inline">${u.note}</span>` : ''}
          </div>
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

function featureCardHtml(f, grants, manage) {
  const modeButtons = manage ? ['off', 'allowlist', 'everyone'].filter(m => m !== f.mode).map(m =>
    html`<button class="btn ${m === 'off' ? 'btn-danger' : 'btn-ghost'} btn-sm" ${actionAttrs('setFeatureMode', f.key, m, f.label)}>${FEATURE_MODE_LABELS[m]}</button>`) : [];
  const rows = grants.length ? grants.map(g => html`
    <div class="cl-item"><div class="cl-row">
      <div class="flex-fill">
        <div class="cl-title">${g.nickname} <span class="muted-inline">#${g.user_id}</span></div>
        <div class="cl-sub">${g.email || '—'} · ${g.account_status} · allowed ${relTime(g.granted_at)}${g.granted_by ? ` by ${g.granted_by}` : ''}</div>
      </div>
      ${manage ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs('setUserFeature', g.user_id, f.key, false, g.nickname, f.label)}>Remove</button>` : ''}
    </div></div>`)
    : html`<div class="feature-grants-empty">No accounts allowed yet. Open a user in Users and choose Allow.</div>`;
  return html`
    <div class="card feature-card" data-feature="${f.key}" data-mode="${f.mode}"
      data-search="${`${f.label} ${f.key} ${f.description || ''}`.toLowerCase()}">
      <div class="cl-row">
        <div class="cl-title flex-fill">${f.label}</div>
        <span class="badge ${FEATURE_MODE_BADGES[f.mode] || 'badge-gray'}">${FEATURE_MODE_LABELS[f.mode] || f.mode}</span>
      </div>
      <div class="feature-desc">${f.description}</div>
      <div class="cl-meta">${f.updated_at ? `Changed ${relTime(f.updated_at)}${f.updated_by ? ` by ${f.updated_by}` : ''}` : 'Never changed'}</div>
      ${modeButtons.length ? html`<div class="action-row mt-12">${modeButtons}</div>` : ''}
      <details class="feature-grants">
        <summary>Allowed accounts (${grants.length})</summary>
        <div class="feature-grants-list">${rows}</div>
      </details>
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

// Last 7 days, failures by code and this month's busiest accounts. Missing on a
// server from before 2026-12-05, then nothing is shown.
function receiptAiTrendsHtml(u) {
  const w = u.last_7_days;
  if (!w) return '';
  const failPct = w.scans ? Math.round(w.failed / w.scans * 100) : 0;
  const monthMax = u.quota?.month || 0;
  const errors = u.errors_7_days || [];
  const top = u.top_accounts_month || [];
  return html`
    <div class="stats-grid">
      <div class="stat-card ${failPct >= 20 ? 'red' : failPct >= 5 ? 'amber' : ''}">
        <div class="stat-label">Scans · last 7 days</div>
        <div class="stat-value">${w.scans}</div>
        <div class="stat-sub">${w.failed} failed${w.scans ? ` (${failPct}%)` : ''}</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Cost · last 7 days</div>
        <div class="stat-value">${usd(w.cost_microusd)}</div>
        <div class="stat-sub">${w.avg_cost_microusd === null ? 'no finished scans' : `${usd4(w.avg_cost_microusd)} a scan on average`}</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Scan time · last 7 days</div>
        <div class="stat-value">${seconds(w.avg_duration_ms)}</div>
        <div class="stat-sub">average of finished scans</div>
      </div>
    </div>
    <div class="usage-split">
      <div class="table-card scan-errors">
        <div class="table-card-header"><div class="table-card-title">Failures by error · last 7 days</div></div>
        ${errors.length ? errors.map(e => html`
          <div class="cl-item"><div class="cl-row">
            <div class="flex-fill cl-title event-code">${e.error_code}</div>
            <span class="badge badge-red">${e.count}</span>
          </div></div>`) : html`<div class="empty-state compact">No failed scans in the last 7 days.</div>`}
      </div>
      <div class="table-card top-scanners">
        <div class="table-card-header"><div class="table-card-title">Most scans this month</div></div>
        ${top.length ? top.map(a => html`
          <div class="cl-item"><div class="cl-row">
            <div class="flex-fill">
              <div class="cl-title">${accountLink(a.user_id, a.nickname)}${a.nickname ? html` <span class="muted-inline">#${a.user_id}</span>` : ''}</div>
              <div class="cl-sub">${a.failed} failed · ${usd(a.cost_microusd)}</div>
            </div>
            <span class="badge ${monthMax && a.scans >= monthMax ? 'badge-red' : monthMax && a.scans >= monthMax * 0.8 ? 'badge-amber' : 'badge-gray'}">${a.scans}${monthMax ? ` / ${monthMax}` : ''}</span>
          </div></div>`) : html`<div class="empty-state compact">No scans this month.</div>`}
      </div>
    </div>`;
}

function scanRowHtml(r) {
  return html`
    <div class="cl-item"><div class="cl-row">
      <div class="flex-fill">
        <div class="cl-title">#${r.id} · ${accountLink(r.user_id)}</div>
        <div class="cl-sub">${relTime(r.created_at)} · ${r.cost_microusd === null ? '—' : usd(r.cost_microusd)} · ${seconds(r.duration_ms)}${r.error_code ? ` · ${r.error_code}` : ''}</div>
      </div>
      <span class="badge ${r.status === 'done' ? 'badge-green' : r.status === 'failed' ? 'badge-red' : 'badge-amber'}">${r.status}</span>
    </div></div>`;
}

function receiptAiUsageHtml(u) {
  if (!u) return html`<div class="card"><div class="cl-sub">AI usage appears after the receipt-scans migration.</div></div>`;
  const budgetCard = (label, b) => {
    const used = (b.spent_microusd || 0) + (b.reserved_microusd || 0);
    const pct = b.limit_microusd ? Math.round(used / b.limit_microusd * 100) : 0;
    return html`<div class="stat-card ${pct >= 90 ? 'red' : pct >= 60 ? 'amber' : ''}">
      <div class="stat-label">AI budget · ${label}</div>
      <div class="stat-value">${usd(b.spent_microusd)}</div>
      <div class="stat-sub">of ${usd(b.limit_microusd)}${b.reserved_microusd ? ` · ${usd(b.reserved_microusd)} reserved` : ''}</div>
    </div>`;
  };
  // The server sends at most the 20 newest scans; the first few stay visible.
  const recent = u.recent || [];
  const older = recent.slice(RECENT_SCANS_SHOWN);
  const rows = recent.length ? html`${recent.slice(0, RECENT_SCANS_SHOWN).map(scanRowHtml)}${older.length ? html`
    <details class="scan-more">
      <summary>Show ${older.length} older ${older.length === 1 ? 'scan' : 'scans'}</summary>
      ${older.map(scanRowHtml)}
    </details>` : ''}` : html`<div class="empty-state">No scans yet.</div>`;
  return html`
    <div class="stats-grid">
      ${budgetCard('this hour', u.budget.hour)}
      ${budgetCard('today', u.budget.day)}
      ${budgetCard('this month', u.budget.month)}
      <div class="stat-card ${u.configured ? '' : 'red'}">
        <div class="stat-label">AI scans today</div>
        <div class="stat-value">${u.scans_today}</div>
        <div class="stat-sub">${u.failed_today} failed · ${u.configured ? u.model : 'API key not set'}</div>
      </div>
    </div>
    ${receiptAiTrendsHtml(u)}
    <div class="table-card recent-scans">
      <div class="table-card-header"><div class="table-card-title">Recent AI scans (no receipt content)</div></div>
      ${rows}
    </div>`;
}

registerActions({ setFeatureMode, setUserFeature });
