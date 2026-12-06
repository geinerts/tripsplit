// Security overview, admin audit log and app events.
import { get } from '../core/api.js?v=33';
import { actionAttrs, html, setHtml } from '../core/html.js?v=33';
import { registerActions, registerView } from '../core/router.js?v=33';
import { can } from '../core/state.js?v=33';
import { auditTone, clockTime, dayLabel, eventTone, sectionTabs, timeAgo } from '../core/ui.js?v=33';

// ── Plain-language descriptions ───────────────────────────────────────────────

const EVENT_TEXT = {
  'user.registered': 'signed up', 'user.login': 'signed in',
  'trip.created': 'created a trip', 'trip.updated': 'edited a trip', 'trip.deleted': 'deleted a trip',
  'trip.finished': 'finished a trip', 'trip.settled': 'settled a trip',
  'trip.all_members_ready': 'made the last member ready: everyone is ready to settle',
  'trip.member_ready': 'is ready to settle', 'trip.member_not_ready': 'is no longer ready to settle',
  'trip.member_joined': 'joined a trip', 'trip.member_left': 'left a trip', 'trip.member_removed': 'removed a trip member',
  'trip.member_role_updated': 'changed a member\'s role', 'trip.members_invited': 'invited people to a trip',
  'trip.invitation_declined': 'declined a trip invitation', 'trip.invitation_revoked': 'withdrew a trip invitation',
  'trip.guest_added': 'added a member without an account', 'trip.guest_renamed': 'renamed a member without an account',
  'expense.created': 'added an expense', 'expense.updated': 'edited an expense', 'expense.deleted': 'deleted an expense',
  'expense.comment_added': 'commented on an expense',
  'settlement.marked_sent': 'marked a settlement as paid', 'settlement.confirmed': 'confirmed receiving a payment',
  'settlement.not_received': 'reported a payment as not received', 'settlement.reminder_sent': 'sent a payment reminder',
  'settlement.sent_cancelled': 'took back a "paid" mark',
  'payment.requested': 'requested a payment', 'payment.marked_sent': 'marked a payment as sent',
  'quick_split.created': 'created a quick split', 'friend.accepted': 'accepted a friend request',
  'email.sent': 'was sent an account email', 'email.failed': 'was not sent an account email: sending failed',
};

const AUDIT_TEXT = {
  'user.suspend': 'suspended', 'user.reactivate': 'reactivated', 'user.delete': 'deleted',
  'user.push_tokens.clear': 'cleared push tokens of', 'user.sessions.revoke_all': 'signed out everywhere:',
  'user.data_export': 'exported the personal data of',
  'push.retry': 'retried', 'incident.create': 'opened', 'incident.update': 'updated',
  'admin_user.create': 'created admin', 'admin_user.update': 'changed admin', 'admin_user.delete': 'deleted admin',
  'admin.session.revoke': 'revoked an admin session', 'admin.auth.logout': 'signed out',
  'admin.auth.login_success': 'entered the correct password', 'admin.auth.2fa_success': 'signed in with 2FA',
  'admin.auth.login_failed': 'failed to sign in (wrong password)', 'admin.auth.2fa_failed': 'entered a wrong 2FA code',
  'admin.totp.enable': 'set up 2FA', 'admin.totp.replace': 'replaced their authenticator',
  'admin.totp.replace_started': 'started replacing their authenticator',
  'feature.mode_set': 'changed a feature\'s availability', 'feature.user_grant': 'allowed a feature for',
  'feature.user_revoke': 'removed a feature from',
};

const TARGET_LABELS = { user: 'user', admin_user: '', incident: 'incident', push_queue: 'push', session: 'session', trip: 'trip', expense: 'expense' };

function target(type, id) {
  if (!type && !id) return '';
  const label = TARGET_LABELS[type] ?? String(type || '').replace(/_/g, ' ');
  return [label, id ? `#${id}` : ''].filter(Boolean).join(' ');
}

// "added an expense · trip #3"; unknown codes fall back to a readable form.
export function describeEvent(e, { withTarget = true } = {}) {
  const text = EVENT_TEXT[e.event_type] || String(e.event_type).replace(/[._]/g, ' ');
  const what = withTarget ? target(e.entity_type, e.entity_id) : '';
  return what ? `${text} · ${what}` : text;
}

export function describeAudit(e, { withTarget = true } = {}) {
  const text = AUDIT_TEXT[e.action] || String(e.action).replace(/[._]/g, ' ');
  const what = withTarget ? target(e.target_type, e.target_id) : '';
  return what ? `${text} ${what}` : text;
}

const LOG_TABS = () => [['app-events', 'App activity'], ['audit-log', 'Admin actions'], ['security', 'Sign-ins & security', can('superadmin', 'admin')]];

// Entries are newest first; a header row starts each local day.
function byDay(entries, row) {
  let last = null;
  return entries.map(entry => {
    const day = dayLabel(entry.created_at);
    const header = day !== last ? html`<div class="log-day">${day}</div>` : '';
    last = day;
    return html`${header}${row(entry)}`;
  });
}

