// Admin accounts, admin sessions and the signed-in admin's own 2FA.
import { get, post } from '../core/api.js?v=33';
import { actionAttrs, html } from '../core/html.js?v=33';
import { navigate, registerActions, registerView } from '../core/router.js?v=33';
import { state } from '../core/state.js?v=33';
import { askInModal, modal, relTime, roleBadge, secHead, sectionTabs, toast } from '../core/ui.js?v=33';

const ROLES = ['readonly', 'support', 'ops', 'admin', 'superadmin'];
const ROLE_HELP = {
  readonly:   'Sees the Today page. Cannot change anything.',
  support:    'Looks up app users and can sign them out, suspend or reactivate them.',
  ops:        'System, push queue, logs and Sentry; can retry pushes.',
  admin:      'Everything support and ops can do, and more. Cannot manage admin accounts.',
  superadmin: 'Full access, including admin accounts and feature flags.',
};

// Admin accounts from the last render, for the Edit form.
let adminUsersById = new Map();

// ── Admin users ───────────────────────────────────────────────────────────────

registerView('admin-users', {
  title: 'Admin users',
  async render() {
    const res = await get('admin_panel_admin_users');
    if (!res.ok) return html`<div class="empty-state">Access denied or error: ${res.error}</div>`;
    adminUsersById = new Map(res.users.map(u => [u.id, u]));

    const rows = res.users.map(u => html`
      <tr>
        <td class="main" data-label=""><div class="cl-title">${u.full_name || u.username}</div>
          <div class="row-sub"><span class="mono">${u.username}</span> · ${u.email}</div></td>
        <td data-label="Role">${roleBadge(u.role)}</td>
        <td data-label="Status">${u.is_active ? html`<span class="badge badge-green">active</span>` : html`<span class="badge badge-red">inactive</span>`}</td>
        <td data-label="2FA">${u.totp_enabled ? html`<span class="t-ok">on</span>` : html`<span class="t-amber">off</span>`}</td>
        <td data-label="Last login">${relTime(u.last_login_at)}</td>
        <td data-label="Sessions" class="r num">${u.active_sessions}</td>
        <td class="actions" data-label="">
          <button class="btn btn-ghost btn-sm" ${actionAttrs('editAdminUser', u.id)}>Edit</button>
          ${u.id !== state.user?.id
            ? html`<button class="btn btn-danger btn-sm" ${actionAttrs('deleteAdminUser', u.id, u.username)}>Delete</button>` : ''}
        </td>
      </tr>
    `);

    return html`
      ${secHead('Admin accounts', `${res.users.length}`, html`<button class="btn btn-primary btn-sm" ${actionAttrs('showCreateAdminModal')}>+ Add admin</button>`)}
      <div class="ctable-wrap wide"><table class="ctable stackable">
        <thead><tr><th>Admin</th><th>Role</th><th>Status</th><th>2FA</th><th>Last login</th><th class="r">Sessions</th><th></th></tr></thead>
        <tbody>${rows}</tbody></table></div>
    `;
  },
});

// ── Password rules (the server checks the same: api/lib/helpers/helper_admin_password.php) ──

const PASSWORD_MIN_CHARS = 12;
const PASSWORD_MAX_BYTES = 72;
const COMMON_ROOTS = [
  'password', 'passwort', 'parole', 'qwerty', 'qwertz', 'azerty', 'asdfgh', 'zxcvbn',
  'letmein', 'welcome', 'iloveyou', 'admin', 'splyto', 'tripsplit', 'monkey', 'dragon',
  'sunshine', 'football', 'abcdef', '123456', '654321', '111111', '000000', '121212',
];

function personalParts(values) {
  const parts = new Set();
  for (const raw of values) {
    let value = String(raw ?? '').trim().toLowerCase();
    if (!value) continue;
    if (value.includes('@')) value = value.slice(0, value.indexOf('@'));
    for (const piece of value.split(/[^\p{L}\p{N}]+/u)) if ([...piece].length >= 3) parts.add(piece);
  }
  return [...parts];
}

