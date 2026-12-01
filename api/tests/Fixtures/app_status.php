<?php
declare(strict_types=1);
// Runs app_status through the real config and router. Settings and the request come
// from the environment the test passes in; no database or network is used.
$_SERVER['REQUEST_METHOD'] = getenv('FIXTURE_METHOD') ?: 'GET';
parse_str((string) getenv('FIXTURE_QUERY'), $_GET);
require __DIR__ . '/../../config.php';
require __DIR__ . '/../../lib/bootstrap.php';
if (!dispatch_api_action('app_status')) {
    echo '{"routed":false}';
}
