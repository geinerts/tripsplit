<?php
declare(strict_types=1);
use PHPUnit\Framework\TestCase;

// PUSH_QUEUE_MAX_PENDING_PER_USER; the fixture runs in its own process.
const PUSH_CAP_FOR_TEST = 50;

final class PushQueueFairnessTest extends TestCase
{
    public function test_no_device_no_row_and_a_flood_does_not_hold_back_others(): void
    {
        $process = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/push_queue_fairness.php'],
            [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
        self::assertIsResource($process);
        fclose($pipes[0]);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]); fclose($pipes[2]);
        self::assertSame(0, proc_close($process), $err . $out);
        self::assertSame('', $err);
        $r = json_decode($out, true, 512, JSON_THROW_ON_ERROR);
        self::assertSame(0, $r['queued_without_device']);
        // Each recipient's oldest due push first, then the flooder's next ones by id.
        self::assertSame([1, 2, 3, 1, 1], $r['first_batch_users']);
        self::assertSame(PUSH_CAP_FOR_TEST, $r['user1_rows']);
        self::assertSame([1, PUSH_CAP_FOR_TEST + 1, PUSH_CAP_FOR_TEST + 2, 3, 4], $r['first_batch_ids']);
    }
}
