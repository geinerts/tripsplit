#!/usr/bin/env python3
"""Builds the daily Telegram digest in Latvian (send_daily_ops_digest.sh sends it).

The first line says whether anything needs doing. Below it: API, push, services,
scheduled jobs, backups, server load, security signals, updates and receipt AI use.
Anything wrong is listed under "Jārīkojas" with what to do. The shell script passes the
values it measured with its own tools (HTTP checks, MySQL, apt, systemctl); this script
reads job heartbeats, certificates, fail2ban and nginx logs, and the health of the update
pipeline itself (when apt last refreshed its lists, unattended-upgrades errors, expiry of
the keys that sign the apt repositories), so "no updates" can be trusted.
"""
import argparse
import datetime as dt
import glob
import json
import os
import re
import shutil
import subprocess
import tempfile
from pathlib import Path

UTC = dt.timezone.utc
MONTHS = ['janv.', 'febr.', 'marts', 'apr.', 'maijs', 'jūn.', 'jūl.', 'aug.', 'sept.', 'okt.', 'nov.', 'dec.']

# Job heartbeats (helper_ops_status.php writes the same keys): Latvian name and the age
# after which a missing run counts as late.
JOBS = {
    'push_delivery': ('Push sūtīšana', 5 * 60, 'sudo journalctl -u splyto-push-delivery -n 50'),
    'settlement_reminders': ('Norēķinu atgādinājumi', 20 * 60, 'sudo journalctl -u splyto-settlement-reminders -n 50'),
    'trip_start_reminders': ('Brauciena sākuma atgādinājumi', 26 * 3600, 'sudo journalctl -u splyto-trip-start-reminders -n 50'),
    'email_verification_cleanup': ('Neapstiprināto kontu tīrīšana', 40 * 60, 'sudo journalctl -u splyto-email-verification-cleanup -n 50'),
    'trip_report_delivery': ('Atskaišu e-pasti', 5 * 60, 'sudo journalctl -u splyto-trip-report-delivery -n 50'),
    'live_location_cleanup': ('Lokāciju tīrīšana', 5 * 60, 'sudo journalctl -u splyto-live-location-cleanup -n 50'),
    'backup': ('Nakts backups', 26 * 3600, 'skaties /var/log/splyto_backup.log'),
    'offsite_backup': ('Off-site backups', 26 * 3600, 'skaties /var/log/splyto_offsite_backup.log'),
    'backup_restore_check': ('Backupa atjaunošanas tests', 8 * 86400, 'skaties /var/log/splyto_backup_restore_check.log'),
    'image_originals_cleanup': ('Attēlu oriģinālu tīrīšana', 8 * 86400, 'sudo journalctl -u splyto-image-originals-cleanup -n 50'),
}

DISK_WARN = 80
RAM_WARN = 85
TLS_WARN_DAYS = 14
APT_STALE_HOURS = 48
APT_KEY_WARN_DAYS = 60
TELEGRAM_LIMIT = 4096
MAX_UPDATE_GROUPS = 12
MAX_OTHER_NAMES = 6

