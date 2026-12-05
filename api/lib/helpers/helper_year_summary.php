<?php
declare(strict_types=1);

/** Past rates don't change, so they are kept once fetched. Throws when no rate is available. */
function year_summary_fx_rate(PDO $pdo, string $from, string $to, string $date): float
{
    if ($from === $to) {
        return 1.0;
    }
    $table = table_name('fx_rate_cache');
    try {
        $stmt = $pdo->prepare('SELECT rate FROM ' . $table . ' WHERE rate_date = :d AND from_currency = :f AND to_currency = :t');
        $stmt->execute(['d' => $date, 'f' => $from, 't' => $to]);
        $cached = $stmt->fetchColumn();
        if ($cached !== false && (float) $cached > 0) {
            return (float) $cached;
        }
    } catch (PDOException $error) {
        // The table arrives with the migration; rates can still be fetched.
    }
    $rate = fetch_historical_fx_rate($from, $to, $date);
    try {
        $pdo->prepare('INSERT INTO ' . $table . ' (rate_date, from_currency, to_currency, rate) VALUES (:d, :f, :t, :r)')
            ->execute(['d' => $date, 'f' => $from, 't' => $to, 'r' => number_format($rate, 10, '.', '')]);
    } catch (PDOException $error) {
        // A concurrent request stored it first, or the table is absent.
    }
    return $rate;
}

/** Number of days covered by inclusive [from, to] date ranges, counting overlaps once. */
function year_summary_days(array $ranges): int
{
    usort($ranges, static fn(array $a, array $b): int => $a[0] <=> $b[0]);
    $days = 0;
    $currentEnd = null;
    foreach ($ranges as [$from, $to]) {
        $start = strtotime($from . ' UTC');
        $end = strtotime(max($from, $to) . ' UTC');
        if ($start === false || $end === false) {
            continue;
        }
        if ($currentEnd !== null && $start <= $currentEnd) {
            $start = $currentEnd + 86400;
        }
        if ($end >= $start) {
            $days += (int) (($end - $start) / 86400) + 1;
            $currentEnd = $end;
        }
    }
    return $days;
}

/**
 * The account's share of one expense in $currency, like Home: from the expense's own
 * currency at its date, falling back to the trip currency. Null when no rate is available.
 */
function year_summary_share_cents(array $row, string $tripCurrency, string $currency, callable $rate): ?int
{
    $owed = (int) ($row['owed_cents'] ?? 0);
    if ($owed <= 0) {
        return 0;
    }
    $date = (string) $row['expense_date'];
    $tripCents = decimal_to_cents($row['amount'] ?? 0);
    $sourceCents = decimal_to_cents($row['source_amount'] ?? 0);
    $source = strtoupper(trim((string) ($row['currency_code'] ?? ''))) ?: $tripCurrency;
    if ($tripCents <= 0) {
        $tripCents = $owed;
    }
    $attempts = [];
    if ($sourceCents > 0) {
        $attempts[] = [$source, $sourceCents];
    }
    if ($sourceCents <= 0 || $source !== $tripCurrency) {
        $attempts[] = [$tripCurrency, $tripCents];
    }
    foreach ($attempts as [$from, $cents]) {
        try {
            $factor = $from === $currency ? 1.0 : (float) $rate($from, $currency, $date);
        } catch (Throwable $error) {
            continue;
        }
        if ($factor > 0) {
            // The share keeps its part of the expense, whichever amount was converted.
            return (int) round($cents * $factor * $owed / $tripCents);
        }
    }
    return null;
}

/**
 * The days of a trip inside $year as [from, to], or null when it has none. A trip without a
 * start date uses its expense dates in the year. The finish date never decides the year.
 */
function year_summary_trip_range(array $trip, ?string $firstExpense, ?string $lastExpense, int $year): ?array
{
    $yearFrom = $year . '-01-01';
    $yearTo = $year . '-12-31';
    $from = substr((string) ($trip['date_from'] ?? ''), 0, 10);
    if ($from !== '') {
        $to = substr((string) ($trip['date_to'] ?? ''), 0, 10) ?: $from;
        $to = max($from, $to);
    } elseif ($firstExpense !== null && $lastExpense !== null) {
        [$from, $to] = [$firstExpense, $lastExpense];
    } else {
        return null;
    }
    if ($to < $yearFrom || $from > $yearTo) {
        return null;
    }
    return [max($from, $yearFrom), min($to, $yearTo)];
}

