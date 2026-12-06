<?php
declare(strict_types=1);

use PHPUnit\Framework\TestCase;

require_once __DIR__ . '/../../lib/helpers/helper_email.php';

/** What the admin panel learns about an account email: codes only, never the address or text. */
final class AccountEmailRecordTest extends TestCase
{
    private string|false $errorLog;

    protected function setUp(): void
    {
        // The helper also writes refusals to the PHP error log; keep test output clean.
        $this->errorLog = ini_set('error_log', '/dev/null');
    }

    protected function tearDown(): void
    {
        ini_set('error_log', (string) $this->errorLog);
    }

    public function test_accepted_email_keeps_the_resend_id(): void
    {
        $result = resend_response_result('{"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c"}');
        self::assertSame(['ok' => true, 'provider_id' => '4ef9a417-02e9-4d39-ad75-9611e0fcc33c'], $result);
        self::assertSame(['email.sent', ['kind' => 'verification', 'provider_id' => '4ef9a417-02e9-4d39-ad75-9611e0fcc33c']],
            account_email_event('verification', $result));
    }

    public function test_refused_email_keeps_status_and_error_name_but_not_the_message(): void
    {
        $result = resend_response_result('{"statusCode":422,"name":"validation_error","message":"Invalid `to` field: anna@example.com"}');
        self::assertSame(['ok' => false, 'reason' => 'rejected', 'status' => 422, 'error' => 'validation_error'], $result);
        [$type, $payload] = account_email_event('password_reset', $result);
        self::assertSame('email.failed', $type);
        self::assertSame(['kind' => 'password_reset', 'reason' => 'rejected', 'status' => 422, 'error' => 'validation_error'], $payload);
        self::assertStringNotContainsString('anna@', (string) json_encode($payload));
    }

    public function test_odd_answers_are_codes_only(): void
    {
        self::assertSame(['ok' => false, 'reason' => 'bad_response'], resend_response_result('<html>Bad gateway</html>'));
        $odd = resend_response_result('{"statusCode":500,"name":"Internal <b>error</b>"}');
        self::assertSame(['ok' => false, 'reason' => 'rejected', 'status' => 500, 'error' => null], $odd);
        self::assertSame(['ok' => true, 'provider_id' => null], resend_response_result('{"id":"<script>"}'));
        self::assertSame(['email.failed', ['kind' => 'account_deletion', 'reason' => 'network']],
            account_email_event('account_deletion', ['ok' => false, 'reason' => 'network']));
    }

    public function test_unknown_kinds_are_not_recorded(): void
    {
        self::assertNull(account_email_event('trip_report', ['ok' => true]));
        self::assertNull(account_email_event('', ['ok' => false]));
    }
}