function isCommonPassword(lower) {
  if (new Set([...lower]).size < 5) return true;
  let rest = lower;
  let found = false;
  for (const root of COMMON_ROOTS) {
    if (rest.includes(root)) { rest = rest.split(root).join(''); found = true; }
  }
  return found && [...rest.replace(/[^\p{L}]+/gu, '')].length < 4;
}

// Each rule with whether the password passes it; empty means nothing typed yet.
function passwordChecks(password, repeat, personal) {
  const lower = password.toLowerCase();
  const tooLong = new TextEncoder().encode(password).length > PASSWORD_MAX_BYTES;
  return [
    ['length', tooLong ? `Too long: at most ${PASSWORD_MAX_BYTES} bytes` : `At least ${PASSWORD_MIN_CHARS} characters`,
      [...password].length >= PASSWORD_MIN_CHARS && !tooLong],
    ['personal', 'No name, username or email in it',
      password !== '' && !personalParts(personal).some(part => lower.includes(part))],
    ['common', 'Not a common or repetitive password', password !== '' && !isCommonPassword(lower)],
    ['match', 'Both passwords match', password !== '' && password === repeat],
  ];
}

// Random 4×5 password (about 100 bits) without look-alike characters.
function generatePassword() {
  const alphabet = 'abcdefghjkmnpqrstuvwxyzABCDEFGHJKMNPQRSTUVWXYZ23456789';
  const bytes = crypto.getRandomValues(new Uint32Array(20));
  const chars = [...bytes].map(b => alphabet[b % alphabet.length]);
  return [0, 5, 10, 15].map(i => chars.slice(i, i + 5).join('')).join('-');
}

// Password, repeat, show/generate buttons and a live checklist.
function passwordFieldsHtml(label, optional = false) {
  return html`
    <div class="form-group">
      <div class="label-row">
        <label class="form-label" for="af-password">${label}</label>
        <span class="label-actions">
          <button type="button" class="link-btn" id="af-show" aria-controls="af-password af-repeat" aria-pressed="false">Show</button>
          <button type="button" class="link-btn" id="af-generate">Generate</button>
        </span>
      </div>
      <input class="form-input" id="af-password" type="password" autocomplete="new-password" maxlength="200"
             aria-describedby="af-checks" ${optional ? html`placeholder="Leave empty to keep the current password"` : ''}/>
    </div>
    <div class="form-group">
      <label class="form-label" for="af-repeat">Repeat password</label>
      <input class="form-input" id="af-repeat" type="password" autocomplete="new-password" maxlength="200"/>
    </div>
    <ul class="pw-checks" id="af-checks" aria-live="polite" ${optional ? html`hidden` : ''}></ul>`;
}

function fieldError(id) {
  return html`<p class="field-error" id="${id}-error" hidden></p>`;
}

function setFieldError(id, message) {
  const input = document.getElementById(id);
  const el = document.getElementById(`${id}-error`);
  if (!el) return;
  el.textContent = message || '';
  el.hidden = !message;
  if (input) {
    if (message) { input.setAttribute('aria-invalid', 'true'); input.setAttribute('aria-errormessage', `${id}-error`); }
    else { input.removeAttribute('aria-invalid'); input.removeAttribute('aria-errormessage'); }
  }
}

// Wires the checklist, Show and Generate; returns a function that reports whether the password is acceptable.
function wirePasswordFields(personal, optional = false) {
  const pw = document.getElementById('af-password');
  const repeat = document.getElementById('af-repeat');
  const list = document.getElementById('af-checks');
  const show = document.getElementById('af-show');
  const update = () => {
    const empty = pw.value === '' && repeat.value === '';
    list.hidden = optional && empty;
    const checks = passwordChecks(pw.value, repeat.value, personal());
    list.replaceChildren(...checks.map(([key, text, ok]) => {
      const li = document.createElement('li');
      li.className = pw.value === '' ? 'pending' : ok ? 'ok' : 'bad';
      li.dataset.check = key;
      const state = document.createElement('span');
      state.className = 'sr-only';
      state.textContent = pw.value === '' ? '' : ok ? ': done' : ': not yet';
      li.append(text, state);
      return li;
    }));
    return (optional && empty) || checks.every(([, , ok]) => ok);
  };
  const setVisible = visible => {
    pw.type = repeat.type = visible ? 'text' : 'password';
    show.textContent = visible ? 'Hide' : 'Show';
    show.setAttribute('aria-pressed', String(visible));
  };
  pw.addEventListener('input', update);
  repeat.addEventListener('input', update);
  show.addEventListener('click', () => setVisible(pw.type === 'password'));
  document.getElementById('af-generate').addEventListener('click', () => {
    pw.value = repeat.value = generatePassword();
    setVisible(true);
    update();
    pw.select();
  });
  update();
  return update;
}