/** $rate(from, to, date) is injected so tests never reach the rate provider. */
function year_summary_build(PDO $pdo, int $userId, int $year, string $currency, callable $rate): array
{
    $yearFrom = $year . '-01-01';
    $yearTo = $year . '-12-31';
    $currency = strtoupper($currency);
    $stmt = $pdo->prepare('SELECT t.* FROM ' . table_name('trip_members') . ' tm JOIN ' . table_name('trips')
        . ' t ON t.id = tm.trip_id WHERE tm.user_id = :user ORDER BY t.id');
    $stmt->execute(['user' => $userId]);
    $memberTrips = $stmt->fetchAll();

    $rangeStmt = $pdo->prepare('SELECT MIN(expense_date) AS first_day, MAX(expense_date) AS last_day FROM '
        . table_name('expenses') . ' WHERE trip_id = :trip AND expense_date >= :from AND expense_date <= :to');
    $sharesStmt = $pdo->prepare('SELECT e.id, e.amount, e.currency_code, e.source_amount, e.category, e.expense_date, p.owed_cents FROM '
        . table_name('expenses') . ' e JOIN ' . table_name('expense_participants') . ' p ON p.expense_id = e.id'
        . ' WHERE e.trip_id = :trip AND p.user_id = :user AND e.expense_date >= :from AND e.expense_date <= :to');
    $companionStmt = $pdo->prepare('SELECT u.id, u.nickname FROM ' . table_name('trip_members') . ' tm JOIN '
        . table_name('users') . ' u ON u.id = tm.user_id WHERE tm.trip_id = :trip AND tm.user_id <> :user AND u.account_status = "active"');

    $tripCount = 0;
    $expenseCount = 0;
    $totalCents = 0;
    $complete = true;
    $ranges = [];
    $categoryCents = [];
    $biggest = null;
    $companions = [];
    $countries = [];
    $cities = [];
    $addPlace = static function (string $code, string $country, string $city) use (&$countries, &$cities): void {
        $code = strtoupper(trim($code));
        $country = trim($country);
        $city = trim($city);
        if ($code !== '' && !isset($countries[$code])) {
            $countries[$code] = $country !== '' ? $country : $code;
        }
        if ($city !== '') {
            $cities[$code . '|' . mb_strtolower($city)] = $city;
        }
    };

    foreach ($memberTrips as $trip) {
        $tripId = (int) $trip['id'];
        $rangeStmt->execute(['trip' => $tripId, 'from' => $yearFrom, 'to' => $yearTo]);
        $span = $rangeStmt->fetch() ?: [];
        $first = isset($span['first_day']) ? substr((string) $span['first_day'], 0, 10) : null;
        $last = isset($span['last_day']) ? substr((string) $span['last_day'], 0, 10) : null;
        $range = year_summary_trip_range($trip, $first ?: null, $last ?: null, $year);
        if ($range === null) {
            continue;
        }
        $tripCount++;
        $ranges[] = $range;

        foreach (json_decode((string) ($trip['destinations_json'] ?? '[]'), true) ?: [] as $place) {
            if (is_array($place)) {
                $addPlace((string) ($place['country_code'] ?? ''), (string) ($place['country'] ?? ''), (string) ($place['city'] ?? ''));
            }
        }

        $companionStmt->execute(['trip' => $tripId, 'user' => $userId]);
        foreach ($companionStmt->fetchAll() as $row) {
            $id = (int) $row['id'];
            $companions[$id] ??= ['id' => $id, 'nickname' => (string) $row['nickname'], 'trip_count' => 0];
            $companions[$id]['trip_count']++;
        }

        $sharesStmt->execute(['trip' => $tripId, 'user' => $userId, 'from' => $yearFrom, 'to' => $yearTo]);
        $rows = $sharesStmt->fetchAll();
        $expenseCount += count($rows);
        if (!$rows) {
            continue;
        }
        $tripCurrency = strtoupper(trim((string) ($trip['currency_code'] ?? ''))) ?: 'EUR';
        $tripCents = 0;
        foreach ($rows as $row) {
            $converted = year_summary_share_cents($row, $tripCurrency, $currency, $rate);
            if ($converted === null) {
                $complete = false;
                continue;
            }
            $tripCents += $converted;
            $category = trim((string) ($row['category'] ?? '')) ?: 'other';
            $categoryCents[$category] = ($categoryCents[$category] ?? 0) + $converted;
        }
        $totalCents += $tripCents;
        if ($tripCents > 0 && ($biggest === null || $tripCents > $biggest['cents'])) {
            $biggest = ['name' => (string) ($trip['name'] ?? ''), 'cents' => $tripCents];
        }
    }

    try {
        $places = $pdo->prepare('SELECT city, country, country_code FROM ' . table_name('travel_places')
            . ' WHERE user_id = :user AND visited_on >= :from AND visited_on <= :to');
        $places->execute(['user' => $userId, 'from' => $yearFrom, 'to' => $yearTo]);
        foreach ($places->fetchAll() as $place) {
            $addPlace((string) $place['country_code'], (string) $place['country'], (string) $place['city']);
        }
    } catch (PDOException $error) {
        // Travel map visits are optional for this summary.
    }

    $topCategory = null;
    if ($categoryCents) {
        arsort($categoryCents);
        $key = (string) array_key_first($categoryCents);
        $topCategory = ['key' => $key, 'share' => cents_to_float($categoryCents[$key])];
    }
    $topCompanion = null;
    if ($companions) {
        usort($companions, static fn(array $a, array $b): int => [$b['trip_count'], $a['id']] <=> [$a['trip_count'], $b['id']]);
        $topCompanion = ['nickname' => $companions[0]['nickname'], 'trip_count' => $companions[0]['trip_count']];
    }
    $countryList = [];
    foreach ($countries as $code => $name) {
        $countryList[] = ['code' => (string) $code, 'name' => $name];
    }
    usort($countryList, static fn(array $a, array $b): int => strcmp($a['name'], $b['name']));
    $cityList = array_values($cities);
    sort($cityList);

    return [
        'year' => $year,
        'available_years' => $tripCount > 0 ? [$year] : [],
        'trip_count' => $tripCount,
        'days_away' => year_summary_days($ranges),
        'expense_count' => $expenseCount,
        'countries' => $countryList,
        'cities' => $cityList,
        'currency_code' => $currency,
        'total_share' => cents_to_float($totalCents),
        'conversion_complete' => $complete,
        'biggest_trip' => $biggest === null ? null : ['name' => $biggest['name'], 'share' => cents_to_float($biggest['cents'])],
        'top_category' => $topCategory,
        'top_companion' => $topCompanion,
    ];
}