# Pending updates in plain Latvian. The first matching pattern wins, so narrower ones come
# first. Each entry: package name pattern, what it is, what installing it means for the
# server ('' = nothing to do), and whether its version number tells the reader anything.
PACKAGE_GROUPS = [
    (r'^linux-(image|generic|virtual|headers|modules|tools|cloud-tools|kvm|signed|hwe)',
     'Linux kodols', 'darbosies tikai pēc servera restarta (reboot)', False),
    (r'^(linux-firmware|intel-microcode|amd64-microcode)$',
     'Procesora un aparatūras programmatūra', 'darbosies pēc servera restarta (reboot)', False),
    (r'^(mysql-|libmysqlclient)', 'MySQL datubāze',
     'uzliekot datubāze pati pārstartējas, lietotne dažas sekundes neatbild', True),
    (r'^(php|libphp)', 'PHP (lietotnes API kods)', 'uzliekot PHP pats pārstartējas', True),
    (r'^(nginx|libnginx)', 'nginx tīmekļa serveris', 'uzliekot pats pārstartējas', True),
    (r'^(openssl|libssl)', 'OpenSSL šifrēšana (HTTPS)',
     'pēc tam jāpārstartē nginx, PHP un MySQL vai viss serveris', False),
    (r'^(libc6|libc-bin|libc-dev-bin|locales)$', 'glibc pamata bibliotēka',
     'drošāk pēc tam restartēt serveri', False),
    (r'^(systemd|libsystemd|libudev|udev|libpam-systemd|libnss-systemd)', 'systemd sistēmas pārvaldnieks',
     'drošāk pēc tam restartēt serveri', False),
    (r'^(openssh-|ssh$)', 'SSH pieeja serverim', 'atvērtais SSH savienojums nepazūd', False),
    (r'^sudo$', 'sudo (admina tiesības)', '', False),
    (r'^fail2ban', 'fail2ban (uzbrucēju bloķēšana)', '', False),
    (r'^(certbot|python3-certbot|python3-acme)', 'Certbot (HTTPS sertifikātu atjaunošana)', '', False),
    (r'^(python3|libpython3)', 'Python (servera skripti)', '', False),
    (r'^(curl|libcurl)', 'curl (tīkla pieprasījumi)', '', False),
    (r'^ca-certificates$', 'Uzticamo sertifikātu saraksts', '', False),
    (r'^(git|git-man)$', 'Git (koda izvietošana)', '', False),
    (r'^(apt|apt-utils|libapt-pkg.*|unattended-upgrades|ubuntu-pro-client.*|ubuntu-advantage-tools)$',
     'Atjauninājumu rīki (apt)', '', False),
    (r'^tzdata', 'Laika joslu dati', '', False),
]
OTHER_GROUP = 'Citas sistēmas pakotnes'

APT_LINE = re.compile(r'^(?P<name>[^/\s]+)/(?P<source>\S+)\s+(?P<new>\S+)'
                      r'(?:\s+\S+)?(?:\s+\[upgradable from: (?P<old>[^\]]+)\])?')


def ago(seconds):
    seconds = max(0, int(seconds))
    if seconds < 3600:
        return f'{max(1, seconds // 60)} min'
    if seconds < 2 * 86400:
        return f'{seconds // 3600} h'
    return f'{seconds // 86400} d'


def read_jobs(status_dir, now):
    """Per job: state (ok, late, failed, missing) and age in seconds."""
    result = {}
    for key, (_, max_age, _) in JOBS.items():
        path = Path(status_dir) / f'{key}.json'
        try:
            data = json.loads(path.read_text())
            at = dt.datetime.strptime(data['at'], '%Y-%m-%dT%H:%M:%SZ').replace(tzinfo=UTC)
        except (OSError, ValueError, KeyError, TypeError):
            result[key] = ('missing', None)
            continue
        age = (now - at).total_seconds()
        if data.get('ok') is not True:
            result[key] = ('failed', age)
        elif age > max_age:
            result[key] = ('late', age)
        else:
            result[key] = ('ok', age)
    return result


def tls_days_left(now, pattern='/etc/letsencrypt/live/*/cert.pem'):
    """Fewest days left among the server's certificates, or None."""
    lowest = None
    for path in glob.glob(pattern):
        try:
            out = subprocess.run(['openssl', 'x509', '-enddate', '-noout', '-in', path],
                                 capture_output=True, text=True, timeout=10, check=True).stdout
            end = dt.datetime.strptime(out.strip().split('=', 1)[1], '%b %d %H:%M:%S %Y %Z').replace(tzinfo=UTC)
        except (OSError, subprocess.SubprocessError, ValueError, IndexError):
            continue
        days = (end - now).days
        lowest = days if lowest is None else min(lowest, days)
    return lowest


def fail2ban_bans(now, paths=('/var/log/fail2ban.log', '/var/log/fail2ban.log.1')):
    since = now - dt.timedelta(hours=24)
    count = 0
    for path in paths:
        try:
            lines = Path(path).read_text(errors='replace').splitlines()
        except OSError:
            continue
        for line in lines:
            if ' Ban ' not in line:
                continue
            try:
                stamp = dt.datetime.strptime(line[:19], '%Y-%m-%d %H:%M:%S').replace(tzinfo=UTC)
            except ValueError:
                continue
            if stamp >= since:
                count += 1
    return count


NGINX_LINE = re.compile(r'\[(\d{2}/\w{3}/\d{4}:\d{2}:\d{2}:\d{2} [+-]\d{4})\] "[^"]*" (\d{3}) ')