function formError() {
  return html`<p class="form-error after" id="af-error" role="alert" hidden></p>`;
}

function showFormError(message) {
  const el = document.getElementById('af-error');
  el.textContent = message;
  el.hidden = false;
}

// ── Create and edit ───────────────────────────────────────────────────────────

function roleSelectHtml(current) {
  return html`
    <div class="form-group">
      <label class="form-label" for="af-role">Role</label>
      <select class="form-input" id="af-role" aria-describedby="af-role-help">
        ${ROLES.map(r => html`<option value="${r}" ${r === current ? html`selected` : ''}>${r}</option>`)}
      </select>
      <p class="field-hint" id="af-role-help">${ROLE_HELP[current]}</p>
    </div>`;
}

function wireRoleHelp() {
  const select = document.getElementById('af-role');
  select.addEventListener('change', () => { document.getElementById('af-role-help').textContent = ROLE_HELP[select.value] ?? ''; });
}

const value = id => document.getElementById(id).value;
const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function showCreateAdminModal() {
  modal.open('Add admin', html`
    <form id="admin-form" class="admin-form" novalidate autocomplete="off">
      <div class="form-group">
        <label class="form-label" for="af-name">Full name</label>
        <input class="form-input" id="af-name" maxlength="100" autocomplete="off" placeholder="Anna Bērziņa" required/>
        ${fieldError('af-name')}
      </div>
      <div class="form-group">
          <label class="form-label" for="af-username">Username</label>
          <input class="form-input mono" id="af-username" maxlength="64" autocomplete="off" autocapitalize="none" spellcheck="false"
                 placeholder="anna.b" aria-describedby="af-username-hint" required/>
          <p class="field-hint" id="af-username-hint">Used to sign in. a–z, 0–9, dot, dash, underscore.</p>
          ${fieldError('af-username')}
        </div>
        <div class="form-group">
          <label class="form-label" for="af-email">Email</label>
          <input class="form-input" id="af-email" type="email" maxlength="255" autocomplete="off" placeholder="anna@example.com" required/>
          ${fieldError('af-email')}
        </div>
      ${roleSelectHtml('readonly')}
      ${passwordFieldsHtml('Password')}
      <p class="form-note">Give the password to the new admin in person or through a password manager, not by email or chat.
        They must set up two-factor authentication at their first sign-in, within 24 hours.</p>
      ${formError()}
    </form>
  `, html`
    <button class="btn btn-ghost" type="button" ${actionAttrs('closeModal')}>Cancel</button>
    <button class="btn btn-primary" type="submit" form="admin-form">Add admin</button>
  `);
  const username = document.getElementById('af-username');
  username.addEventListener('input', () => {
    const lower = username.value.toLowerCase();
    if (lower !== username.value) username.value = lower;
  });
  const checkPassword = wirePasswordFields(() => [value('af-name'), value('af-username'), value('af-email')]);
  wireRoleHelp();
  const form = document.getElementById('admin-form');
  form.addEventListener('submit', e => { e.preventDefault(); createAdminUser(checkPassword); });
  for (const id of ['af-name', 'af-username', 'af-email']) {
    document.getElementById(id).addEventListener('input', () => setFieldError(id, ''));
  }
  document.getElementById('af-name').focus();
}

