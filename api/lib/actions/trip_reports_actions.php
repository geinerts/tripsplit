<?php
declare(strict_types=1);

// Above this many expenses the detailed PDF export answers with a CSV suggestion.
const TRIP_EXPORT_PDF_MAX_EXPENSES = 3000;
// The PDF also grows with each expense's share list, so the number of expense
// participant rows is capped too (3000 expenses x 10 people).
const TRIP_EXPORT_PDF_MAX_SHARE_ROWS = 30000;

require_once __DIR__ . '/../helpers/helper_trip_report.php';
require_once __DIR__ . '/../helpers/helper_trip_report_render.php';
require_once __DIR__ . '/../helpers/helper_trip_report_delivery.php';
require_once __DIR__ . '/../helpers/helper_year_summary.php';
require_once __DIR__ . '/../helpers/helper_year_summary_season.php';
require_once __DIR__ . '/../helpers/helper_feature_usage.php';
require_once __DIR__ . '/../helpers/helper_feature_flags.php';

function require_premium_feature(PDO $pdo, array $me, string $feature, ?int $tripId = null, ?int $now = null): void
{
    $access = premium_access_for_user($pdo, (int) $me['id'], $now);
    if (!premium_feature_allowed_for($pdo, $access, $feature, $tripId)) {
        json_out(['ok' => false, 'code' => 'premium_required', 'error' => 'This feature requires Premium.'], 403);
    }
}

function set_account_locale_action(): void
{
    require_post();
    $me = get_me();
    $body = read_json();
    $locale = normalize_push_locale_code(is_string($body['locale'] ?? null) ? $body['locale'] : '');
    $pdo = db();
    try {
        $pdo->prepare('UPDATE ' . table_name('users') . ' SET locale = :locale WHERE id = :id')
            ->execute(['locale' => $locale, 'id' => (int) $me['id']]);
    } catch (PDOException $error) {
        // Older schema: reports fall back to the push token language.
    }
    json_out(['ok' => true, 'locale' => $locale]);
}

function trip_export_action(): void
{
    $me = get_me();
    $pdo = db();
    $trip = get_current_trip($pdo, $me, true);
    require_premium_feature($pdo, $me, 'trip_export', (int) $trip['id']);

    $format = strtolower(trim((string) ($_GET['format'] ?? '')));
    if ($format !== 'pdf' && $format !== 'csv') {
        json_out(['ok' => false, 'error' => 'Unsupported export format.'], 400);
    }
    if ($format === 'pdf' && !in_array($trip['status'] ?? '', ['settling', 'archived'], true)) {
        json_out(['ok' => false, 'code' => 'trip_not_finished',
            'error' => 'Finish the trip before exporting a PDF.'], 409);
    }
    enforce_rate_limit($pdo, 'trip_export_user', (string) ((int) $me['id']), 20, 900);

    // The detailed PDF lists every expense with its shares and is drawn inside the
    // request: check its size before loading anything, and draw one at a time per
    // account so parallel requests cannot hold every PHP worker.
    if ($format === 'pdf') {
        if (trip_export_pdf_too_large($pdo, (int) $trip['id'])) {
            json_out(['ok' => false, 'code' => 'trip_too_large_for_pdf',
                'error' => 'This trip has too many expenses for a PDF. Export a CSV instead.'], 409);
        }
        if (!trip_export_pdf_lock($pdo, (int) $me['id'])) {
            json_out(['ok' => false, 'error' => 'Too many requests. Try again later.'], 429);
        }
    }

    $report = trip_report_load($pdo, (int) $trip['id'], (int) $me['id']);
    if ($report === null) {
        json_out(['ok' => false, 'error' => 'Trip not found.'], 404);
    }
    $requested = trim((string) ($_GET['locale'] ?? ''));
    $locale = $requested !== '' ? normalize_push_locale_code($requested) : trip_report_user_locale($pdo, (int) $me['id']);
    $s = trip_report_strings($locale);

    $content = $format === 'pdf'
        ? trip_report_render_pdf(trip_report_html($report, $s, $locale, true))
        : trip_report_csv($report, $s);
    record_feature_use($pdo, 'trip_export_' . $format);

    if (!headers_sent()) {
        header('Cache-Control: private, no-store');
    }
    json_out([
        'ok' => true,
        'filename' => trip_report_file_name($report['name'], $format, $report['ended_at'] ?? gmdate('Y-m-d')),
        'mime_type' => $format === 'pdf' ? 'application/pdf' : 'text/csv',
        'content_base64' => base64_encode($content),
    ]);
}

