<?php
declare(strict_types=1);

use PHPUnit\Framework\Attributes\DataProvider;
use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../config/config_auth_logging_rate.php';

/**
 * Rate limits count an IPv6 client by its /64 (2026-12-02): one home line or
 * server owns a whole /64, so per-address buckets gave it unlimited attempts.
 */
final class RateLimitIpKeyTest extends TestCase
{
    public static function subjects(): iterable
    {
        yield 'ipv4 unchanged' => ['192.0.2.1', '192.0.2.1'];
        yield 'ipv6 masked to /64' => ['2001:db8:1:2:aaaa:bbbb:cccc:dddd', '2001:db8:1:2::/64'];
        yield 'same /64 shares a key' => ['2001:DB8:1:2::1', '2001:db8:1:2::/64'];
        yield 'ipv4-mapped is ipv4' => ['::ffff:192.0.2.7', '192.0.2.7'];
        yield 'email|ipv6' => ['owner@example.invalid|2001:db8::5', 'owner@example.invalid|2001:db8::/64'];
        yield 'admin name|ipv6' => ['name:owner|2001:db8:0:9::1', 'name:owner|2001:db8:0:9::/64'];
        yield 'account|ipv4' => ['7|192.0.2.1', '7|192.0.2.1'];
        yield 'not an address' => ['name:a:b', 'name:a:b'];
        yield 'plain id' => ['42', '42'];
    }

    #[DataProvider('subjects')]
    public function test_subject_is_normalised(string $subject, string $expected): void
    {
        self::assertSame($expected, rate_limit_subject($subject));
    }

    public function test_different_64s_stay_apart(): void
    {
        self::assertNotSame(rate_limit_subject('2001:db8:0:1::1'), rate_limit_subject('2001:db8:0:2::1'));
    }
}
