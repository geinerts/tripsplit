<?php
declare(strict_types=1);
use PHPUnit\Framework\TestCase;

final class FxRateCacheTest extends TestCase
{
    public function test_past_rates_are_stored_and_read_paths_have_a_provider_budget(): void
    {
        $process = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/fx_rate_cache.php'],
            [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
        self::assertIsResource($process);
        fclose($pipes[0]);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]); fclose($pipes[2]);
        self::assertSame(0, proc_close($process), $err . $out);
        self::assertSame('', $err);
        $r = json_decode($out, true, 512, JSON_THROW_ON_ERROR);
        self::assertSame(0.9, $r['stored']);
        self::assertSame(900, $r['stored_cents']);
        self::assertSame(20, $r['provider_calls_before_budget']);
        self::assertTrue($r['budget_reached']);
        self::assertNull($r['read_after_budget']);
        self::assertSame('FX rate is unavailable.', $r['failed_memo']);
        self::assertSame(0.8, $r['recent_today']);
        self::assertSame(0.8, $r['recent_future']);
        self::assertSame('FX rate is unavailable.', $r['recent_failure_read']);
        self::assertTrue($r['recent_failure_write_asked_provider']);
        self::assertTrue($r['stale_refetched']);
        self::assertTrue($r['stale_now_failure']);
    }
}
