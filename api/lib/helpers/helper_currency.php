<?php
declare(strict_types=1);

require_once __DIR__ . '/helper_currency_catalog.php';

function trip_supported_currency_codes(): array
{
    return TRIP_SUPPORTED_CURRENCY_CODES;
}

function fx_provider_supported_currency_codes(): array
{
    return TRIP_SUPPORTED_CURRENCY_CODES;
}

function currency_supported_by_fx_provider(string $code): bool
{
    $normalized = normalize_currency_code_or_default($code);
    return in_array($normalized, fx_provider_supported_currency_codes(), true);
}

function normalize_profile_currency_code_or_default($value): string
{
    $normalized = normalize_currency_code_or_default($value);
    if (!currency_supported_by_fx_provider($normalized)) {
        return default_trip_currency_code();
    }
    return $normalized;
}

function default_trip_currency_code(): string
{
    return 'EUR';
}

function normalize_currency_code($value, bool $allowEmpty = false): string
{
    $code = strtoupper(trim((string) $value));
    if ($code === '') {
        return $allowEmpty ? '' : default_trip_currency_code();
    }
    if (!preg_match('/^[A-Z]{3}$/', $code)) {
        json_out(['ok' => false, 'error' => 'Currency must be a 3-letter ISO code.'], 400);
    }

    $allowed = trip_supported_currency_codes();
    if (!in_array($code, $allowed, true)) {
        json_out(['ok' => false, 'error' => 'Unsupported currency code.'], 400);
    }

    return $code;
}

function normalize_currency_code_or_default($value): string
{
    $code = strtoupper(trim((string) $value));
    if ($code === '' || !preg_match('/^[A-Z]{3}$/', $code)) {
        return default_trip_currency_code();
    }
    return in_array($code, trip_supported_currency_codes(), true)
        ? $code
        : default_trip_currency_code();
}

function format_cents_with_currency(int $cents, string $currencyCode): string
{
    $code = normalize_currency_code($currencyCode);
    if (in_array($code, CURRENCY_CODES_WITHOUT_DECIMALS, true)) {
        return $code . ' ' . number_format($cents / 100, 0, '.', '');
    }
    return $code . ' ' . cents_to_decimal($cents);
}

function trips_currency_column_available(PDO $pdo): bool
{
    static $cached = null;
    if (is_bool($cached)) {
        return $cached;
    }

    $tripsTable = DB_TABLE_PREFIX . 'trips';
    if (!preg_match('/^[A-Za-z0-9_]+$/', $tripsTable)) {
        $cached = false;
        return $cached;
    }

    try {
        $stmt = $pdo->prepare(
            'SELECT COUNT(1)
             FROM information_schema.columns
             WHERE table_schema = DATABASE()
               AND table_name = :table_name
               AND column_name = \'currency_code\''
        );
        $stmt->execute(['table_name' => $tripsTable]);
        $cached = ((int) ($stmt->fetchColumn() ?: 0)) >= 1;
    } catch (Throwable $error) {
        $cached = false;
    }

    return $cached;
}

