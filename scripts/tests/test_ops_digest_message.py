import datetime as dt
import importlib.util
from pathlib import Path
import unittest

SPEC = importlib.util.spec_from_file_location('ops_digest_message', Path(__file__).parents[1] / 'ops_digest_message.py')
digest = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(digest)

NOW = dt.datetime(2026, 12, 1, 9, 30, tzinfo=dt.timezone.utc)
GOOD = {'api_unknown': '404', 'api_me': '401', 'push_pending': '0', 'push_failed': '0', 'push_oldest': '0',
        'services_down': '', 'total_updates': '0', 'security_updates': '0', 'reboot_required': 'no',
        'ssh_failures': '474', 'ai_scans': '23', 'ai_failed': '0', 'ai_cost_microusd': '180000'}


def jobs(**overrides):
    result = {key: ('ok', 3600) for key in digest.JOBS}
    result.update(overrides)
    return result


class DigestMessageTest(unittest.TestCase):
    def build(self, values=None, job_states=None, tls=41, disk=8.0, ram=14.0, apt_age=5 * 3600,
              upgrade_errors=0, apt_key=('/etc/apt/keyrings/mysql-oracle.asc', 326)):
        return digest.build_message(NOW, values or GOOD, job_states or jobs(), tls, 37, 12, disk, ram, 0.04,
                                    apt_age, upgrade_errors, apt_key)

    def test_all_good_is_one_short_message(self):
        message = self.build()
        lines = message.splitlines()
        self.assertEqual(lines[0], '✅ SPLYTO · 1. dec. · viss kārtībā')
        self.assertIn('API ✓  Push ✓  Serviss ✓  Darbi 10/10', message)
        self.assertIn('Drošība: SSH mēģinājumi 474 · bloķēti 37 · 429: 12 · TLS vēl 41 d', message)
        self.assertIn('Atjauninājumi: nav · pārbaudīts pirms 5 h', message)
        self.assertIn('AI čeki: 23 · $0,18', message)
        self.assertNotIn('Jārīkojas', message)
        self.assertLessEqual(len(lines), 8)

    def test_problems_are_counted_and_each_says_what_to_do(self):
        values = dict(GOOD, api_me='502', services_down='php8.3-fpm', security_updates='2', total_updates='5',
                      reboot_required='yes')
        message = self.build(values, jobs(offsite_backup=('late', 30 * 3600), backup=('failed', 3600)), tls=9, disk=85)
        self.assertTrue(message.startswith('⚠️ SPLYTO · 1. dec. · jārīkojas (8)'))
        self.assertIn('Off-site backups: nav gājis 30 h → skaties /var/log/splyto_offsite_backup.log', message)
        self.assertIn('Nakts backups: pēdējā reize neizdevās', message)
        self.assertIn('Neiet: php8.3-fpm → sudo systemctl restart php8.3-fpm', message)
        self.assertIn('TLS sertifikāts beidzas pēc 9 d → sudo certbot renew', message)
        self.assertIn('Serverim vajag restartu', message)
        self.assertIn('Darbi 8/10', message)
        self.assertIn('2 drošības atjauninājumi nav uzlikti', message)
        one = self.build(dict(GOOD, security_updates='1', total_updates='1'))
        self.assertIn('1 drošības atjauninājums nav uzlikts', one)
        for line in message.split('Jārīkojas:')[1].strip().splitlines():
            self.assertIn('→', line)

    def test_missing_push_data_is_a_problem_not_a_crash(self):
        values = {k: v for k, v in GOOD.items() if not k.startswith('push_')}
        self.assertIn('Push rindu neizdevās nolasīt', self.build(values))

    def test_broken_update_pipeline_is_not_reported_as_no_updates(self):
        values = dict(GOOD, apt_failed='apt-daily-upgrade.service', apt_timers_down='apt-daily.timer')
        message = self.build(values, apt_age=3 * 86400, upgrade_errors=2,
                             apt_key=('/etc/apt/keyrings/mysql-oracle.asc', 45))
        self.assertTrue(message.startswith('⚠️ SPLYTO · 1. dec. · jārīkojas (5)'))
        self.assertIn('Atjauninājumi: nav · pārbaudīts pirms 3 d ⚠️', message)
        self.assertIn('apt nav varējis pārbaudīt atjauninājumus 3 d', message)
        self.assertIn('sudo journalctl -u apt-daily-upgrade.service -n 50', message)
        self.assertIn('sudo systemctl enable --now apt-daily.timer', message)
        self.assertIn('Automātiskajos atjauninājumos 2 kļūdas 24 h', message)
        self.assertIn('mysql-oracle.asc beidzas pēc 45 d', message)
        self.assertIn('Nav zināms, kad apt', self.build(apt_age=None))
        self.assertIn('ir beigusies vai nav nolasāma', self.build(apt_key=('/k.gpg', -1)))
        self.assertIn('Nevar nolasīt unattended-upgrades logu', self.build(upgrade_errors=None))
        self.assertNotIn('Jārīkojas', self.build(apt_key=('/k.gpg', 60)))

    def test_signing_key_expiry(self):
        mysql = ('pub:-:4096:1:B7B3B788A8D3785C:1698082010:1824293027::-:::scESC::::::23::0:\n'
                 'sub:-:4096:1:C952C9BCDC49A81A:1698082010:1824293037:::::e::::::23:\n')
        self.assertEqual(digest.signing_key_expiry(mysql), 1824293027)
        ubuntu = 'pub:-:4096:1:3B4FE6ACC0B21F32:1336770936:::-:::scSC::::::23::0:\n'
        self.assertIsNone(digest.signing_key_expiry(ubuntu))
        rotated = 'pub:e:4096:1:A:1:1700000000::-:::sc::\npub:-:4096:1:B:1:1900000000::-:::sc::\n'
        self.assertEqual(digest.signing_key_expiry(rotated), 1900000000)
        with self.assertRaises(ValueError):
            digest.signing_key_expiry('pub:e:4096:1:A:1:1700000000::-:::sc::\n')

    def test_keyring_files_and_log_reading(self):
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            sources = Path(tmp) / 'mysql.sources'
            sources.write_text('Types: deb\nURIs: https://repo.mysql.com/apt/ubuntu\nSigned-By: /etc/apt/keyrings/mysql.asc\n')
            listing = Path(tmp) / 'x.list'
            listing.write_text('deb [arch=amd64 signed-by=/usr/share/keyrings/x.gpg] https://x noble main\n')
            self.assertEqual(digest.apt_keyring_files([str(sources), str(listing)]),
                             ['/etc/apt/keyrings/mysql.asc', '/usr/share/keyrings/x.gpg'])
            log = Path(tmp) / 'uu.log'
            log.write_text('2026-12-01 06:00:00,1 ERROR dpkg failed\n2026-11-29 06:00:00,1 ERROR old\n'
                           '2026-12-01 06:00:01,1 INFO All upgrades installed\n')
            self.assertEqual(digest.unattended_upgrade_errors(NOW, str(log)), 1)
            self.assertIsNone(digest.unattended_upgrade_errors(NOW, str(Path(tmp) / 'missing.log')))

    def test_job_reading(self):
        self.assertEqual(digest.ago(90), '1 min')
        self.assertEqual(digest.ago(5 * 3600), '5 h')
        self.assertEqual(digest.ago(3 * 86400), '3 d')


if __name__ == '__main__':
    unittest.main()