function profileProblems() {
  const name = value('af-name').trim();
  const username = value('af-username').trim();
  const email = value('af-email').trim();
  return [
    ['af-name', [...name].length < 2 || [...name].length > 100 ? 'Enter the full name (2 to 100 characters).' : ''],
    ['af-username', /^[a-z0-9._-]{3,64}$/.test(username) ? '' : 'Use 3 to 64 of a–z, 0–9, dot, dash or underscore.'],
    ['af-email', EMAIL_PATTERN.test(email) ? '' : 'Enter a valid email address.'],
  ];
}

let saving = false;

async function createAdminUser(checkPassword) {
  if (saving) return;
  const problems = profileProblems();
  for (const [id, message] of problems) setFieldError(id, message);
  const firstBad = problems.find(([, message]) => message);
  if (firstBad) { document.getElementById(firstBad[0]).focus(); return; }
  if (!checkPassword()) {
    showFormError('The password does not meet every rule above.');
    document.getElementById('af-password').focus();
    return;
  }
  saving = true;
  const submit = document.querySelector('#modal-footer [type="submit"]');
  submit.disabled = true;
  try {
    const res = await post('admin_panel_create_admin_user', {
      full_name: value('af-name').trim(),
      username:  value('af-username').trim(),
      email:     value('af-email').trim(),
      password:  value('af-password'),
      role:      value('af-role'),
    });
    if (res.ok) { modal.close(); toast(`Admin added (ID ${res.id})`, 'success'); navigate('admin-users'); }
    else showFormError(res.error || 'Could not add the admin.');
  } finally {
    saving = false;
    if (submit.isConnected) submit.disabled = false;
  }
}

function editAdminUser(id) {
  const user = adminUsersById.get(id);
  if (!user) return;
  modal.open(`Edit ${user.full_name || user.username}`, html`
    <form id="admin-form" class="admin-form" novalidate autocomplete="off">
      <p class="form-note">Signs in as <span class="mono">${user.username}</span></p>
      <div class="form-group">
        <label class="form-label" for="af-name">Full name</label>
        <input class="form-input" id="af-name" maxlength="100" autocomplete="off" value="${user.full_name ?? ''}"/>
        ${fieldError('af-name')}
      </div>
      <div class="form-group">
        <label class="form-label" for="af-email">Email</label>
        <input class="form-input" id="af-email" type="email" maxlength="255" autocomplete="off" value="${user.email ?? ''}"/>
        ${fieldError('af-email')}
      </div>
        ${roleSelectHtml(user.role)}
        <div class="form-group">
          <label class="form-label" for="af-active">Status</label>
          <select class="form-input" id="af-active">
            <option value="1" ${user.is_active ? html`selected` : ''}>Active</option>
            <option value="0" ${!user.is_active ? html`selected` : ''}>Inactive</option>
          </select>
        </div>
      ${passwordFieldsHtml('New password', true)}
      ${id !== state.user?.id ? html`
      <div class="form-group">
        <label class="check-label"><input type="checkbox" id="af-reset-2fa"/> Reset 2FA (lost authenticator)</label>
        <p class="field-hint">Signs this admin out. They set up a new authenticator at the next sign-in.</p>
      </div>` : ''}
      ${formError()}
    </form>
  `, html`
    <button class="btn btn-ghost" type="button" ${actionAttrs('closeModal')}>Cancel</button>
    <button class="btn btn-primary" type="submit" form="admin-form">Save</button>
  `);
  const checkPassword = wirePasswordFields(() => [value('af-name'), user.username, value('af-email')], true);
  wireRoleHelp();
  for (const field of ['af-name', 'af-email']) {
    document.getElementById(field).addEventListener('input', () => setFieldError(field, ''));
  }
  document.getElementById('admin-form').addEventListener('submit', e => { e.preventDefault(); saveAdminUser(user, checkPassword); });
}