function expenses_currency_columns_available(PDO $pdo): bool
{
    static $cached = null;
    if (is_bool($cached)) {
        return $cached;
    }

    $expensesTable = DB_TABLE_PREFIX . 'expenses';
    if (!preg_match('/^[A-Za-z0-9_]+$/', $expensesTable)) {
        $cached = false;
        return $cached;
    }

    try {
        $stmt = $pdo->prepare(
            'SELECT COUNT(1)
             FROM information_schema.columns
             WHERE table_schema = DATABASE()
               AND table_name = :table_name
               AND column_name IN (\'currency_code\', \'source_amount\', \'fx_rate_to_trip\')'
        );
        $stmt->execute(['table_name' => $expensesTable]);
        $cached = ((int) ($stmt->fetchColumn() ?: 0)) >= 3;
    } catch (Throwable $error) {
        $cached = false;
    }

    return $cached;
}

function trip_currency_code_from_trip(array $trip): string
{
    $raw = trim((string) ($trip['currency_code'] ?? ''));
    if ($raw === '') {
        return default_trip_currency_code();
    }
    return normalize_currency_code($raw);
}

function fx_provider_base_url(): string
{
    $raw = rtrim(trim((string) FX_PROVIDER_BASE_URL), '/');
    // The old address only covers the European Central Bank's currencies, which
    // leaves out several the app offers. Existing configuration may still name it.
    if ($raw === '' || $raw === 'https://api.frankfurter.app' || $raw === 'https://api.frankfurter.dev/v1') {
        return 'https://api.frankfurter.dev/v2';
    }
    return $raw;
}

function fx_timeout_seconds(): int
{
    $raw = (int) FX_TIMEOUT_SEC;
    if ($raw < 2) {
        return 2;
    }
    if ($raw > 30) {
        return 30;
    }
    return $raw;
}

/**
 * Posts a form and returns the status with any JSON object body. Never throws on
 * an HTTP error status, because callers need to treat refusals as data.
 *
 * @return array{status:int,json:array}
 */
function http_post_form_assoc(string $url, array $fields, int $timeoutSeconds): array
{
    $ch = curl_init();
    if ($ch === false) {
        throw new RuntimeException('Failed to initialize HTTP client.');
    }
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($fields));
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_TIMEOUT, $timeoutSeconds);
    curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeoutSeconds);
    curl_setopt($ch, CURLOPT_HTTPHEADER, ['Accept: application/json']);
    curl_setopt($ch, CURLOPT_USERAGENT, 'TripSplit/1.0');
    $rawBody = curl_exec($ch);
    if ($rawBody === false) {
        curl_close($ch);
        throw new RuntimeException('HTTP request failed.');
    }
    $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    $json = json_decode((string) $rawBody, true);
    return ['status' => $status, 'json' => is_array($json) ? $json : []];
}

function http_get_json_assoc(string $url, int $timeoutSeconds): array
{
    $statusCode = 0;
    $body = '';

    if (function_exists('curl_init')) {
        $ch = curl_init();
        if ($ch === false) {
            throw new RuntimeException('Failed to initialize HTTP client.');
        }
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_TIMEOUT, $timeoutSeconds);
        curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeoutSeconds);
        curl_setopt($ch, CURLOPT_FOLLOWLOCATION, true);
        curl_setopt($ch, CURLOPT_MAXREDIRS, 2);
        curl_setopt($ch, CURLOPT_HTTPHEADER, ['Accept: application/json']);
        curl_setopt($ch, CURLOPT_USERAGENT, 'TripSplit/1.0 FX Client');
        $rawBody = curl_exec($ch);
        if ($rawBody === false) {
            $error = (string) curl_error($ch);
            curl_close($ch);
            throw new RuntimeException('FX provider request failed: ' . $error);
        }
        $statusCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);
        $body = (string) $rawBody;
    } else {
        $context = stream_context_create([
            'http' => [
                'method' => 'GET',
                'timeout' => $timeoutSeconds,
                'ignore_errors' => true,
                'header' => "Accept: application/json\r\nUser-Agent: TripSplit/1.0 FX Client\r\n",
            ],
            'ssl' => [
                'verify_peer' => true,
                'verify_peer_name' => true,
            ],
        ]);
        $rawBody = @file_get_contents($url, false, $context);
        if ($rawBody === false) {
            throw new RuntimeException('FX provider request failed.');
        }
        $body = (string) $rawBody;
        $headers = function_exists('http_get_last_response_headers')
            ? (http_get_last_response_headers() ?: [])
            : [];
        if ($headers) {
            $first = (string) $headers[0];
            if (preg_match('#\s(\d{3})\s#', $first, $matches)) {
                $statusCode = (int) $matches[1];
            }
        }
    }

    if ($statusCode >= 400) {
        throw new RuntimeException('FX provider returned HTTP ' . $statusCode . '.');
    }

    $decoded = json_decode($body, true);
    if (!is_array($decoded)) {
        throw new RuntimeException('FX provider returned invalid JSON.');
    }
    return $decoded;
}

