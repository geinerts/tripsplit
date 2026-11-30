<?php
declare(strict_types=1);
// Past FX rates are stored once and shared; read paths make a bounded number of
// provider calls per request (helper_currency.php). The provider address points at a
// closed local port, so any real provider call fails at once and is counted.
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
error_reporting(E_ALL & ~E_DEPRECATED); // curl_close() notice on PHP 8.5 only
define('FX_PROVIDER_BASE_URL', 'http://127.0.0.1:9');
define('FX_TIMEOUT_SEC', 1);
require __DIR__ . '/../../config/config_user_validation.php';
require __DIR__ . '/../../lib/helpers/helper_currency.php';
function table_name(string $key): string { return 'trip_' . $key; }
function db(): PDO { return $GLOBALS['pdo']; }

$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec('CREATE TABLE trip_fx_rate_cache (rate_date DATE, from_currency CHAR(3), to_currency CHAR(3), rate DECIMAL(24,10),
    PRIMARY KEY (rate_date, from_currency, to_currency))');
$pdo->exec("INSERT INTO trip_fx_rate_cache VALUES ('2025-06-01','USD','EUR',0.9)");
$out = [];

// A stored past rate is used without asking the provider.
$out['stored'] = fetch_historical_fx_rate('USD', 'EUR', '2025-06-01', true);
$out['stored_cents'] = convert_expense_amount_to_target_currency_cents(1000, 'USD', 0, 'USD', '2025-06-01', 'EUR');

// Read paths stop after the per-request budget of provider calls.
$started = microtime(true);
$calls = 0;
$budgetMessage = null;
for ($day = 1; $day <= FX_READ_PROVIDER_CALLS_PER_REQUEST + 5; $day++) {
    try {
        fetch_historical_fx_rate('USD', 'EUR', sprintf('2025-01-%02d', $day), true);
    } catch (RuntimeException $error) {
        if (str_contains($error->getMessage(), 'used up')) {
            $budgetMessage = $error->getMessage();
            break;
        }
        $calls++;
    }
}
$out['provider_calls_before_budget'] = $calls;
$out['budget_reached'] = $budgetMessage !== null;
// The read conversion gives no amount instead of calling the provider again.
$out['read_after_budget'] = convert_expense_amount_to_target_currency_cents(1000, 'USD', 0, 'USD', '2025-02-01', 'EUR');
// A failed rate is not asked for again in the same request, even on a write path.
try { fetch_historical_fx_rate('USD', 'EUR', '2025-01-01'); } catch (RuntimeException $error) {
    $out['failed_memo'] = $error->getMessage();
}
$out['seconds'] = round(microtime(true) - $started, 2);
echo json_encode($out, JSON_THROW_ON_ERROR);