async function saveAdminUser(user, checkPassword) {
  if (saving) return;
  const name = value('af-name').trim();
  const nameChanged = name !== (user.full_name ?? '');
  const nameProblem = nameChanged && ([...name].length < 2 || [...name].length > 100) ? 'Enter the full name (2 to 100 characters).' : '';
  const email = value('af-email').trim();
  const emailChanged = email !== (user.email ?? '');
  const emailProblem = emailChanged && !EMAIL_PATTERN.test(email) ? 'Enter a valid email address.' : '';
  setFieldError('af-name', nameProblem);
  setFieldError('af-email', emailProblem);
  if (nameProblem || emailProblem) { document.getElementById(nameProblem ? 'af-name' : 'af-email').focus(); return; }
  if (!checkPassword()) {
    showFormError('The new password does not meet every rule above.');
    document.getElementById('af-password').focus();
    return;
  }
  const payload = { id: user.id, role: value('af-role'), is_active: parseInt(value('af-active'), 10) };
  if (nameChanged) payload.full_name = name;
  if (emailChanged) payload.email = email;
  if (value('af-password')) payload.password = value('af-password');
  if (document.getElementById('af-reset-2fa')?.checked) payload.reset_totp = true;
  saving = true;
  const submit = document.querySelector('#modal-footer [type="submit"]');
  submit.disabled = true;
  try {
    const res = await post('admin_panel_update_admin_user', payload);
    if (res.ok) { modal.close(); toast('Saved', 'success'); navigate('admin-users'); }
    else showFormError(res.error || 'Could not save.');
  } finally {
    saving = false;
    if (submit.isConnected) submit.disabled = false;
  }
}

async function deleteAdminUser(id, username) {
  if (!await askInModal({ title: `Delete admin user ${username}?`, confirmLabel: 'Delete', danger: true,
    message: 'This cannot be undone.' })) return;
  const res = await post('admin_panel_delete_admin_user', { id });
  if (res.ok) { toast(`Deleted ${username}`, 'success'); navigate('admin-users'); }
  else toast(res.error || 'Failed', 'error');
}

// ── Admin sessions ────────────────────────────────────────────────────────────

const ACCOUNT_TABS = [['my-account', 'Profile'], ['sessions', 'Admin sessions']];

registerView('sessions', {
  title: 'My account',
  nav: 'my-account',
  async render() {
    const tabs = sectionTabs(ACCOUNT_TABS, 'sessions');
    const res = await get('admin_panel_active_sessions');
    if (!res.ok) return html`${tabs}<div class="empty-state">Error: ${res.error}</div>`;
    if (!res.sessions.length) return html`${tabs}<div class="empty-state">No active sessions found.</div>`;

    const rows = res.sessions.map(s => html`
      <tr class="${s.is_current ? 'current-row' : ''}">
        <td class="main" data-label="">${s.username || '—'} ${s.is_current ? html`<span class="badge badge-green">current</span>` : ''}
          <div class="row-sub ua-cell" title="${s.user_agent}">${s.user_agent}</div></td>
        <td data-label="Role">${s.role ? roleBadge(s.role) : '—'}</td>
        <td data-label="IP" class="mono">${s.ip_address}</td>
        <td data-label="2FA">${s.is_2fa_verified ? html`<span class="t-ok">verified</span>` : '—'}</td>
        <td data-label="Last active">${relTime(s.last_active_at)}</td>
        <td class="actions" data-label="">
          ${!s.is_current
            ? html`<button class="btn btn-danger btn-sm" ${actionAttrs('revokeSession', s.session_id)}>Revoke</button>` : ''}
        </td>
      </tr>
    `);

    return html`
      ${tabs}
      ${secHead('Admin sessions', `${res.sessions.length} active`)}
      <div class="ctable-wrap wide"><table class="ctable stackable">
        <thead><tr><th>Admin and browser</th><th>Role</th><th>IP</th><th>2FA</th><th>Last active</th><th></th></tr></thead>
        <tbody>${rows}</tbody></table></div>
    `;
  },
});

async function revokeSession(sessionId) {
  if (!await askInModal({ title: 'Revoke this session?', confirmLabel: 'Revoke', danger: true,
    message: 'That browser is signed out of the admin panel.' })) return;
  const res = await post('admin_panel_revoke_session', { session_id: sessionId });
  if (res.ok) { toast('Session revoked', 'success'); navigate('sessions'); }
  else toast(res.error || 'Failed', 'error');
}

