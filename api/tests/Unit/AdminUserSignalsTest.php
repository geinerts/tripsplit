<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

final class AdminUserSignalsTest extends TestCase
{
    public function test_users_show_sign_in_methods_platforms_and_verification_without_password_data(): void
    {
        $r = $this->runFixture();
        $users = array_column($r['users'], null, 'id');

        self::assertSame(['email'], $users[1]['sign_in_methods']);
        self::assertSame(['android', 'ios'], $users[1]['platforms']);
        self::assertTrue($users[1]['email_verified']);
        self::assertSame(['apple'], $users[2]['sign_in_methods']);
        self::assertSame([], $users[2]['platforms']);
        self::assertFalse($users[2]['email_verified']);
        self::assertSame(['email', 'google'], $users[3]['sign_in_methods']);
        self::assertSame([], $users[4]['sign_in_methods']);
        self::assertSame(['google'], $users[5]['sign_in_methods']);
        self::assertSame(['email'], $users[6]['sign_in_methods']);
        foreach ($users as $user) {
            self::assertArrayNotHasKey('has_password_login', $user);
            self::assertArrayNotHasKey('password_hash', $user);
        }
        self::assertSame([], $r['empty']);
    }

    public function test_email_filter_lists_exactly_the_users_with_the_email_badge(): void
    {
        $r = $this->runFixture();

        // Apple/Google sign-ups (2, 5) have a placeholder hash but are not email accounts.
        self::assertSame([1, 3, 6], $r['email_filter']);
        self::assertSame($this->idsWithEmailBadge($r['users']), $r['email_filter']);

        // Before the has_password column exists, a hash counts only without a linked provider.
        self::assertSame([1, 6], $r['legacy_email_filter']);
        self::assertSame($this->idsWithEmailBadge($r['legacy_users']), $r['legacy_email_filter']);
    }

    private function runFixture(): array
    {
        $p = proc_open([PHP_BINARY, __DIR__ . '/../Fixtures/admin_user_signals.php'],
            [1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
        self::assertIsResource($p);
        $out = stream_get_contents($pipes[1]);
        $err = stream_get_contents($pipes[2]);
        fclose($pipes[1]); fclose($pipes[2]);
        self::assertSame(0, proc_close($p), $err . $out);
        return json_decode($out, true, 512, JSON_THROW_ON_ERROR);
    }

    private function idsWithEmailBadge(array $users): array
    {
        $ids = array_column(array_filter($users,
            static fn(array $u): bool => in_array('email', $u['sign_in_methods'], true)), 'id');
        sort($ids);
        return $ids;
    }
}