function fx_rate_url(string $from, string $to, string $date): string
{
    return fx_provider_base_url()
        . '/rate/' . rawurlencode($from)
        . '/' . rawurlencode($to)
        . '?date=' . rawurlencode($date);
}

/**
 * Bulgaria adopted the euro on 2026-01-01 and rates for the lev stopped there, but
 * older trips can still hold it. Its fixed rate lets those convert through the euro.
 *
 * @return array{from: string, to: string, multiplier: float}|null
 */
function fx_rate_via_bgn_peg(string $from, string $to, string $date): ?array
{
    if ($date < '2026-01-01' || $from === $to) {
        return null;
    }
    $levPerEuro = 1.95583;
    if ($from === 'BGN') {
        return ['from' => 'EUR', 'to' => $to, 'multiplier' => 1 / $levPerEuro];
    }
    if ($to === 'BGN') {
        return ['from' => $from, 'to' => 'EUR', 'multiplier' => $levPerEuro];
    }
    return null;
}

/** Provider calls one read request (such as the trips list) may make for rates not yet stored. */
const FX_READ_PROVIDER_CALLS_PER_REQUEST = 20;

/**
 * Rate for $dateIso. Past days' rates never change, so they are stored in
 * fx_rate_cache once fetched and shared by every request. With $readOnlyBudget the
 * caller is a read path (trips list, totals): after FX_READ_PROVIDER_CALLS_PER_REQUEST
 * provider calls in one request it throws instead of calling the provider again, and
 * the caller shows no converted amount. Writes (adding an expense) are never limited.
 */
function fetch_historical_fx_rate(string $fromCurrency, string $toCurrency, string $dateIso, bool $readOnlyBudget = false): float
{
    $from = normalize_currency_code($fromCurrency);
    $to = normalize_currency_code($toCurrency);
    if ($from === $to) {
        return 1.0;
    }

    // A date ahead of the server's clock has no rate yet, for example just after
    // midnight in a timezone east of UTC.
    $date = min(validate_date_iso($dateIso), gmdate('Y-m-d'));
    $viaEuro = fx_rate_via_bgn_peg($from, $to, $date);
    if ($viaEuro !== null) {
        return fetch_historical_fx_rate($viaEuro['from'], $viaEuro['to'], $date, $readOnlyBudget) * $viaEuro['multiplier'];
    }
    static $memoryCache = [];
    static $failed = [];
    static $readProviderCalls = 0;
    $cacheKey = $date . '|' . $from . '|' . $to;
    if (isset($memoryCache[$cacheKey])) {
        return (float) $memoryCache[$cacheKey];
    }
    if (isset($failed[$cacheKey])) {
        throw new RuntimeException('FX rate is unavailable.');
    }
    $isPastDay = $date < gmdate('Y-m-d');
    if ($isPastDay) {
        $stored = fx_rate_cache_get($date, $from, $to);
        if ($stored !== null) {
            $memoryCache[$cacheKey] = $stored;
            return $stored;
        }
    }
    // Today's rate and recent failures are shared between requests for a short time,
    // so a trip full of today's or future-dated expenses does not ask the provider on
    // every trips list. Writes skip remembered failures: a provider blip must not stop
    // people adding expenses for long.
    $recent = fx_rate_recent_get($date, $from, $to);
    if ($recent !== null) {
        if ($recent['rate'] !== null) {
            $memoryCache[$cacheKey] = $recent['rate'];
            return $recent['rate'];
        }
        if ($readOnlyBudget) {
            $failed[$cacheKey] = true;
            throw new RuntimeException('FX rate is unavailable.');
        }
    }
    if ($readOnlyBudget) {
        if ($readProviderCalls >= FX_READ_PROVIDER_CALLS_PER_REQUEST) {
            throw new RuntimeException('FX lookups for this request are used up.');
        }
        $readProviderCalls++;
    }

    try {
        $payload = http_get_json_assoc(fx_rate_url($from, $to, $date), fx_timeout_seconds());
        $rateRaw = $payload['rate'] ?? null;
        if (!is_numeric($rateRaw)) {
            throw new RuntimeException('FX rate response is invalid.');
        }
        $rate = (float) $rateRaw;
        if ($rate <= 0) {
            throw new RuntimeException('FX rate must be positive.');
        }
    } catch (Throwable $error) {
        // Do not ask the provider again for the same rate within this request, and
        // for a while in other read requests.
        $failed[$cacheKey] = true;
        fx_rate_recent_put($date, $from, $to, null);
        throw $error;
    }

    $memoryCache[$cacheKey] = $rate;
    if ($isPastDay) {
        fx_rate_cache_put($date, $from, $to, $rate);
    } else {
        fx_rate_recent_put($date, $from, $to, $rate);
    }
    return $rate;
}

