<?php
declare(strict_types=1);
use PHPUnit\Framework\TestCase;

final class EmailVerificationResendTest extends TestCase
{
    public function test_resends_are_limited_per_account_without_changing_the_answer(): void
    {
        $process = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/email_verification_resend.php'],
            [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
        self::assertIsResource($process);
        fclose($pipes[0]);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]); fclose($pipes[2]);
        self::assertSame(0, proc_close($process), $err . $out);
        self::assertSame('', $err);
        $r = json_decode($out, true, 512, JSON_THROW_ON_ERROR);
        foreach ($r['results'] as [$payload]) {
            self::assertSame(['ok' => true], $payload);
        }
        self::assertSame([1, 1, 2, 3, 3, 3], array_column($r['results'], 1));
        self::assertFalse($r['open']);
    }
}