// ── My account ────────────────────────────────────────────────────────────────

registerView('my-account', {
  title: 'My account',
  async render() {
    const u = state.user;
    return html`
      ${sectionTabs(ACCOUNT_TABS, 'my-account')}
      <div class="card narrow">
        <div class="card-title">Profile</div>
        <div class="detail-row"><span class="detail-label">Signed in as</span><span class="detail-value mono">${u?.username}</span></div>
        <div class="detail-row"><span class="detail-label">Email</span><span class="detail-value">${u?.email}</span></div>
        <div class="detail-row"><span class="detail-label">Role</span><span class="detail-value">${roleBadge(u?.role)}</span></div>
        <div class="detail-row"><span class="detail-label">2FA</span><span class="detail-value">
          <span class="badge badge-green">Enabled</span>
          <button class="btn btn-ghost btn-sm ml-8" ${actionAttrs('replace2fa')}>Replace authenticator</button>
        </span></div>
        <p class="hint">
          2FA is required for admin accounts. Lost your authenticator? Ask a superadmin to reset it,
          or use scripts/admin_totp.php on the server.
        </p>
      </div>
    `;
  },
});

// Replacing needs the password and a code from the current app; the old
// authenticator keeps working until the new one is confirmed.
function replace2fa() {
  modal.open('Replace authenticator', html`
    <form id="replace-2fa-form" novalidate>
      <div class="form-group">
        <label class="form-label" for="replace-2fa-password">Your password</label>
        <input class="form-input" id="replace-2fa-password" type="password" autocomplete="current-password" required/>
      </div>
      <div class="form-group">
        <label class="form-label" for="replace-2fa-code">Code from your current authenticator</label>
        <input class="form-input" id="replace-2fa-code" type="text" inputmode="numeric" maxlength="6"
               placeholder="000000" autocomplete="one-time-code" required/>
      </div>
    </form>
  `, html`
    <button class="btn btn-ghost" ${actionAttrs('closeModal')}>Cancel</button>
    <button class="btn btn-primary" type="submit" form="replace-2fa-form">Continue</button>
  `);
  document.getElementById('replace-2fa-form').addEventListener('submit', async e => {
    e.preventDefault();
    const res = await post('admin_panel_setup_totp', {
      password: document.getElementById('replace-2fa-password').value,
      current_code: document.getElementById('replace-2fa-code').value.trim(),
    }).catch(err => ({ ok: false, error: err.message }));
    if (!res.ok) { toast(res.error || 'Failed', 'error'); return; }
    showNewSecret(res.secret);
  });
  document.getElementById('replace-2fa-password').focus();
}

function showNewSecret(secret) {
  modal.open('New authenticator', html`
    <p class="secret-intro">
      Add a new account in your authenticator app and enter this setup key manually.
      Your current authenticator keeps working until you confirm.
    </p>
    <div class="setup-key">${secret}</div>
    <div class="form-group">
      <label class="form-label" for="totp-confirm-code">Code from the new app</label>
      <input class="form-input" id="totp-confirm-code" type="text" inputmode="numeric" maxlength="6" placeholder="000000"/>
    </div>
  `, html`
    <button class="btn btn-ghost" ${actionAttrs('closeModal')}>Cancel</button>
    <button class="btn btn-primary" ${actionAttrs('confirm2fa')}>Confirm &amp; switch</button>
  `);
}

async function confirm2fa() {
  const code = document.getElementById('totp-confirm-code').value.trim();
  const res  = await post('admin_panel_confirm_totp', { code });
  if (res.ok) {
    modal.close();
    const others = res.revoked_sessions ? ` ${res.revoked_sessions} other session(s) signed out.` : '';
    toast(`Authenticator replaced.${others}`, 'success');
    navigate('my-account');
  } else {
    toast(res.error || 'Invalid code', 'error');
  }
}

registerActions({
  showCreateAdminModal, editAdminUser, deleteAdminUser,
  revokeSession, replace2fa, confirm2fa,
});
