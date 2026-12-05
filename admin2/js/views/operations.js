// System health and the push queue.
import { get, post } from '../core/api.js?v=29';
import { actionAttrs, html, setHtml } from '../core/html.js?v=29';
import { navigate, registerActions, registerView } from '../core/router.js?v=29';
import { can } from '../core/state.js?v=29';
import { formatBytes, meter, relTime, sectionTabs, statusBadge, toast } from '../core/ui.js?v=29';

// ── System health (api/lib/helpers/helper_ops_status.php) ─────────────────────

const JOB_STATE_LABELS = { ok: 'OK', stale: 'Late', failed: 'Failed', unknown: 'No data yet' };
const JOB_STATE_BADGES = { ok: 'badge-green', failed: 'badge-red', stale: 'badge-amber' };

function jobDetails(details) {
  return Object.entries(details || {})
    .filter(([key, value]) => typeof value === 'number' && !['limit', 'interval_minutes', 'min_age_minutes'].includes(key))
    .map(([key, value]) => key.endsWith('_bytes') ? `${key.replace(/_bytes$/, '')} ${formatBytes(value)}` : `${key.replace(/_/g, ' ')} ${value}`)
    .join(' · ');
}

const OPS_TABS = [['system', 'Health'], ['push-queue', 'Push queue']];

registerView('system', {
  title: 'Operations',
  async render() {
    const res = await get('admin_panel_system_health');
    if (!res.ok) return html`<div class="empty-state">${res.error || 'Failed to load system health.'}</div>`;
    const sys = res.system || {};
    const push = res.push || {};
    const jobs = res.jobs || [];
    const problems = jobs.filter(j => j.state === 'failed' || j.state === 'stale').length;
    const used = sys.disk_total_bytes && sys.disk_free_bytes !== null ? sys.disk_total_bytes - sys.disk_free_bytes : null;
    const usedPct = used !== null ? Math.round((used / sys.disk_total_bytes) * 100) : null;
    const oldestAge = push.oldest_pending_at ? relTime(push.oldest_pending_at) : '—';
    const limits = res.limits || {};
    const missingLimits = Object.keys(limits).filter(k => !limits[k]);

    const jobRows = jobs.map(j => {
      const details = jobDetails(j.details);
      return html`
      <tr class="cl-item">
        <td class="main" data-label="">${j.label}<div class="row-sub">${j.schedule}</div></td>
        <td data-label="Last run">${j.last_run ? relTime(j.last_run) : '—'}</td>
        <td data-label="Details" class="mono">${details || '—'}</td>
        <td data-label="State" class="r"><span class="badge ${JOB_STATE_BADGES[j.state] || 'badge-gray'}">${JOB_STATE_LABELS[j.state] || j.state}</span></td>
      </tr>`;
    });

    return html`
      ${sectionTabs(OPS_TABS, 'system')}
      <div class="stats-grid">
        <div class="stat-card ${problems ? 'red' : ''}">
          <div class="stat-label">Scheduled jobs</div>
          <div class="stat-value">${problems ? `${problems} need attention` : 'All OK'}</div>
          <div class="stat-sub">${jobs.filter(j => j.state === 'unknown').length} without data yet</div>
        </div>
        <div class="stat-card ${usedPct !== null && usedPct >= 85 ? 'amber' : ''}">
          <div class="stat-label">Disk used</div>
          <div class="stat-value">${usedPct !== null ? `${usedPct}%` : '—'}</div>
          <div class="stat-sub">${formatBytes(sys.disk_free_bytes)} free of ${formatBytes(sys.disk_total_bytes)}</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Database</div>
          <div class="stat-value">${formatBytes(sys.database_bytes)}</div>
          <div class="stat-sub">MySQL ${sys.mysql_version || '—'}</div>
        </div>
        <div class="stat-card ${missingLimits.length ? 'red' : ''}">
          <div class="stat-label">Security limits</div>
          <div class="stat-value">${missingLimits.length ? 'Not working' : 'Working'}</div>
          <div class="stat-sub">${missingLimits.length ? `Missing: ${missingLimits.join(', ')}` : 'Limit tables in place'}</div>
        </div>
        <div class="stat-card ${push.failed_24h ? 'amber' : ''}">
          <div class="stat-label">Push queue</div>
          <div class="stat-value">${push.pending ?? 0} pending</div>
          <div class="stat-sub">${push.failed_24h ?? 0} failed in 24 h · oldest ${oldestAge}</div>
        </div>
      </div>
      <div class="sec-grid wide-left">
        <section class="panel" aria-labelledby="jobs-title">
          <div class="panel-head"><h2 class="panel-title" id="jobs-title">Scheduled jobs</h2>
            <button type="button" class="link-btn table-card-link" ${actionAttrs('navigate', 'system')}>Refresh</button></div>
          ${jobRows.length ? html`<div class="ctable-wrap"><table class="ctable stackable">
            <thead><tr><th>Job</th><th>Last run</th><th>Details</th><th class="r">State</th></tr></thead>
            <tbody>${jobRows}</tbody></table></div>` : html`<div class="panel-empty">No scheduled jobs reported.</div>`}
        </section>
        <section class="panel system-facts" aria-labelledby="server-title">
          <div class="panel-head"><h2 class="panel-title" id="server-title">Server</h2></div>
          <div class="meter-row"><span>Deployed commit</span><span>${sys.commit || '—'}</span></div>
          <div class="meter-row"><span>PHP</span><span>${sys.php_version || '—'}</span></div>
          <div class="meter-row"><span>MySQL</span><span>${sys.mysql_version || '—'}</span></div>
          <div class="meter-row"><span>Disk used</span><span>${usedPct !== null ? `${usedPct}%` : '—'}</span>${usedPct !== null ? meter(usedPct, usedPct >= 85 ? 'amber' : '') : ''}</div>
          <div class="meter-row"><span>Last push sent</span><span>${relTime(push.last_sent_at)}</span></div>
        </section>
      </div>
    `;
  },
});