function trip_export_pdf_too_large(PDO $pdo, int $tripId): bool
{
    $expenses = $pdo->prepare('SELECT COUNT(*) FROM ' . table_name('expenses') . ' WHERE trip_id = :id');
    $expenses->execute(['id' => $tripId]);
    if ((int) $expenses->fetchColumn() > TRIP_EXPORT_PDF_MAX_EXPENSES) {
        return true;
    }
    $shares = $pdo->prepare('SELECT COUNT(*) FROM ' . table_name('expense_participants') . ' p JOIN '
        . table_name('expenses') . ' e ON e.id = p.expense_id WHERE e.trip_id = :id');
    $shares->execute(['id' => $tripId]);
    return (int) $shares->fetchColumn() > TRIP_EXPORT_PDF_MAX_SHARE_ROWS;
}

/**
 * One detailed PDF at a time per account. A MySQL named lock is held by this request's
 * connection and released when the request ends, also after an error or a timeout.
 * Other databases (the test suite) have no named locks and are not limited.
 */
function trip_export_pdf_lock(PDO $pdo, int $userId): bool
{
    if ($pdo->getAttribute(PDO::ATTR_DRIVER_NAME) !== 'mysql') {
        return true;
    }
    $stmt = $pdo->prepare('SELECT GET_LOCK(:name, 0)');
    $stmt->execute(['name' => 'splyto_trip_pdf_' . $userId]);
    return (int) $stmt->fetchColumn() === 1;
}

function travel_year_summary_action(?int $now = null): void
{
    $now ??= time();
    $me = get_me();
    $pdo = db();
    $seasonYear = year_summary_season_year($now);
    // Free since 2026-11-28, behind the year_summary feature flag. The flag already
    // applies the season; a granted tester also gets it outside, for the current year.
    if (!feature_enabled_for_user($pdo, (int) $me['id'], 'year_summary', $now)) {
        if ($seasonYear === null) {
            json_out(['ok' => false, 'code' => 'year_summary_unavailable',
                'error' => 'Your year summary is available from January through March.'], 403);
        }
        json_out(['ok' => false, 'code' => 'feature_disabled', 'error' => 'This feature is not available.'], 403);
    }
    $seasonYear ??= (int) gmdate('Y', $now);

    $rawYear = $_GET['year'] ?? null;
    $year = $rawYear === null ? $seasonYear : filter_var($rawYear, FILTER_VALIDATE_INT);
    if (!is_int($year) || $year < 2000 || $year !== $seasonYear) {
        json_out(['ok' => false, 'error' => 'Invalid year.'], 400);
    }
    enforce_rate_limit($pdo, 'year_summary_user', (string) ((int) $me['id']), 30, 900);

    $currency = normalize_profile_currency_code_or_default($me['preferred_currency_code'] ?? '');
    $summary = year_summary_build(
        $pdo,
        (int) $me['id'],
        $year,
        $currency,
        static fn(string $from, string $to, string $date): float => year_summary_fx_rate($pdo, $from, $to, $date)
    );
    $summary['available_years'] = [$seasonYear];
    record_feature_use($pdo, 'year_summary_view');
    if (!headers_sent()) {
        header('Cache-Control: private, no-store');
    }
    json_out(['ok' => true, 'summary' => $summary]);
}
