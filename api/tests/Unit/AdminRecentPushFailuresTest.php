<?php
declare(strict_types=1);
use PHPUnit\Framework\TestCase;

final class AdminRecentPushFailuresTest extends TestCase
{
    public function test_today_card_counts_only_failures_from_the_last_seven_days(): void
    {
        $process = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/admin_recent_push_failures.php'],
            [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
        self::assertIsResource($process);
        fclose($pipes[0]);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]); fclose($pipes[2]);
        self::assertSame(0, proc_close($process), $err . $out);
        self::assertSame('', $err);
        $r = json_decode($out, true, 512, JSON_THROW_ON_ERROR);
        // Two old failures are left out; sent and pending rows never count.
        self::assertSame(['failed' => 2, 'dead' => 1, 'days' => 7], $r['recent']);
        self::assertSame(['failed' => 0, 'dead' => 0, 'days' => 7], $r['empty']);
    }
}