// ── Push queue ────────────────────────────────────────────────────────────────

registerView('push-queue', {
  title: 'Operations',
  nav: 'system',
  async render() {
    const res = await get('admin_panel_push_queue', { limit: 50 });
    if (!res.ok) return html`<div class="empty-state">Failed: ${res.error}</div>`;

    const healthCards = Object.entries(res.health || {}).map(([status, data]) => html`
      <div class="stat-card ${status === 'failed' || status === 'dead' ? 'red' : status === 'pending' ? 'amber' : ''}">
        <div class="stat-label">${status}</div>
        <div class="stat-value">${data.count}</div>
        <div class="stat-sub">latest ${relTime(data.latest)}</div>
      </div>
    `);

    const rows = res.rows.map(r => html`
      <tr>
        <td class="main" data-label="">${r.title ?? '—'}
          <div class="row-sub"><span class="mono">#${r.id} · ${r.type ?? '—'}</span></div>
          ${r.last_error ? html`<div class="row-sub t-red mono queue-error">${r.last_error}</div>` : ''}</td>
        <td data-label="Attempts" class="r num">${r.attempts}</td>
        <td data-label="Created">${relTime(r.created_at)}</td>
        <td data-label="Status">${statusBadge(r.status)}</td>
        <td class="actions" data-label="">${r.status !== 'sent' && can('superadmin','admin','ops')
          ? html`<button class="btn btn-ghost btn-sm" ${actionAttrs('retryPush', r.id)}>Retry</button>` : ''}</td>
      </tr>
    `);

    return html`
      ${sectionTabs(OPS_TABS, 'push-queue')}
      ${healthCards.length ? html`<div class="stats-grid">${healthCards}</div>` : ''}
      <section class="panel" aria-labelledby="queue-title">
        <div class="panel-head"><h2 class="panel-title" id="queue-title">Latest notifications</h2><span class="sec-meta">newest 50</span></div>
        ${rows.length ? html`<div class="ctable-wrap"><table class="ctable stackable">
          <thead><tr><th>Notification</th><th class="r">Attempts</th><th>Created</th><th>Status</th><th></th></tr></thead>
          <tbody>${rows}</tbody></table></div>` : html`<div class="panel-empty">Queue is empty</div>`}
      </section>
    `;
  },
});

async function retryPush(queueId) {
  const res = await post('admin_panel_push_retry', { queue_id: queueId });
  if (res.ok) { toast('Queued for retry', 'success'); navigate('push-queue'); }
  else toast(res.error || 'Failed', 'error');
}

registerActions({ retryPush });
