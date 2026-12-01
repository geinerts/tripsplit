<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/web/splyto_share_page_text.php';
require_once __DIR__ . '/../../lib/actions/app_status_actions.php';

final class AppStatusTest extends TestCase
{
    /** @param array<string, string> $env */
    private static function call(string $query, array $env = [], string $method = 'GET'): array
    {
        $env += [
            'PATH' => (string) getenv('PATH'),
            'FIXTURE_QUERY' => $query,
            'FIXTURE_METHOD' => $method,
            'TRIP_ENV_FILE' => '/nonexistent',
        ];
        $process = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/app_status.php'],
            [1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes, null, $env);
        self::assertIsResource($process);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]);
        fclose($pipes[2]);
        proc_close($process);
        self::assertSame('', trim((string) $err));
        return json_decode((string) $out, true, 512, JSON_THROW_ON_ERROR);
    }

    public function test_decision_order(): void
    {
        self::assertSame('none', app_update_decision(100, 0, 0));
        self::assertSame('required', app_update_decision(99, 100, 200));
        self::assertSame('recommended', app_update_decision(100, 100, 200));
        self::assertSame('recommended', app_update_decision(199, 0, 200));
        self::assertSame('none', app_update_decision(200, 100, 200));
    }

    public function test_without_settings_nothing_is_asked(): void
    {
        $r = self::call('platform=ios&build=202612013');
        self::assertSame(['ok' => true, 'update' => 'none', 'min_build' => 0, 'recommended_build' => 0],
            array_diff_key($r, ['store_url' => 1]));
        self::assertStringStartsWith('https://', $r['store_url']);
    }

    public function test_each_platform_has_its_own_numbers_and_store(): void
    {
        $env = [
            'TRIP_APP_MIN_BUILD_IOS' => '202612020',
            'TRIP_APP_RECOMMENDED_BUILD_IOS' => '202612030',
            'TRIP_APP_MIN_BUILD_ANDROID' => '202612010',
            'TRIP_IOS_INSTALL_URL' => 'https://apps.apple.com/app/id1',
        ];
        $ios = self::call('platform=ios&build=202612013', $env);
        self::assertSame('required', $ios['update']);
        self::assertSame(202612020, $ios['min_build']);
        self::assertSame('https://apps.apple.com/app/id1', $ios['store_url']);
        self::assertSame('recommended', self::call('platform=ios&build=202612025', $env)['update']);
        self::assertSame('none', self::call('platform=ios&build=202612030', $env)['update']);
        $android = self::call('platform=android&build=202612013', $env);
        self::assertSame('none', $android['update']);
        self::assertStringContainsString('play.google.com', $android['store_url']);
    }

    public function test_bad_requests_are_refused(): void
    {
        self::assertSame('Invalid platform.', self::call('platform=web&build=1')['error']);
        self::assertSame('Invalid platform.', self::call('platform[]=ios&build=1')['error']);
        self::assertSame('Invalid build.', self::call('platform=ios&build=12345678901')['error']);
        self::assertSame('Invalid build.', self::call('platform=ios&build=-1')['error']);
        self::assertSame('Invalid build.', self::call('platform=android')['error']);
        self::assertSame('Method not allowed.', self::call('platform=ios&build=1', [], 'POST')['error']);
    }

    public function test_route_and_contract_exist(): void
    {
        $root = __DIR__ . '/../../';
        self::assertStringContainsString("'app_status' => 'app_status_action'",
            (string) file_get_contents($root . 'lib/http/action_router.php'));
        self::assertFileExists($root . '../docs/api/app-update.md');
    }
}
