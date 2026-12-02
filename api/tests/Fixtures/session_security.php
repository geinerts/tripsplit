<?php
declare(strict_types=1);
require __DIR__ . '/session_harness.php';
$pdo = credentials_test_db();
reset_session_schema($pdo);
$accessToken = create_access_token_for_user(1, 1);
$otherToken = create_access_token_for_user(2, 3);
$scenario = $argv[1];
$result = ['before' => resolve_user_id_from_access_token($accessToken)];
switch ($scenario) {
    case 'reset':
    case 'delete':
        $result['response'] = session_event($scenario === 'reset' ? 'reset' : 'delete');
        $result['refresh'] = rotate_refresh_token($pdo, str_repeat('1', 96));
        break;
    case 'logout':
        revoke_refresh_token($pdo, str_repeat('1', 96));
        break;
    case 'logout_push':
        // Production loads this through helper_push.php; the harness stubs the table check.
        require_once __DIR__ . '/../../lib/helpers/push/push_tokens.php';
        // The app sends its push token; one of another account must stay on.
        $pdo->exec('ALTER TABLE trip_push_tokens ADD COLUMN push_token TEXT NULL');
        $setToken = $pdo->prepare('UPDATE trip_push_tokens SET push_token = ? WHERE user_id = ?');
        foreach ([1, 2] as $tokenUserId) {
            $setToken->execute(['device-token-of-user-' . $tokenUserId, $tokenUserId]);
        }
        logout_refresh_session($pdo, str_repeat('1', 96), 'device-token-of-user-2');
        $result['other_push_after_foreign'] = (int) $pdo->query('SELECT is_active FROM trip_push_tokens WHERE user_id = 2')->fetchColumn();
        logout_refresh_session($pdo, str_repeat('1', 96), 'device-token-of-user-1');
        $result['own_push'] = (int) $pdo->query('SELECT is_active FROM trip_push_tokens WHERE user_id = 1')->fetchColumn();
        break;
    case 'push_session':
        // Push tokens follow the session that registered them (docs/api/session-revocation.md).
        require_once __DIR__ . '/../../lib/helpers/push/push_tokens.php';
        require_once __DIR__ . '/../../lib/helpers/push/push_queue.php';
        function push_table_column_available(PDO $pdo, string $table, string $column): bool { return true; }
        function push_tokens_locale_column_available(PDO $pdo): bool { return false; }
        function push_max_tokens_per_user(): int { return 5; }
        foreach (['provider TEXT', 'platform TEXT', 'push_token TEXT', 'device_uid TEXT', 'app_bundle TEXT',
            'last_seen_at DATETIME NULL', 'session_id INT NULL'] as $column) {
            $pdo->exec('ALTER TABLE trip_push_tokens ADD COLUMN ' . $column);
        }
        $concat = $pdo->getAttribute(PDO::ATTR_DRIVER_NAME) === 'mysql' ? "CONCAT('device-', id)" : "'device-' || id";
        $pdo->exec('UPDATE trip_push_tokens SET push_token = ' . $concat);
        $pdo->exec("INSERT INTO trip_push_tokens (user_id, push_token) VALUES (1, 'legacy-unbound'), (1, 'stolen-session')");
        // A session that has since expired registered 'stolen-session'.
        $pdo->exec("INSERT INTO trip_refresh_tokens (id, user_id, token_hash, expires_at)
            VALUES (900, 1, 'x', '2000-01-01 00:00:00')");
        push_bind_token_to_session($pdo, 1, 'stolen-session', 900);
        push_bind_token_to_session($pdo, 1, 'device-1', access_token_session_id($accessToken));
        $live = static function () use ($pdo): array {
            $tokens = array_column(load_active_push_tokens($pdo, 1), 'push_token');
            sort($tokens);
            return $tokens;
        };
        $result['push_bound_sid'] = (int) $pdo->query("SELECT session_id FROM trip_push_tokens WHERE push_token = 'device-1'")->fetchColumn();
        $result['push_before'] = $live();
        $rotated = rotate_refresh_token($pdo, str_repeat('1', 96));
        $newSid = access_token_session_id($rotated['auth']['access_token']);
        $result['push_moved'] = $newSid > 1
            && (int) $pdo->query("SELECT session_id FROM trip_push_tokens WHERE push_token = 'device-1'")->fetchColumn() === $newSid;
        $result['push_after_rotate'] = $live();
        revoke_refresh_token($pdo, $rotated['auth']['refresh_token']);
        $result['push_after_logout'] = $live();
        $pdo->exec("DELETE FROM trip_push_tokens WHERE push_token = 'legacy-unbound'");
        $result['push_has_live_token'] = push_user_has_active_token($pdo, 1);
        break;
    case 'rotate':
        $rotated = rotate_refresh_token($pdo, str_repeat('1', 96));
        $result['new_access'] = resolve_user_id_from_access_token($rotated['auth']['access_token']);
        $result['replay'] = rotate_refresh_token($pdo, str_repeat('1', 96));
        break;
    case 'expired':
        $pdo->exec("UPDATE trip_refresh_tokens SET expires_at='2000-01-01 00:00:00' WHERE id=1");
        break;
    case 'wrong_owner':
        $accessToken = create_access_token_for_user(1, 3);
        break;
    case 'legacy':
        $payload = json_decode(base64url_decode(explode('.', $accessToken)[0]), true);
        unset($payload['sid']);
        $encoded = base64url_encode(json_encode($payload));
        $accessToken = $encoded . '.' . hash_hmac('sha256', $encoded, auth_access_token_secret());
        $rotated = rotate_refresh_token($pdo, str_repeat('1', 96));
        $result['new_access'] = resolve_user_id_from_access_token($rotated['auth']['access_token']);
        break;
    case 'password_change':
        $requestBody = ['email'=>'owner@example.invalid', 'current_password'=>' Current-password-123 ',
            'password'=>'Replacement-password-456'];
        $result['response'] = credential_test_response(fn()=>change_profile_password($pdo, 1, $requestBody));
        $result['new_access'] = resolve_user_id_from_access_token($result['response']['payload']['auth']['access_token']);
        break;
    case 'stale_sensitive_request':
        $admitted = get_me();
        session_event('reset');
        $requestBody = ['email'=>'owner@example.invalid', 'current_password'=>'Replacement-password-456',
            'password'=>'Another-password-789'];
        $result['response'] = credential_test_response(fn()=>change_profile_password($pdo, $admitted['id'], $requestBody));
        break;
    case 'session_limit':
        for ($i=0; $i<AUTH_MAX_ACTIVE_SESSIONS; $i++) issue_auth_payload($pdo, 1);
        break;
    default: throw new RuntimeException('Unknown scenario');
}
$result['after'] = resolve_user_id_from_access_token($accessToken);
$result['other'] = resolve_user_id_from_access_token($otherToken);
$result['open'] = $pdo->inTransaction();
echo json_encode($result, JSON_THROW_ON_ERROR);