// ── Security ──────────────────────────────────────────────────────────────────

const SECURITY_ACTION_LABELS = {
  'admin.auth.login_success': ['Password OK', 'badge-gray'],
  'admin.auth.2fa_success': ['Signed in', 'badge-green'],
  'admin.auth.login_failed': ['Wrong password', 'badge-amber'],
  'admin.auth.login_failed_unknown_user': ['Unknown username', 'badge-amber'],
  'admin.auth.2fa_failed': ['Wrong 2FA code', 'badge-amber'],
  'admin.auth.login_blocked_locked': ['Locked out', 'badge-red'],
  'admin.auth.logout': ['Signed out', 'badge-gray'],
  'admin.totp.enable': ['2FA enabled', 'badge-blue'],
  'admin.totp.replace': ['2FA replaced', 'badge-blue'],
  'admin.totp.reset': ['2FA reset', 'badge-red'],
  'user.sessions.revoke_all': ['User signed out everywhere', 'badge-purple'],
  'user.data_export': ['User data exported', 'badge-purple'],
};

registerView('security', {
  title: 'Logs',
  nav: 'app-events',
  async render() {
    const res = await get('admin_panel_security_overview');
    if (!res.ok) return html`<div class="empty-state">${res.error || 'Failed to load.'}</div>`;
    const c = res.counts_7d || {};
    const events = (res.events || []).map(e => {
      const [label, cls] = SECURITY_ACTION_LABELS[e.action] || [e.action, 'badge-gray'];
      return html`<tr>
        <td data-label="Event"><span class="badge ${cls}">${label}</span></td>
        <td class="main" data-label="">${e.admin_username}</td>
        <td class="mono" data-label="IP">${e.ip_address || '—'}</td>
        <td data-label="When">${timeAgo(e.created_at)}</td></tr>`;
    });
    const limits = (res.rate_limits_24h || []).map(r => html`
      <tr><td class="main mono" data-label="">${r.scope}</td>
      <td class="r num" data-label="Peak in one window">${r.peak}</td><td class="r num" data-label="Requests">${r.requests}</td><td class="r num" data-label="Windows">${r.windows}</td></tr>`);
    return html`
      ${sectionTabs(LOG_TABS(), 'security')}
      <div class="stats-grid">
        <div class="stat-card ${c.failed_logins ? 'amber' : ''}"><div class="stat-label">Failed admin logins</div>
          <div class="stat-value">${c.failed_logins ?? 0}</div><div class="stat-sub">last 7 days</div></div>
        <div class="stat-card ${c.failed_2fa ? 'amber' : ''}"><div class="stat-label">Wrong 2FA codes</div>
          <div class="stat-value">${c.failed_2fa ?? 0}</div><div class="stat-sub">last 7 days</div></div>
        <div class="stat-card ${c.locked ? 'red' : ''}"><div class="stat-label">Lockouts</div>
          <div class="stat-value">${c.locked ?? 0}</div><div class="stat-sub">last 7 days</div></div>
        <div class="stat-card"><div class="stat-label">Admin sessions</div>
          <div class="stat-value">${res.active_admin_sessions ?? 0}</div><div class="stat-sub">${c.successful_logins ?? 0} sign-ins in 7 days</div></div>
      </div>
      <div class="sec-grid">
        <section class="panel" aria-labelledby="signins-title">
          <div class="panel-head"><h2 class="panel-title" id="signins-title">Admin sign-ins and 2FA · 7 days</h2>
            <button type="button" class="link-btn table-card-link" ${actionAttrs('navigate', 'audit-log')}>Full audit log →</button></div>
          ${events.length ? html`<div class="ctable-wrap"><table class="ctable stackable">
            <thead><tr><th>Event</th><th>Admin</th><th>IP</th><th>When</th></tr></thead>
            <tbody>${events}</tbody></table></div>` : html`<div class="panel-empty">No sign-in or security events in the last 7 days</div>`}
        </section>
        <section class="panel" aria-labelledby="limits-title">
          <div class="panel-head"><h2 class="panel-title" id="limits-title">Rate limits · 24 h</h2></div>
          ${limits.length ? html`<div class="ctable-wrap"><table class="ctable stackable">
            <thead><tr><th>Scope</th><th class="r">Peak in one window</th><th class="r">Requests</th><th class="r">Windows</th></tr></thead>
            <tbody>${limits}</tbody></table></div>` : html`<div class="panel-empty">No rate-limited requests in the last 24 hours</div>`}
          <div class="panel-note">A high peak for one scope means one IP or account sent many requests in a short window. Subjects are stored only as hashes.</div>
        </section>
      </div>`;
  },
});

// ── Shared list page with Prev/Next ───────────────────────────────────────────

