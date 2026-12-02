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

// Today's rates and failures are shared between requests through trip_fx_rate_recent.
$pdo->exec('CREATE TABLE trip_fx_rate_recent (rate_date DATE, from_currency CHAR(3), to_currency CHAR(3),
    rate DECIMAL(24,10) NULL, fetched_at DATETIME, PRIMARY KEY (rate_date, from_currency, to_currency))');
$today = gmdate('Y-m-d');
$now = gmdate('Y-m-d H:i:s');
$old = gmdate('Y-m-d H:i:s', time() - 7200);
$recent = $pdo->prepare('INSERT INTO trip_fx_rate_recent VALUES (:d, :f, :t, :r, :at)');
$recent->execute(['d' => $today, 'f' => 'USD', 't' => 'GBP', 'r' => 0.8, 'at' => $now]);
$recent->execute(['d' => $today, 'f' => 'USD', 't' => 'JPY', 'r' => 150, 'at' => $old]);
$recent->execute(['d' => $today, 'f' => 'USD', 't' => 'CHF', 'r' => null, 'at' => $now]);
$recent->execute(['d' => $today, 'f' => 'USD', 't' => 'SEK', 'r' => null, 'at' => $now]);
// The read budget is used up above, so these answers come without a provider call.
$out['recent_today'] = fetch_historical_fx_rate('USD', 'GBP', $today, true);
$out['recent_future'] = fetch_historical_fx_rate('USD', 'GBP', '9999-12-31', true);
try { fetch_historical_fx_rate('USD', 'CHF', $today, true); } catch (RuntimeException $error) {
    $out['recent_failure_read'] = $error->getMessage();
}
// A write asks the provider again despite a remembered failure.
try { fetch_historical_fx_rate('USD', 'SEK', $today); } catch (RuntimeException $error) {
    $out['recent_failure_write_asked_provider'] = $error->getMessage() !== 'FX rate is unavailable.';
}
// A stale rate is not used; the failed new lookup is remembered as a failure.
try { fetch_historical_fx_rate('USD', 'JPY', $today); } catch (RuntimeException $error) {
    $out['stale_refetched'] = true;
}
$out['stale_now_failure'] = $pdo->query("SELECT rate IS NULL FROM trip_fx_rate_recent WHERE to_currency = 'JPY'")
    ->fetchColumn() == 1;
$out['seconds'] = round(microtime(true) - $started, 2);
echo json_encode($out, JSON_THROW_ON_ERROR);