def nginx_status_count(now, status='429', paths=('/var/log/nginx/access.log', '/var/log/nginx/access.log.1')):
    since = now - dt.timedelta(hours=24)
    count = 0
    for path in paths:
        try:
            handle = open(path, errors='replace')
        except OSError:
            continue
        with handle:
            for line in handle:
                match = NGINX_LINE.search(line)
                if not match or match.group(2) != status:
                    continue
                try:
                    stamp = dt.datetime.strptime(match.group(1), '%d/%b/%Y:%H:%M:%S %z')
                except ValueError:
                    continue
                if stamp >= since:
                    count += 1
    return count


def apt_list_age(now, stamp='/var/lib/apt/periodic/update-success-stamp'):
    """Seconds since apt last refreshed its package lists without errors, or None.

    apt-daily touches the stamp only when every repository answered, so a failing mirror
    or an expired repository key makes it age even though apt keeps running."""
    try:
        return max(0.0, now.timestamp() - os.stat(stamp).st_mtime)
    except OSError:
        return None


def unattended_upgrade_errors(now, path='/var/log/unattended-upgrades/unattended-upgrades.log'):
    """ERROR lines unattended-upgrades logged in the last 24 hours, or None if unreadable."""
    since = now - dt.timedelta(hours=24)
    try:
        lines = Path(path).read_text(errors='replace').splitlines()
    except OSError:
        return None
    count = 0
    for line in lines:
        if ' ERROR ' not in line:
            continue
        try:
            stamp = dt.datetime.strptime(line[:19], '%Y-%m-%d %H:%M:%S').replace(tzinfo=UTC)
        except ValueError:
            continue
        if stamp >= since:
            count += 1
    return count


SIGNED_BY = re.compile(r'(?:^Signed-By:\s*|signed-by=)(/[^\s\]]+)', re.IGNORECASE | re.MULTILINE)


def apt_keyring_files(paths=None):
    """Keyring files named by Signed-By in the apt sources."""
    if paths is None:
        paths = ['/etc/apt/sources.list'] + sorted(glob.glob('/etc/apt/sources.list.d/*.list')) \
            + sorted(glob.glob('/etc/apt/sources.list.d/*.sources'))
    found = []
    for path in paths:
        try:
            text = Path(path).read_text(errors='replace')
        except OSError:
            continue
        for match in SIGNED_BY.finditer(text):
            if match.group(1) not in found:
                found.append(match.group(1))
    return found


def signing_key_expiry(colons):
    """When a keyring stops being able to verify its repository, from gpg --with-colons.

    Returns the latest expiry (epoch) among its valid signing keys, None when one of them
    never expires, and raises ValueError when it has no usable signing key at all."""
    latest = 0
    for line in colons.splitlines():
        fields = line.split(':')
        if len(fields) < 12 or fields[0] not in ('pub', 'sub'):
            continue
        if fields[1] in ('r', 'e', 'i', 'd') or 's' not in fields[11]:
            continue
        if not fields[6]:
            return None
        latest = max(latest, int(fields[6]))
    if latest == 0:
        raise ValueError('no usable signing key')
    return latest