function pagedList(cards, offset, total, action) {
  const prevBtn = offset > 0
    ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs(action, offset - 50)}>← Prev</button>` : '';
  const nextBtn = (offset + 50) < total
    ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs(action, offset + 50)}>Next →</button>` : '';
  return html`
    <div class="panel"><div class="log">${cards}</div></div>
    <div class="pagination">${offset + 1}–${Math.min(offset + 50, total)} of ${total} ${prevBtn} ${nextBtn}</div>
  `;
}

const loading = html`<div class="loading-state"><span class="spinner"></span></div>`;

// ── Audit log ─────────────────────────────────────────────────────────────────

registerView('audit-log', {
  title: 'Logs',
  nav: 'app-events',
  async render() {
    return html`
      ${sectionTabs(LOG_TABS(), 'audit-log')}
      <div class="toolbar">
        <div class="toolbar-search">
          <input type="search" id="audit-action-filter" placeholder="Filter by action (e.g. user.suspend)…" aria-label="Filter by action"/>
        </div>
        <select class="form-input w-auto" id="audit-target-filter" aria-label="Target">
          <option value="">All targets</option>
          <option value="user">user</option>
          <option value="admin_user">admin_user</option>
          <option value="incident">incident</option>
          <option value="push_queue">push_queue</option>
          <option value="session">session</option>
        </select>
        <button class="btn btn-ghost btn-sm" id="audit-search-btn">Filter</button>
      </div>
      <div id="audit-results">${loading}</div>
    `;
  },
  init() {
    loadAuditLog(0);
    document.getElementById('audit-search-btn').addEventListener('click', () => loadAuditLog(0));
  },
});

async function loadAuditLog(offset = 0) {
  const results = document.getElementById('audit-results');
  if (!results) return;
  const action = document.getElementById('audit-action-filter').value.trim();
  const target = document.getElementById('audit-target-filter').value;
  setHtml(results, loading);

  const res = await get('admin_panel_audit_log', { action_filter: action, target, limit: 50, offset });
  if (!res.ok) { setHtml(results, html`<div class="empty-state">Error: ${res.error}</div>`); return; }
  if (!res.log.length) { setHtml(results, html`<div class="empty-state">No audit entries found.</div>`); return; }

  const cards = byDay(res.log, entry => html`
      <div class="log-row">
        ${clockTime(entry.created_at)}
        <span class="log-text"><strong>${entry.admin_username}</strong> ${describeAudit(entry, { withTarget: false })}
          ${entry.details ? html`<span class="row-sub mono">${JSON.stringify(entry.details).slice(0,120)}</span>` : ''}</span>
        <span class="log-code cl-meta"><span class="text-${auditTone(entry.action)}">${entry.action}</span>${entry.target_type ? ` · ${entry.target_type}${entry.target_id ? ` #${entry.target_id}` : ''}` : ''}${entry.ip_address ? ` · ${entry.ip_address}` : ''}</span>
      </div>
    `);
  setHtml(results, pagedList(cards, offset, res.total, 'loadAuditLog'));
}

// ── App events ────────────────────────────────────────────────────────────────

registerView('app-events', {
  title: 'Logs',
  async render() {
    return html`
      ${sectionTabs(LOG_TABS(), 'app-events')}
      <div class="toolbar">
        <div class="toolbar-search">
          <input type="search" id="app-event-filter" placeholder="Filter by event type (e.g. trip.created)…" aria-label="Filter by event type"/>
        </div>
        <button class="btn btn-ghost btn-sm" id="app-events-search-btn">Filter</button>
      </div>
      <div id="app-events-results">${loading}</div>
    `;
  },
  init() {
    loadAppEvents(0);
    document.getElementById('app-events-search-btn').addEventListener('click', () => loadAppEvents(0));
  },
});

async function loadAppEvents(offset = 0) {
  const results = document.getElementById('app-events-results');
  if (!results) return;
  const typeFilter = document.getElementById('app-event-filter').value.trim();
  setHtml(results, loading);

  const res = await get('admin_panel_app_events', { event_type: typeFilter, limit: 50, offset });
  if (!res.ok) { setHtml(results, html`<div class="empty-state">Error: ${res.error}</div>`); return; }
  if (!res.events.length) { setHtml(results, html`<div class="empty-state">No events found.</div>`); return; }

  const cards = byDay(res.events, entry => html`
    <div class="log-row">
      ${clockTime(entry.created_at)}
      <span class="log-text"><strong>${entry.username || 'Deleted user'}</strong> ${describeEvent(entry, { withTarget: false })}</span>
      <span class="log-code cl-meta"><span class="text-${eventTone(entry.event_type)}">${entry.event_type}</span>${entry.entity_type ? ` · ${entry.entity_type}${entry.entity_id ? ` #${entry.entity_id}` : ''}` : ''}</span>
    </div>
  `);
  setHtml(results, pagedList(cards, offset, res.total, 'loadAppEvents'));
}

registerActions({ loadAuditLog, loadAppEvents });
