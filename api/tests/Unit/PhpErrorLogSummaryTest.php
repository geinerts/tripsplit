<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_php_error_log.php';

/** Today's "Server errors" card: counts and the most frequent messages of the last 24 hours. */
final class PhpErrorLogSummaryTest extends TestCase
{
    private string $file;

    protected function setUp(): void
    {
        $this->file = sys_get_temp_dir() . '/splyto-php-errors-' . bin2hex(random_bytes(6)) . '.log';
    }

    protected function tearDown(): void
    {
        foreach (['', '.1', '.2.gz'] as $suffix) {
            @unlink($this->file . $suffix);
        }
    }

    private function now(): int
    {
        return (int) strtotime('2026-12-06 13:00:00 UTC');
    }

    public function test_counts_the_last_24_hours_by_level_with_the_worst_first(): void
    {
        file_put_contents($this->file, implode("\n", [
            '[04-Dec-2026 12:00:00 UTC] PHP Warning:  too old',
            '[06-Dec-2026 10:00:00 UTC] PHP Warning:  Undefined array key "x" in /var/www/splyto/api/lib/actions/trips_actions.php on line 12',
            '[06-Dec-2026 11:00:00 UTC] PHP Warning:  Undefined array key "x" in /var/www/splyto/api/lib/actions/trips_actions.php on line 14',
            '[06-Dec-2026 12:00:00 UTC] PHP Fatal error:  Uncaught PDOException: SQLSTATE[HY000] in /var/www/splyto/api/lib/db.php:5',
            'Stack trace:',
            '#0 {main}',
            '[06-Dec-2026 12:10:00 UTC] PHP Deprecated:  Something old',
            '[06-Dec-2026 14:30:00 Europe/Riga] [email] Resend request failed (network error).',
            '',
        ]));

        $summary = php_error_log_summary($this->now(), $this->file);

        self::assertTrue($summary['available']);
        self::assertTrue($summary['complete']);
        self::assertSame(['fatal' => 1, 'warning' => 2, 'notice' => 1, 'other' => 1], $summary['counts']);
        self::assertSame(5, $summary['total']);
        self::assertSame(['fatal', 'warning', 'other', 'notice'], array_column($summary['top'], 'level'));
        // The two warnings differ only in the line number, so they are one group with the newest wording.
        self::assertSame(2, $summary['top'][1]['count']);
        self::assertStringEndsWith('on line 14', $summary['top'][1]['message']);
        self::assertSame('2026-12-06T11:00:00Z', $summary['top'][1]['last_at']);
        self::assertSame('PHP Warning: Undefined array key "x"', substr($summary['top'][1]['message'], 0, 36));
        // 14:30 in Riga is 12:30 UTC.
        self::assertSame('2026-12-06T12:30:00Z', $summary['top'][2]['last_at']);
    }

    public function test_messages_hide_addresses_ips_and_tokens_but_keep_paths(): void
    {
        $message = php_error_log_mask('[email] Resend error: {"message":"Invalid `to` field: anna.b@example.com"} from 192.168.1.20 '
            . 'hash ab12cd34ef56ab12cd34ef56ab12 in /var/www/splyto/api/lib/actions/admin_panel_system_health_action.php');
        self::assertStringNotContainsString('anna', $message);
        self::assertStringNotContainsString('192.168', $message);
        self::assertStringNotContainsString('ab12cd34', $message);
        self::assertStringContainsString('[email]', $message);
        self::assertStringContainsString('[ip]', $message);
        self::assertStringContainsString('[token]', $message);
        self::assertStringContainsString('/var/www/splyto/api/lib/actions/admin_panel_system_health_action.php', $message);
        self::assertSame(200, mb_strlen(php_error_log_mask(str_repeat('é', 500))));
    }

    public function test_reads_only_the_end_of_a_long_log(): void
    {
        $old = '[05-Dec-2026 14:00:00 UTC] PHP Notice:  ' . str_repeat('x', 200) . "\n";
        $recent = "[06-Dec-2026 12:00:00 UTC] PHP Warning:  recent\n";
        file_put_contents($this->file, str_repeat($old, 6000) . $recent);

        $summary = php_error_log_summary($this->now(), $this->file);

        self::assertSame(1, $summary['counts']['warning']);
        // The part read starts on 5 Dec at 14:00, after the window began at 13:00.
        self::assertFalse($summary['complete']);
    }

    public function test_after_a_rotation_the_window_also_reads_the_previous_file(): void
    {
        file_put_contents($this->file . '.1', implode("\n", [
            '[05-Dec-2026 10:00:00 UTC] PHP Warning:  before the window',
            '[05-Dec-2026 20:00:00 UTC] PHP Warning:  yesterday evening',
            '',
        ]));
        file_put_contents($this->file, "[06-Dec-2026 09:00:00 UTC] PHP Fatal error:  this morning\n");

        $summary = php_error_log_summary($this->now(), $this->file);

        self::assertSame(['fatal' => 1, 'warning' => 1, 'notice' => 0, 'other' => 0], $summary['counts']);
        self::assertTrue($summary['complete']);
    }

    public function test_a_fresh_log_after_a_rotation_counts_the_previous_file(): void
    {
        // Rotated a minute ago: the new file is still empty.
        file_put_contents($this->file . '.1', "[06-Dec-2026 12:00:00 UTC] PHP Warning:  just before\n");
        file_put_contents($this->file, '');

        $summary = php_error_log_summary($this->now(), $this->file);

        self::assertSame(1, $summary['counts']['warning']);
        self::assertTrue($summary['complete']);

        // With an older compressed file, entries of the window may sit there too.
        file_put_contents($this->file . '.2.gz', '');
        self::assertFalse(php_error_log_summary($this->now(), $this->file)['complete']);
    }

    public function test_a_missing_log_is_unavailable(): void
    {
        self::assertSame(['available' => false], php_error_log_summary($this->now(), $this->file));
        self::assertSame(['available' => false], php_error_log_summary($this->now(), ''));
    }
}
