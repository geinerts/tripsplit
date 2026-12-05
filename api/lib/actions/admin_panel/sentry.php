<?php
declare(strict_types=1);

// Read-only Sentry summary for the ops Today page (docs/api/admin-panel-users.md).

require_once __DIR__ . '/../../helpers/helper_admin_sentry.php';

function admin_panel_sentry_summary_action(): void
{
    $sess = require_admin_role(...admin_roles_ops());
    if (SENTRY_API_TOKEN === '' || SENTRY_ORG === '') {
        json_out(['ok' => true, 'configured' => false]);
    }
    $url = admin_sentry_issues_url(SENTRY_API_BASE, SENTRY_ORG, SENTRY_PROJECT_ID);
    if ($url === null) {
        error_log('Sentry summary: TRIP_SENTRY_API_BASE, TRIP_SENTRY_ORG or TRIP_SENTRY_PROJECT_ID is invalid.');
        json_out(['ok' => true, 'configured' => true, 'available' => false, 'error' => 'settings_invalid']);
    }
    // Each call reaches Sentry; the panel asks once per Today visit.
    enforce_rate_limit(db(), 'admin_sentry_summary', (string) ((int) $sess['admin_user_id']), 60, 900);

    $hits = null;
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_HTTPHEADER => ['Authorization: Bearer ' . SENTRY_API_TOKEN, 'Accept: application/json'],
        CURLOPT_CONNECTTIMEOUT => 3,
        CURLOPT_TIMEOUT => 5,
        CURLOPT_FOLLOWLOCATION => false,
        CURLOPT_PROTOCOLS => CURLPROTO_HTTPS,
        CURLOPT_HEADERFUNCTION => static function ($ch, string $line) use (&$hits): int {
            if (preg_match('/^x-hits:\s*(\d+)/i', $line, $match)) {
                $hits = (int) $match[1];
            }
            return strlen($line);
        },
    ]);
    $body = curl_exec($ch);
    $status = (int) curl_getinfo($ch, CURLINFO_RESPONSE_CODE);
    $curlError = curl_errno($ch);
    curl_close($ch);

    $issues = is_string($body) ? json_decode($body, true) : null;
    if ($curlError !== 0 || $status !== 200 || !is_array($issues) || !array_is_list($issues)) {
        // The status only; the body or the request could hold the token.
        error_log('Sentry summary failed: HTTP ' . $status . ', curl ' . $curlError);
        json_out(['ok' => true, 'configured' => true, 'available' => false,
            'error' => in_array($status, [401, 403], true) ? 'token_rejected' : 'unavailable']);
    }
    json_out(['ok' => true] + admin_sentry_summary($issues, time(), $hits, SENTRY_ORG));
}