def apt_key_days_left(now, files=None):
    """(keyring file, days left) for the apt keyring that expires first, or None."""
    soonest = None
    with tempfile.TemporaryDirectory() as home:
        for path in apt_keyring_files() if files is None else files:
            try:
                out = subprocess.run(['gpg', '--homedir', home, '--show-keys', '--with-colons', path],
                                     capture_output=True, text=True, timeout=10, check=True).stdout
                expiry = signing_key_expiry(out)
            except (OSError, subprocess.SubprocessError, ValueError):
                days = -1  # unreadable or already expired: apt cannot verify this repository
            else:
                if expiry is None:
                    continue
                days = int((expiry - now.timestamp()) // 86400)
            if soonest is None or days < soonest[1]:
                soonest = (path, days)
    return soonest


def parse_apt_list(lines):
    """Pending updates from `apt list --upgradable` lines: dicts with name, security, old
    and new version. Lines that are not package lines are skipped."""
    updates = []
    for line in lines:
        match = APT_LINE.match(line.strip())
        if not match:
            continue
        updates.append({
            'name': match.group('name'),
            'security': '-security' in match.group('source'),
            'new': match.group('new'),
            'old': match.group('old') or '',
        })
    return updates


def package_group(name):
    """(friendly name, what installing it means, show version) for a package name."""
    for pattern, title, effect, show_version in PACKAGE_GROUPS:
        if re.match(pattern, name):
            return title, effect, show_version
    return OTHER_GROUP, '', False


def upstream_version(version):
    """8.4.7 from 8.4.7-1ubuntu24.04 or 1:8.4.7-1: the release number without the
    epoch and the distribution's packaging revision."""
    version = re.sub(r'^\d+:', '', version)
    return version.rsplit('-', 1)[0] if '-' in version else version


def describe_updates(updates):
    """One plain-Latvian line per kind of software, security fixes first."""
    groups = {}
    for update in updates:
        title, effect, show_version = package_group(update['name'])
        group = groups.setdefault(title, {'effect': effect, 'show_version': show_version,
                                          'security': False, 'names': [], 'versions': set()})
        group['security'] = group['security'] or update['security']
        group['names'].append(update['name'])
        old, new = upstream_version(update['old']), upstream_version(update['new'])
        if old and old != new:
            group['versions'].add((old, new))

    def sort_key(item):
        title, group = item
        return (not group['security'], title == OTHER_GROUP, title)

    lines = []
    ordered = sorted(groups.items(), key=sort_key)
    for title, group in ordered[:MAX_UPDATE_GROUPS]:
        version = ''
        if group['show_version'] and len(group['versions']) == 1:
            old, new = next(iter(group['versions']))
            version = f'{old} → {new}'
        if group['security']:
            kind = 'drošības labojums'
        elif version:
            kind = 'jauna versija'
        else:
            kind = 'kļūdu labojumi'
        if version:
            kind += f' {version}'
        if title == OTHER_GROUP:
            names = sorted(group['names'])
            shown = ', '.join(names[:MAX_OTHER_NAMES])
            if len(names) > MAX_OTHER_NAMES:
                shown += f' un vēl {len(names) - MAX_OTHER_NAMES}'
            text = f'{title} ({len(names)}: {shown}): {kind}'
        else:
            text = f'{title}: {kind}'
        if group['effect']:
            text += f" — {group['effect']}"
        lines.append(('🔒 ' if group['security'] else '• ') + text)
    if len(ordered) > MAX_UPDATE_GROUPS:
        lines.append(f'• un vēl {len(ordered) - MAX_UPDATE_GROUPS} grupas → apt list --upgradable')
    return lines


def security_titles(updates):
    """Friendly names of the software with pending security fixes, in a stable order."""
    titles = []
    for update in updates:
        title = package_group(update['name'])[0]
        if update['security'] and title not in titles:
            titles.append(title)
    return sorted(titles, key=lambda t: (t == OTHER_GROUP, t))


def reboot_packages(path='/var/run/reboot-required.pkgs'):
    """Packages that asked for the restart, or [] when the file is missing."""
    try:
        return [line.strip() for line in Path(path).read_text(errors='replace').splitlines() if line.strip()]
    except OSError:
        return []


def ram_percent():
    try:
        info = {}
        for line in Path('/proc/meminfo').read_text().splitlines():
            key, value = line.split(':', 1)
            info[key] = int(value.split()[0])
        return 100 * (1 - info['MemAvailable'] / info['MemTotal'])
    except (OSError, KeyError, ValueError, ZeroDivisionError):
        return None


def build_message(now, values, jobs, tls_days, bans, rate_limited, disk_percent, ram, load,
                  apt_age=None, upgrade_errors=0, apt_key=None, updates=None, reboot_pkgs=None):
    """values: measured by the shell script (strings). apt_age: seconds since apt last
    refreshed its lists (None = unknown); upgrade_errors: unattended-upgrades errors in 24 h;
    apt_key: (keyring file, days left) for the repository key that expires first;
    updates: parse_apt_list() of the pending updates (None = only the counts in values are
    known); reboot_pkgs: packages that asked for a restart."""
    issues = []

    api_ok = values.get('api_unknown') == '404' and values.get('api_me') == '401'
    if not api_ok:
        issues.append(f"API atbild nepareizi (unknown={values.get('api_unknown')}, me={values.get('api_me')}) "
                      '→ sudo systemctl status nginx php8.3-fpm mysql')

    push_ok = None
    if values.get('push_pending', '') != '':
        pending, failed, oldest = (int(values[k]) for k in ('push_pending', 'push_failed', 'push_oldest'))
        push_ok = pending < 20 and failed < 5 and oldest < 10
        if not push_ok:
            issues.append(f'Push kavējas (gaida {pending}, neizdevās {failed}, vecākais {oldest} min) '
                          '→ sudo journalctl -u splyto-push-delivery -n 50')
    else:
        issues.append('Push rindu neizdevās nolasīt → pārbaudi MySQL')

    down = [s for s in values.get('services_down', '').split(',') if s]
    if down:
        issues.append(f"Neiet: {', '.join(down)} → sudo systemctl restart {' '.join(down)}")

    jobs_ok = sum(1 for state, _ in jobs.values() if state == 'ok')
    for key, (state, age) in jobs.items():
        name, _, action = JOBS[key]
        if state == 'failed':
            issues.append(f'{name}: pēdējā reize neizdevās → {action}')
        elif state == 'late':
            issues.append(f'{name}: nav gājis {ago(age)} → {action}')
        elif state == 'missing':
            issues.append(f'{name}: nav datu → {action}')

    if disk_percent is not None and disk_percent >= DISK_WARN:
        issues.append(f'Disks aizņemts {disk_percent:.0f}% → atbrīvo vietu (vecie logi, backupi)')
    if ram is not None and ram >= RAM_WARN:
        issues.append(f'RAM aizņemta {ram:.0f}% → pārbaudi ar top')
    if tls_days is not None and tls_days < TLS_WARN_DAYS:
        issues.append(f'TLS sertifikāts beidzas pēc {tls_days} d → sudo certbot renew')

    if updates is None:
        security_updates = int(values.get('security_updates') or 0)
        total_updates = int(values.get('total_updates') or 0)
    else:
        security_updates = sum(1 for update in updates if update['security'])
        total_updates = len(updates)
    reboot = values.get('reboot_required') == 'yes'
    if security_updates > 0:
        noun = 'drošības atjauninājums nav uzlikts' if security_updates % 10 == 1 and security_updates % 100 != 11 \
            else 'drošības atjauninājumi nav uzlikti'
        what = f" ({', '.join(security_titles(updates))})" if updates else ''
        # apt, not apt-get: a new kernel comes as a new package, which apt-get upgrade keeps back.
        issues.append(f'{security_updates} {noun}{what} → sudo apt upgrade')
    if reboot:
        why = []
        for name in reboot_pkgs or []:
            title = package_group(name)[0]
            label = name if title == OTHER_GROUP else title
            if label not in why:
                why.append(label)
        why_text = f" ({', '.join(why[:4])}{' u.c.' if len(why) > 4 else ''})" if why else ''
        issues.append(f'Serverim vajag restartu{why_text} → klusā brīdī sudo reboot, pēc tam pārbaudi lapu')

    apt_stale = apt_age is None or apt_age > APT_STALE_HOURS * 3600
    if apt_age is None:
        issues.append('Nav zināms, kad apt pēdējo reizi pārbaudīja atjauninājumus '
                      '→ sudo apt-get update un skaties kļūdas')
    elif apt_stale:
        issues.append(f'apt nav varējis pārbaudīt atjauninājumus {ago(apt_age)}, saraksts var būt novecojis '
                      '→ sudo apt-get update un skaties kļūdas (repo atslēga, mirror)')
    apt_failed = [u for u in values.get('apt_failed', '').split(',') if u]
    if apt_failed:
        issues.append(f"Automātiskā atjaunināšana neizdevās ({', '.join(apt_failed)}) "
                      f'→ sudo journalctl -u {apt_failed[0]} -n 50')
    apt_timers_down = [u for u in values.get('apt_timers_down', '').split(',') if u]
    if apt_timers_down:
        issues.append(f"Automātiskā atjaunināšana izslēgta ({', '.join(apt_timers_down)}) "
                      f"→ sudo systemctl enable --now {' '.join(apt_timers_down)}")
    if upgrade_errors is None:
        issues.append('Nevar nolasīt unattended-upgrades logu → sudo ls -l /var/log/unattended-upgrades/')
    elif upgrade_errors > 0:
        issues.append(f'Automātiskajos atjauninājumos {upgrade_errors} kļūdas 24 h '
                      '→ sudo tail -n 50 /var/log/unattended-upgrades/unattended-upgrades.log')
    if apt_key is not None and apt_key[1] < APT_KEY_WARN_DAYS:
        path, days = apt_key
        when = 'ir beigusies vai nav nolasāma' if days < 0 else f'beidzas pēc {days} d'
        issues.append(f'apt repozitorija atslēga {os.path.basename(path)} {when}, pēc tam no tā '
                      f'atjauninājumi vairs nenāks → ielādē jaunu atslēgu {path} no repozitorija mājaslapas')

    date = f'{now.day}. {MONTHS[now.month - 1]}'
    lines = [f'⚠️ SPLYTO · {date} · jārīkojas ({len(issues)})' if issues else f'✅ SPLYTO · {date} · viss kārtībā']

    def mark(ok):
        return '✓' if ok else '⚠️'

    lines.append(f"API {mark(api_ok)}  Push {mark(bool(push_ok))}  Serviss {mark(not down)}  Darbi {jobs_ok}/{len(jobs)}")

    def job_age(key):
        state, age = jobs.get(key, ('missing', None))
        return 'nav datu' if age is None else f'pirms {ago(age)}' + ('' if state == 'ok' else ' ⚠️')

    lines.append(f"Backupi: lokāli {job_age('backup')} · off-site {job_age('offsite_backup')} · tests {job_age('backup_restore_check')}")
    parts = []
    if disk_percent is not None:
        parts.append(f'disks {disk_percent:.0f}%')
    if ram is not None:
        parts.append(f'RAM {ram:.0f}%')
    if load is not None:
        parts.append(f'slodze {load:.1f}'.replace('.', ','))
    lines.append('Serveris: ' + ' · '.join(parts))
    security = [f"SSH mēģinājumi {values.get('ssh_failures', '?')}", f'bloķēti {bans}', f'429: {rate_limited}']
    if tls_days is not None:
        security.append(f'TLS vēl {tls_days} d')
    lines.append('Drošība: ' + ' · '.join(security))
    if total_updates == 0 and not reboot:
        text = 'Atjauninājumi: nav'
    else:
        text = f'Atjauninājumi: {total_updates} (drošības {security_updates})'
        if reboot:
            text += ' · vajag restartu'
    if apt_age is not None:
        text += f' · pārbaudīts pirms {ago(apt_age)}' + (' ⚠️' if apt_stale else '')
    lines.append(text)
    if updates:
        lines.extend(describe_updates(updates))
    if values.get('ai_scans', '') != '':
        cost = int(values.get('ai_cost_microusd') or 0) / 1_000_000
        text = f"AI čeki: {values['ai_scans']} · ${cost:.2f}".replace('.', ',')
        if int(values.get('ai_failed') or 0) > 0:
            text += f" · kļūdas {values['ai_failed']}"
        lines.append(text)

    if issues:
        lines.append('')
        lines.append('Jārīkojas:')
        lines.extend(f'• {issue}' for issue in issues)
    message = '\n'.join(lines)
    if len(message) > TELEGRAM_LIMIT:
        message = message[:TELEGRAM_LIMIT - 1] + '…'
    return message


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--value', action='append', default=[], metavar='KEY=VALUE')
    parser.add_argument('--update', action='append', default=None, metavar='APT_LINE',
                        help='one line of apt list --upgradable; pass --update= once when none')
    parser.add_argument('--status-dir', default=os.environ.get('TRIP_OPS_STATUS_DIR', '/var/lib/splyto/status'))
    args = parser.parse_args()
    values = dict(item.split('=', 1) for item in args.value if '=' in item)
    now = dt.datetime.now(UTC)
    usage = shutil.disk_usage('/')
    load = os.getloadavg()[0] if hasattr(os, 'getloadavg') else None
    print(build_message(
        now, values, read_jobs(args.status_dir, now), tls_days_left(now), fail2ban_bans(now),
        nginx_status_count(now), 100 * usage.used / usage.total, ram_percent(), load,
        apt_list_age(now), unattended_upgrade_errors(now), apt_key_days_left(now),
        None if args.update is None else parse_apt_list(args.update), reboot_packages(),
    ))


if __name__ == '__main__':
    main()