/** How long today's rate is reused before asking the provider again. */
const FX_RECENT_RATE_TTL_SEC = 3600;
/** How long read paths skip a rate the provider failed to give. */
const FX_RECENT_FAILURE_TTL_SEC = 900;

/**
 * A rate (or a failure, as rate null) stored in trip_fx_rate_recent and still fresh.
 * Null when there is none, it is too old, or the table is not reachable.
 *
 * @return array{rate: ?float}|null
 */
function fx_rate_recent_get(string $date, string $from, string $to): ?array
{
    if (!function_exists('db') || !function_exists('table_name')) {
        return null;
    }
    try {
        $stmt = db()->prepare('SELECT rate, fetched_at FROM ' . table_name('fx_rate_recent')
            . ' WHERE rate_date = :d AND from_currency = :f AND to_currency = :t');
        $stmt->execute(['d' => $date, 'f' => $from, 't' => $to]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
    } catch (Throwable $error) {
        return null;
    }
    if (!is_array($row)) {
        return null;
    }
    $fetchedAt = strtotime((string) ($row['fetched_at'] ?? '') . ' UTC');
    if ($fetchedAt === false) {
        return null;
    }
    $rate = $row['rate'] !== null && (float) $row['rate'] > 0 ? (float) $row['rate'] : null;
    $ttl = $rate !== null ? FX_RECENT_RATE_TTL_SEC : FX_RECENT_FAILURE_TTL_SEC;
    $age = time() - $fetchedAt;
    return $age >= 0 && $age < $ttl ? ['rate' => $rate] : null;
}

function fx_rate_recent_put(string $date, string $from, string $to, ?float $rate): void
{
    if (!function_exists('db') || !function_exists('table_name')) {
        return;
    }
    try {
        $table = table_name('fx_rate_recent');
        db()->prepare('REPLACE INTO ' . $table
            . ' (rate_date, from_currency, to_currency, rate, fetched_at) VALUES (:d, :f, :t, :r, :at)')
            ->execute(['d' => $date, 'f' => $from, 't' => $to,
                'r' => $rate !== null ? number_format($rate, 10, '.', '') : null,
                'at' => gmdate('Y-m-d H:i:s')]);
        if (random_int(1, 100) === 1) {
            db()->prepare('DELETE FROM ' . $table . ' WHERE fetched_at < :before')
                ->execute(['before' => gmdate('Y-m-d H:i:s', time() - 172800)]);
        }
    } catch (Throwable $error) {
        // The table is absent before its migration; the request-local memo still applies.
    }
}

/** Stored rate, or null when none is stored or the table is not reachable. */
function fx_rate_cache_get(string $date, string $from, string $to): ?float
{
    if (!function_exists('db') || !function_exists('table_name')) {
        return null;
    }
    try {
        $stmt = db()->prepare('SELECT rate FROM ' . table_name('fx_rate_cache')
            . ' WHERE rate_date = :d AND from_currency = :f AND to_currency = :t');
        $stmt->execute(['d' => $date, 'f' => $from, 't' => $to]);
        $rate = $stmt->fetchColumn();
        return $rate !== false && (float) $rate > 0 ? (float) $rate : null;
    } catch (Throwable $error) {
        return null;
    }
}

function fx_rate_cache_put(string $date, string $from, string $to, float $rate): void
{
    if (!function_exists('db') || !function_exists('table_name')) {
        return;
    }
    try {
        db()->prepare('INSERT INTO ' . table_name('fx_rate_cache')
            . ' (rate_date, from_currency, to_currency, rate) VALUES (:d, :f, :t, :r)')
            ->execute(['d' => $date, 'f' => $from, 't' => $to, 'r' => number_format($rate, 10, '.', '')]);
    } catch (Throwable $error) {
        // Stored by a concurrent request first, or the table is absent.
    }
}

function convert_amount_to_trip_currency(
    int $sourceAmountCents,
    string $sourceCurrency,
    string $tripCurrency,
    string $dateIso
): array {
    if ($sourceAmountCents <= 0) {
        json_out(['ok' => false, 'error' => 'Amount must be greater than zero.'], 400);
    }

    $from = normalize_currency_code($sourceCurrency);
    $to = normalize_currency_code($tripCurrency);
    if ($from === $to) {
        return [
            'converted_cents' => $sourceAmountCents,
            'fx_rate_to_trip' => 1.0,
        ];
    }

    try {
        $rate = fetch_historical_fx_rate($from, $to, $dateIso);
    } catch (Throwable $error) {
        json_out([
            'ok' => false,
            'error' => 'Unable to fetch FX rate for selected date. Please try again later.',
        ], 502);
    }

    $convertedCents = (int) round($sourceAmountCents * $rate);
    // The amount column is DECIMAL(12,2).
    if ($convertedCents <= 0 || $convertedCents > 999_999_999_999) {
        json_out(['ok' => false, 'error' => 'Converted amount is out of range.'], 400);
    }

    return [
        'converted_cents' => $convertedCents,
        'fx_rate_to_trip' => $rate,
    ];
}

function convert_expense_amount_to_target_currency_cents(
    int $sourceAmountCents,
    string $sourceCurrency,
    int $tripAmountCents,
    string $tripCurrency,
    string $dateIso,
    string $targetCurrency
): ?int {
    if ($sourceAmountCents <= 0 && $tripAmountCents <= 0) {
        return 0;
    }

    $from = normalize_currency_code_or_default($sourceCurrency);
    $trip = normalize_currency_code_or_default($tripCurrency);
    $target = normalize_currency_code_or_default($targetCurrency);
    $date = validate_date_iso($dateIso);

    if ($sourceAmountCents > 0 && $from === $target) {
        return $sourceAmountCents;
    }
    if ($tripAmountCents > 0 && $trip === $target) {
        return $tripAmountCents;
    }

    if ($sourceAmountCents > 0) {
        try {
            $rate = fetch_historical_fx_rate($from, $target, $date, true);
            $converted = (int) round($sourceAmountCents * $rate);
            if ($converted > 0) {
                return $converted;
            }
        } catch (Throwable $error) {
            // Fallback below to trip amount conversion if available.
        }
    }

    if ($tripAmountCents > 0) {
        try {
            $rate = fetch_historical_fx_rate($trip, $target, $date, true);
            $converted = (int) round($tripAmountCents * $rate);
            if ($converted > 0) {
                return $converted;
            }
        } catch (Throwable $error) {
            return null;
        }
    }

    return null;
}
