// Splyto admin panel entry. Every module import carries the same ?v= as this
// file in index.html (Cloudflare caches static files); bump them together.
import './js/views/dashboard.js?v=28';
import './js/views/users.js?v=28';
import './js/views/features.js?v=28';
import './js/views/premium.js?v=28';
import './js/views/operations.js?v=28';
import './js/views/logs.js?v=28';
import './js/views/admin.js?v=28';
import { boot } from './js/auth.js?v=28';

boot();
