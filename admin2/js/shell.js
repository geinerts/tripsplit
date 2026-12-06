// The signed-in frame: sidebar by role, topbar clock and user search.
import { navigate } from './core/router.js?v=30';
import { can, state } from './core/state.js?v=30';

function updateClock() {
  const el = document.getElementById('topbar-time');
  if (!el) return;
  const now = new Date();
  const days = ['Sun','Mon','Tue','Wed','Thu','Fri','Sat'];
  const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  el.textContent = `${days[now.getDay()]}, ${now.getDate()} ${months[now.getMonth()]} · ${String(now.getHours()).padStart(2,'0')}:${String(now.getMinutes()).padStart(2,'0')}`;
}
updateClock();
setInterval(updateClock, 30_000);

export function showApp() {
  document.getElementById('auth-screen').classList.remove('visible');
  document.getElementById('app').hidden = false;
  if (!state.user) return;
  const show = (id, ...roles) => { document.getElementById(id).hidden = !can(...roles); };
  show('nav-premium', 'superadmin', 'admin');
  show('nav-features', 'superadmin', 'admin');
  show('nav-system', 'superadmin', 'admin', 'ops');
  show('nav-logs', 'superadmin', 'admin', 'ops');
  show('nav-admin-users', 'superadmin');
  document.getElementById('sidebar-avatar').textContent = state.user.username.slice(0, 2).toUpperCase();
  document.getElementById('sidebar-username').textContent = state.user.username;
  document.getElementById('sidebar-role').textContent     = state.user.role;
}

// "/" focuses the user search from anywhere except while typing.
document.addEventListener('keydown', e => {
  if (e.key !== '/' || e.metaKey || e.ctrlKey || e.altKey) return;
  const target = e.target;
  if (target.closest?.('input, textarea, select, [contenteditable="true"]')) return;
  if (document.getElementById('modal-backdrop')?.classList.contains('open')) return;
  const input = document.getElementById('global-search-input');
  if (!input || input.offsetParent === null) return;
  e.preventDefault();
  input.focus();
});

// Find a user from any page: a number (optionally #12) opens that user, text searches names and emails.
document.getElementById('global-search').addEventListener('submit', e => {
  e.preventDefault();
  const input = document.getElementById('global-search-input');
  const query = input.value.trim();
  if (!query) return;
  const id = /^#?(\d+)$/.exec(query)?.[1];
  input.value = '';
  input.blur();
  if (id) navigate('users', { id });
  else navigate('users', { q: query });
});
