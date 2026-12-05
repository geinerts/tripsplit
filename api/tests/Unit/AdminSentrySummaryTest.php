<?php
declare(strict_types=1);
use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_admin_sentry.php';

final class AdminSentrySummaryTest extends TestCase
{
    public function test_the_request_goes_only_to_sentry_with_safe_settings(): void
    {
        self::assertSame(
            'https://de.sentry.io/api/0/organizations/splyto/issues/?query=is%3Aunresolved&statsPeriod=24h&sort=date&limit=25&project=42',
            admin_sentry_issues_url('https://de.sentry.io/', 'splyto', '42')
        );
        self::assertStringNotContainsString('project=', (string) admin_sentry_issues_url('https://sentry.io', 'splyto', ''));
        foreach ([
            ['http://sentry.io', 'splyto', ''],
            ['https://sentry.io.evil.invalid', 'splyto', ''],
            ['https://evil.invalid/sentry.io', 'splyto', ''],
            ['https://sentry.io/api', 'splyto', ''],
            ['https://sentry.io?x=1', 'splyto', ''],
            ['https://user@sentry.io', 'splyto', ''],
            ['https://sentry.io:8443', 'splyto', ''],
            ['https://sentry.io', '../projects', ''],
            ['https://sentry.io', 'Splyto', ''],
            ['https://sentry.io', 'splyto', '42&query=x'],
        ] as [$base, $org, $project]) {
            self::assertNull(admin_sentry_issues_url($base, $org, $project), "$base $org $project");
        }
    }

    public function test_the_summary_keeps_only_what_the_card_shows(): void
    {
        $now = strtotime('2026-12-05T12:00:00Z');
        $issues = [
            ['title' => 'StateError', 'culprit' => 'workspace_page.dart', 'level' => 'error', 'count' => '7', 'userCount' => 3,
                'firstSeen' => '2026-12-05T08:00:00Z', 'lastSeen' => '2026-12-05T11:00:00Z',
                'permalink' => 'https://splyto.sentry.io/issues/1/', 'metadata' => ['value' => 'secret detail']],
            ['title' => 'Old', 'culprit' => '', 'level' => '<b>', 'count' => '2', 'userCount' => 1,
                'firstSeen' => '2026-11-01T08:00:00Z', 'lastSeen' => '2026-12-05T10:00:00Z',
                'permalink' => 'https://evil.invalid/issues/2/'],
            'not an issue',
        ];
        $summary = admin_sentry_summary($issues, $now, null, 'splyto');
        self::assertSame(2, $summary['issues_24h']);
        self::assertSame(1, $summary['new_24h']);
        self::assertTrue($summary['new_complete']);
        self::assertSame('https://splyto.sentry.io/issues/?query=is%3Aunresolved&statsPeriod=24h', $summary['link']);
        self::assertSame([
            'title' => 'StateError', 'culprit' => 'workspace_page.dart', 'level' => 'error', 'events' => 7, 'users' => 3,
            'first_seen' => '2026-12-05 08:00:00', 'last_seen' => '2026-12-05 11:00:00',
            'link' => 'https://splyto.sentry.io/issues/1/',
        ], $summary['issues'][0]);
        self::assertSame('error', $summary['issues'][1]['level']);
        self::assertNull($summary['issues'][1]['link']);

        $more = admin_sentry_summary(array_fill(0, 3, $issues[0]), $now, 40, 'splyto', 2);
        self::assertSame(40, $more['issues_24h']);
        self::assertSame(3, $more['new_24h']);
        self::assertFalse($more['new_complete']);
        self::assertCount(2, $more['issues']);
        self::assertSame(0, admin_sentry_summary([], $now, null, 'splyto')['issues_24h']);
    }
}
