<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/../../lib/actions/settlements/settlements_core.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_algorithm.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_balance.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_payload.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_payments.php';
require __DIR__ . '/../../lib/actions/settlements/settlements_actions.php';
require __DIR__ . '/../../lib/helpers/helper_validation.php';
require __DIR__ . '/trip_invitations.php';
require_once __DIR__ . '/../../lib/helpers/helper_email.php';
require_once __DIR__ . '/../../lib/helpers/helper_premium.php';
require_once __DIR__ . '/../../lib/helpers/push/push_localization.php';
function normalize_profile_currency_code_or_default($value): string { return (string) ($value ?: 'EUR'); }
function fetch_historical_fx_rate(string $from, string $to, string $date): float {
    $GLOBALS['fx_calls']++;
    if ($from === 'XXX') throw new RuntimeException('no rate');
    return 2.0;
}
if (!function_exists('load_user_notification_preferences')) {
    function load_user_notification_preferences(PDO $pdo, int $id): array {
        return ['email_trip_report_enabled' => !in_array($id, $GLOBALS['report_opt_out'] ?? [], true)];
    }
}
require_once __DIR__ . '/../../lib/actions/trip_reports_actions.php';
// The feature flag check reads the account status like production does.
if (!function_exists('users_account_status_select_sql')) {
    function users_account_status_select_sql(PDO $pdo, string $alias = ''): string { return 'account_status, '; }
}
if (!function_exists('user_account_status')) {
    function user_account_status(array $row): string { return (string) ($row['account_status'] ?? 'active'); }
}

$report_now = strtotime('2026-01-15T12:00:00Z');
function test_travel_year_summary_action(): void {
    travel_year_summary_action($GLOBALS['report_now']);
}

ini_set('error_log', '/dev/null');
$assertions = 0;
$fx_calls = 0;
$pdo = invitation_test_setup(false);
foreach ([
    'ALTER TABLE trip_users ADD COLUMN created_at TIMESTAMP',
    'ALTER TABLE trip_users ADD COLUMN email VARCHAR(255)',
    'ALTER TABLE trip_users ADD COLUMN email_verified_at TIMESTAMP',
    'ALTER TABLE trip_users ADD COLUMN locale VARCHAR(8)',
    'ALTER TABLE trip_users ADD COLUMN preferred_currency_code VARCHAR(3) DEFAULT "EUR"',
    'ALTER TABLE trip_trips ADD COLUMN date_from DATE',
    'ALTER TABLE trip_trips ADD COLUMN date_to DATE',
    'ALTER TABLE trip_trips ADD COLUMN destinations_json TEXT',
    'ALTER TABLE trip_trip_members ADD COLUMN joined_at TIMESTAMP',
    'ALTER TABLE trip_trip_members ADD COLUMN ready_to_settle INT DEFAULT 1',
    'ALTER TABLE trip_trip_members ADD COLUMN ready_to_settle_at TIMESTAMP',
    'ALTER TABLE trip_expenses ADD COLUMN amount DECIMAL(10,2)',
    'ALTER TABLE trip_expenses ADD COLUMN currency_code VARCHAR(3)',
    'ALTER TABLE trip_expenses ADD COLUMN source_amount DECIMAL(10,2)',
    'ALTER TABLE trip_expenses ADD COLUMN fx_rate_to_trip DECIMAL(18,8)',
    'ALTER TABLE trip_expenses ADD COLUMN category VARCHAR(64)',
    'ALTER TABLE trip_expenses ADD COLUMN note VARCHAR(255)',
    'ALTER TABLE trip_expenses ADD COLUMN expense_date DATE',
    'ALTER TABLE trip_expense_participants ADD COLUMN owed_cents INT',
    'DROP TABLE trip_settlements',
    'CREATE TABLE trip_settlements (id INTEGER PRIMARY KEY AUTOINCREMENT, trip_id INT, from_user_id INT, to_user_id INT,
        amount_cents INT, status VARCHAR(20), created_at TIMESTAMP, marked_sent_at TIMESTAMP, confirmed_at TIMESTAMP)',
    'DROP TABLE trip_payments',
    'CREATE TABLE trip_payments (id INTEGER PRIMARY KEY AUTOINCREMENT, trip_id INT, from_user_id INT, to_user_id INT,
        amount_cents INT, status VARCHAR(20))',
    'CREATE TABLE trip_report_deliveries (id INTEGER PRIMARY KEY AUTOINCREMENT, trip_id INT, user_id INT,
        status VARCHAR(10) DEFAULT "pending", attempts INT DEFAULT 0, next_attempt_at DATETIME, created_at DATETIME,
        finished_at DATETIME NULL, UNIQUE(trip_id, user_id))',
    'CREATE TABLE trip_fx_rate_cache (rate_date DATE, from_currency VARCHAR(3), to_currency VARCHAR(3), rate DECIMAL(24,10),
        PRIMARY KEY (rate_date, from_currency, to_currency))',
    'CREATE TABLE trip_premium_grants (id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INT, source VARCHAR(20),
        starts_at DATETIME, ends_at DATETIME, revoked_at DATETIME NULL)',
    'CREATE TABLE trip_feature_usage_counts (usage_month TEXT, feature TEXT, use_count INTEGER, PRIMARY KEY (usage_month, feature))',
    // Feature flags (the year summary is behind one). Created up front: the
    // helper remembers whether the tables exist.
    "CREATE TABLE trip_feature_flags (flag_key TEXT PRIMARY KEY, mode TEXT NOT NULL DEFAULT 'off', updated_at TEXT DEFAULT CURRENT_TIMESTAMP, updated_by_admin_id INT NULL)",
    'CREATE TABLE trip_user_features (user_id INT NOT NULL, flag_key TEXT NOT NULL, granted_at TEXT DEFAULT CURRENT_TIMESTAMP, granted_by_admin_id INT NULL, PRIMARY KEY (user_id, flag_key))',
    'CREATE TABLE trip_travel_places (id INTEGER PRIMARY KEY AUTOINCREMENT, user_id INT, city VARCHAR(120), country VARCHAR(120),
        country_code VARCHAR(2), visited_on DATE)',
] as $sql) {
    $pdo->exec($sql);
}
$pdo->exec('INSERT INTO trip_users(id,nickname,first_name,account_status,email,email_verified_at,locale) VALUES
    (4,"Ēriks","Ēriks","active","e@example.invalid","2026-01-01","lv"),
    (5,"Unverified",NULL,"active","u@example.invalid",NULL,NULL),
    (6,"OptedOut",NULL,"active","o@example.invalid","2026-01-01",NULL),
    (7,"Gone",NULL,"deleted","g@example.invalid","2026-01-01",NULL),
    (8,"Plain=1",NULL,"active","p@example.invalid","2026-01-01",NULL)');
$report_opt_out = [6];

// Group trip in EUR: Ēriks paid 300, split between Ēriks and Plain.
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code,date_from,date_to,destinations_json) VALUES
    (10,"Rīga & <Rome>",4,"group","EUR","2026-03-01","2026-03-05",\'[{"city":"Rome","country":"Italy","country_code":"IT"}]\')');
foreach ([4, 5, 6, 7, 8] as $user) {
    $role = $user === 4 ? 'owner' : 'member';
    $pdo->exec("INSERT INTO trip_trip_members(trip_id,user_id,role,ready_to_settle) VALUES (10,$user,'$role',1)");
}
$pdo->exec('INSERT INTO trip_expenses(id,trip_id,paid_by,amount,currency_code,source_amount,fx_rate_to_trip,category,note,expense_date) VALUES
    (100,10,4,200.00,"EUR",200.00,1,"food","=SUM(A1) dinner","2026-03-02"),
    (101,10,4,100.00,"JPY",16000.00,0.00625,"Surf lessons","<b>lesson</b>","2026-03-03")');
$pdo->exec('INSERT INTO trip_expense_participants(expense_id,user_id,owed_cents) VALUES (100,4,10000),(100,8,10000),(101,4,5000),(101,8,5000)');

$_SERVER['HTTP_X_TRIP_ID'] = '10';
$finish = invitation_call('end_trip_action', 4);
invitation_expect($finish['status'] === 200, 'Finishing still succeeds with the queue');
invitation_expect(!array_key_exists('report', $finish['body']), 'end_trip response is unchanged');
invitation_expect((int) $pdo->query('SELECT COUNT(*) FROM trip_report_deliveries WHERE trip_id=10')->fetchColumn() === 5, 'One delivery per member');
trip_report_enqueue($pdo, 10, [4, 5]);
invitation_expect((int) $pdo->query('SELECT COUNT(*) FROM trip_report_deliveries WHERE trip_id=10')->fetchColumn() === 5, 'Enqueue is idempotent');

// Delivery: only the eligible people get mail, and each report is personal.
$sent = [];
$html = [];
$send = static function (string $to, string $subject, string $body, array $attachments) use (&$sent): bool {
    $sent[] = compact('to', 'subject', 'body', 'attachments');
    return true;
};
$render = static function (string $document) use (&$html): string { $html[] = $document; return '%PDF-test'; };
$result = process_trip_report_deliveries($pdo, $send, $render);
invitation_expect($result['sent'] === 2 && $result['skipped'] === 3, 'Unverified, opted-out and deleted accounts are skipped');
invitation_expect(array_column($sent, 'to') === ['e@example.invalid', 'p@example.invalid'], 'Recipients are the eligible members');
invitation_expect(str_contains($sent[0]['subject'], 'atskaite'), 'Stored language selects the Latvian report');
invitation_expect(str_contains($sent[1]['subject'], 'trip report'), 'No stored language falls back to English');
invitation_expect($sent[0]['attachments'][0]['content'] === base64_encode('%PDF-test'), 'PDF is attached');
invitation_expect(str_contains($sent[0]['attachments'][0]['filename'], '.pdf'), 'Attachment has a PDF name');
invitation_expect(!str_contains($html[0], '<Rome>') && str_contains($html[0], '&lt;Rome&gt;'), 'Trip name is escaped in the PDF');
invitation_expect(!str_contains($sent[0]['body'], '<Rome>'), 'Trip name is escaped in the email');
invitation_expect(str_contains($html[0], '+150.00') , 'Balance belongs to the viewer');
invitation_expect(str_contains($html[1], '-150.00'), 'Other member sees their own balance');
invitation_expect(!str_contains($html[0], 'example.invalid'), 'Report has no email addresses');
invitation_expect(!str_contains($html[0], '=SUM') && !str_contains($html[0], 'lesson&lt;'), 'Free report has no individual expenses');
invitation_expect(process_trip_report_deliveries($pdo, $send, $render)['picked'] === 0, 'Sent reports are not sent twice');

// Retries back off, then stop.
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code,status) VALUES (11,"Empty",4,"solo","EUR","archived")');
$pdo->exec('INSERT INTO trip_trip_members(trip_id,user_id,role) VALUES (11,4,"owner")');
trip_report_enqueue($pdo, 11, [4], 1000);
invitation_expect(process_trip_report_deliveries($pdo, $send, $render, 20, 2000)['skipped'] === 1, 'A trip without expenses sends no report');
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code,status) VALUES (12,"Solo",4,"solo","JPY","archived")');
$pdo->exec('INSERT INTO trip_trip_members(trip_id,user_id,role) VALUES (12,4,"owner")');
$pdo->exec('INSERT INTO trip_expenses(id,trip_id,paid_by,amount,currency_code,source_amount,fx_rate_to_trip,category,note,expense_date) VALUES
    (120,12,4,1500.00,"JPY",1500.00,1,"food","Ramen","2026-04-01")');
$pdo->exec('INSERT INTO trip_expense_participants(expense_id,user_id,owed_cents) VALUES (120,4,150000)');
trip_report_enqueue($pdo, 12, [4], 1000);
$failing = static fn(): bool => false;
$time = 2000;
for ($attempt = 1; $attempt <= TRIP_REPORT_MAX_ATTEMPTS; $attempt++) {
    $outcome = process_trip_report_deliveries($pdo, $failing, $render, 20, $time);
    invitation_expect($outcome[$attempt === TRIP_REPORT_MAX_ATTEMPTS ? 'failed' : 'retried'] === 1, 'Failure ' . $attempt);
    invitation_expect(process_trip_report_deliveries($pdo, $failing, $render, 20, $time)['picked'] === 0, 'Waits before retrying');
    $time += 100000;
}
invitation_expect($pdo->query('SELECT status FROM trip_report_deliveries WHERE trip_id=12')->fetchColumn() === 'failed', 'Gives up after the limit');
$soloHtml = trip_report_html(trip_report_load($pdo, 12, 4), trip_report_strings('en'), 'en', false);
invitation_expect(str_contains($soloHtml, "1\u{00A0}500\u{00A0}JPY"), 'JPY shows no decimals');
invitation_expect(!str_contains($soloHtml, 'Your settlements'), 'Solo report has no settlement section');
process_trip_report_deliveries($pdo, $failing, $render, 20, time() + 40 * 86400);
invitation_expect((int) $pdo->query('SELECT COUNT(*) FROM trip_report_deliveries')->fetchColumn() === 0, 'Old rows are deleted');

// Premium gating.
$_GET = ['format' => 'csv'];
$denied = invitation_call('trip_export_action', 4);
invitation_expect($denied['status'] === 403 && $denied['body']['code'] === 'premium_required', 'Free account cannot export');
$pdo->exec('INSERT INTO trip_premium_grants(user_id,source,starts_at,ends_at) VALUES (4,"testing","2000-01-01","2100-01-01")');
$pdo->exec('INSERT INTO trip_premium_grants(user_id,source,starts_at,ends_at,revoked_at) VALUES (8,"testing","2000-01-01","2100-01-01","2020-01-01")');
invitation_expect(invitation_call('trip_export_action', 8)['status'] === 403, 'Revoked grant cannot export');
$pdo->exec('CREATE TABLE trip_premium_trip_grants (id INTEGER PRIMARY KEY AUTOINCREMENT, trip_id INT, source VARCHAR(20),
    reason TEXT, revoked_at DATETIME NULL, version INT DEFAULT 1, created_at DATETIME)');
$pdo->exec('INSERT INTO trip_premium_trip_grants(trip_id,source,reason,created_at) VALUES (10,"testing","Pilot","2026-11-08")');
$tripPremiumExport = invitation_call('trip_export_action', 8);
invitation_expect($tripPremiumExport['status'] === 200 && $tripPremiumExport['body']['mime_type'] === 'text/csv',
    'Trip Premium lets a free member export that trip');
$pdo->exec('UPDATE trip_premium_trip_grants SET revoked_at = "2026-11-08"');
invitation_expect(invitation_call('trip_export_action', 8)['status'] === 403, 'Revoked trip Premium cannot export');
$_SERVER['HTTP_X_TRIP_ID'] = '12';
invitation_expect(invitation_call('trip_export_action', 8)['status'] !== 200, 'Non-member cannot export');
$_SERVER['HTTP_X_TRIP_ID'] = '10';
$_GET = ['format' => 'xls'];
invitation_expect(invitation_call('trip_export_action', 4)['status'] === 400, 'Unknown format is rejected');

// CSV.
$_GET = ['format' => 'csv', 'locale' => 'en'];
$export = invitation_call('trip_export_action', 4);
invitation_expect($export['status'] === 200 && $export['body']['mime_type'] === 'text/csv', 'Premium account can export CSV');
$csv = base64_decode($export['body']['content_base64']);
invitation_expect(str_starts_with($csv, "\xEF\xBB\xBF"), 'CSV has a byte order mark');
invitation_expect(str_contains($csv, "'=SUM(A1) dinner"), 'Formula cells are neutralised');
invitation_expect(str_contains($csv, "'Plain=1") === false && str_contains($csv, 'Plain=1'), 'Only leading formula characters are escaped');
invitation_expect(str_contains($csv, '16000.00;JPY') === false && str_contains($csv, '16000;JPY'), 'JPY original amount has no decimals');
invitation_expect(str_contains($csv, 'Surf lessons'), 'Custom category stays as written');
invitation_expect(!str_contains($csv, 'example.invalid'), 'CSV has no email addresses');

// Detailed PDF, rendered for real.
$_GET = ['format' => 'pdf', 'locale' => 'ru'];
$pdo->exec('UPDATE trip_trips SET status = "active" WHERE id = 10');
$activePdf = invitation_call('trip_export_action', 4);
invitation_expect($activePdf['status'] === 409 && $activePdf['body']['code'] === 'trip_not_finished', 'Active trip PDF is rejected at the endpoint');
invitation_expect(!isset($activePdf['body']['content_base64']), 'Rejected PDF contains no document');
$_GET['format'] = 'csv';
invitation_expect(invitation_call('trip_export_action', 4)['status'] === 200, 'Active trip CSV remains available');
$_GET['format'] = 'pdf';
$pdo->exec('UPDATE trip_trips SET status = "unknown" WHERE id = 10');
invitation_expect(invitation_call('trip_export_action', 4)['status'] === 409, 'Unknown trip status cannot export PDF');
$pdo->exec('UPDATE trip_trips SET status = "settling" WHERE id = 10');
$export = invitation_call('trip_export_action', 4);
invitation_expect($export['status'] === 200 && $export['body']['mime_type'] === 'application/pdf', 'Premium account can export a PDF');
invitation_expect(str_starts_with((string) base64_decode($export['body']['content_base64']), '%PDF-'), 'Output is a PDF');
$pdo->exec('UPDATE trip_trips SET status = "archived" WHERE id = 10');
invitation_expect(invitation_call('trip_export_action', 4)['status'] === 200, 'Archived trip PDF remains available');
// Too many share rows for a detailed PDF: refused before anything is loaded; CSV still works.
$firstExpense = (int) $pdo->query('SELECT MIN(id) FROM trip_expenses WHERE trip_id = 10')->fetchColumn();
$pdo->beginTransaction();
$share = $pdo->prepare('INSERT INTO trip_expense_participants (expense_id, user_id) VALUES (:e, :u)');
for ($i = 0; $i <= TRIP_EXPORT_PDF_MAX_SHARE_ROWS; $i++) {
    $share->execute(['e' => $firstExpense, 'u' => 100000 + $i]);
}
$pdo->commit();
$tooLarge = invitation_call('trip_export_action', 4);
invitation_expect($tooLarge['status'] === 409 && $tooLarge['body']['code'] === 'trip_too_large_for_pdf',
    'A PDF with too many share rows is refused');
$pdo->exec('DELETE FROM trip_expense_participants WHERE user_id >= 100000');
invitation_expect(invitation_call('trip_export_action', 4)['status'] === 200, 'The PDF works again below the share limit');
$detailed = trip_report_html(trip_report_load($pdo, 10, 4), trip_report_strings('en'), 'en', true);
invitation_expect(str_contains($detailed, '=SUM(A1) dinner') && str_contains($detailed, '&lt;b&gt;lesson'), 'Detailed report lists escaped expenses');
invitation_expect(str_contains($detailed, 'All expenses') && !str_contains($detailed, '<b>lesson'), 'Detailed report has its section');

// Every language has every phrase.
$english = array_keys(trip_report_strings('en'));
foreach (['en','de','es','fr','it','pt','pl','nl','sv','da','nb','fi','cs','uk','lv','ru'] as $locale) {
    $catalog = json_decode((string) file_get_contents(__DIR__ . '/../../lib/helpers/trip_report_locales/' . $locale . '.json'), true);
    invitation_expect(array_keys($catalog) === $english, 'Catalog ' . $locale . ' is complete');
}

// Language action.
$updated = invitation_call('set_account_locale_action', 8, ['locale' => 'de-AT']);
invitation_expect($updated['body']['locale'] === 'de' && trip_report_user_locale($pdo, 8) === 'de', 'Language is stored');
invitation_expect(invitation_call('set_account_locale_action', 8, ['locale' => 'xx'])['body']['locale'] === 'en', 'Unknown language becomes English');

// Year summary.
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code,status,date_from,date_to,ended_at,destinations_json) VALUES
    (20,"Overlap A",4,"group","EUR","archived","2025-06-01","2025-06-10","2025-06-11",\'[{"city":"Oslo","country":"Norway","country_code":"NO"}]\'),
    (21,"Overlap B",4,"group","USD","settling","2025-06-08","2025-06-12","2025-06-13",\'[{"city":"Oslo","country":"Norway","country_code":"NO"}]\'),
    (22,"No rate",4,"solo","XXX","archived","2025-09-01","2025-09-01","2025-09-02",NULL),
    (23,"Still open",4,"group","EUR","active","2025-10-01","2025-10-02",NULL,NULL),
    (24,"Not mine",7,"group","EUR","archived","2025-01-01","2025-01-02","2025-01-03",\'[{"city":"Paris","country":"France","country_code":"FR"}]\'),
    (25,"From history",4,"solo","EUR","archived",NULL,NULL,"2025-03-01",\'[{"city":"Vlore","country":"Albania","country_code":"AL"}]\'),
    (26,"New Year",4,"solo","EUR","active","2025-12-30","2026-01-03",NULL,NULL),
    (27,"Undated",4,"solo","EUR","active",NULL,NULL,NULL,NULL),
    (28,"Last year",4,"solo","EUR","archived","2024-12-01","2024-12-05","2025-01-10",NULL)');
foreach ([[20,4],[20,8],[21,4],[21,8],[22,4],[23,4],[24,7],[25,4],[26,4],[27,4],[28,4]] as [$trip, $user]) {
    $pdo->exec("INSERT INTO trip_trip_members(trip_id,user_id,role) VALUES ($trip,$user,'member')");
}
$pdo->exec('INSERT INTO trip_expenses(id,trip_id,paid_by,amount,currency_code,source_amount,fx_rate_to_trip,category,note,expense_date) VALUES
    (200,20,4,100.00,"EUR",100.00,1,"food","a","2025-06-02"),
    (210,21,8,100.00,"USD",100.00,1,"transport","b","2025-06-09"),
    (220,22,4,50.00,"XXX",50.00,1,"food","c","2025-09-01"),
    (250,25,4,30.00,"EUR",30.00,1,"food","history","2019-05-05"),
    (260,26,4,40.00,"EUR",40.00,1,"food","next year","2026-01-02"),
    (261,26,4,10.00,"EUR",10.00,1,"food","eve","2025-12-31"),
    (270,27,4,5.00,"EUR",5.00,1,"food","undated trip","2025-11-05"),
    (280,28,4,20.00,"EUR",20.00,1,"food","late entry","2025-01-09")');
$pdo->exec('INSERT INTO trip_expense_participants(expense_id,user_id,owed_cents) VALUES
    (200,4,10000),(210,4,10000),(220,4,5000),(250,4,3000),(260,4,4000),(261,4,1000),(270,4,500),(280,4,2000)');
$pdo->exec('INSERT INTO trip_travel_places(user_id,city,country,country_code,visited_on) VALUES
    (4,"Tallinn","Estonia","EE","2025-02-02"),(4,"Vilnius","Lithuania","LT","2024-02-02"),(7,"Tokyo","Japan","JP","2025-02-02")');
// Free since 2026-11-28, behind the year_summary feature flag.
$pdo->exec("INSERT INTO trip_feature_flags (flag_key, mode) VALUES ('year_summary', 'allowlist')");
$_GET = ['year' => '2025'];
$yearDenied = invitation_call('test_travel_year_summary_action', 8);
invitation_expect($yearDenied['status'] === 403 && $yearDenied['body']['code'] === 'feature_disabled', 'Without the flag the summary is refused');
$pdo->exec("UPDATE trip_feature_flags SET mode = 'everyone' WHERE flag_key = 'year_summary'");
invitation_expect(invitation_call('test_travel_year_summary_action', 8)['status'] === 200, 'With the flag on, Premium is not needed');
$year = invitation_call('test_travel_year_summary_action', 4)['body']['summary'];
invitation_expect($year['trip_count'] === 6, 'Active and finished trips with days in the year count; history and other years do not');
invitation_expect($year['days_away'] === 18, 'Overlapping days count once, only inside the year');
invitation_expect($year['expense_count'] === 5, 'Only expenses dated in the year, from trips that count');
invitation_expect(array_column($year['countries'], 'code') === ['EE', 'NO'], 'Countries combine trips and own visits');
invitation_expect($year['cities'] === ['Oslo', 'Tallinn'], 'Cities are unique and from this year');
invitation_expect($year['total_share'] === 315.0, 'Shares dated in the year convert to the preferred currency');
invitation_expect($year['conversion_complete'] === false, 'A missing rate is reported');
invitation_expect($year['biggest_trip']['name'] === 'Overlap B' && $year['biggest_trip']['share'] === 200.0, 'Biggest trip uses converted amounts');
invitation_expect($year['top_category']['key'] === 'transport', 'Top category uses converted amounts');
invitation_expect($year['top_companion'] === ['nickname' => 'Plain=1', 'trip_count' => 2], 'Top companion counts shared trips');
invitation_expect(!in_array('Vlore', $year['cities'], true), 'A past trip finished later adds no places');
$newYear = ['date_from' => '2025-12-30', 'date_to' => '2026-01-03'];
invitation_expect(year_summary_trip_range($newYear, null, null, 2025) === ['2025-12-30', '2025-12-31']
    && year_summary_trip_range($newYear, null, null, 2026) === ['2026-01-01', '2026-01-03'],
    'A trip over New Year is split between the years');
invitation_expect(year_summary_trip_range(['date_from' => null], null, null, 2025) === null,
    'A trip with no dates and no expenses in the year does not count');
$mixed = year_summary_share_cents(
    ['owed_cents' => 2500, 'amount' => '100.00', 'source_amount' => '50.00', 'currency_code' => 'GBP', 'expense_date' => '2025-05-05'],
    'EUR',
    'USD',
    static fn(string $from, string $to, string $date): float => $from === 'GBP' && $date === '2025-05-05' ? 3.0 : 99.0
);
invitation_expect($mixed === 3750, 'A share converts from the expense currency at its date');
$fallback = year_summary_share_cents(
    ['owed_cents' => 2500, 'amount' => '100.00', 'source_amount' => '50.00', 'currency_code' => 'XXX', 'expense_date' => '2025-05-05'],
    'EUR',
    'USD',
    static fn(string $from): float => $from === 'XXX' ? throw new RuntimeException('no rate') : 2.0
);
invitation_expect($fallback === 5000, 'Without that rate the trip currency is used');
invitation_expect(!isset($year['top_companion']['email']), 'Companion has only a nickname');
$calls = $fx_calls;
invitation_expect((int) $pdo->query('SELECT COUNT(*) FROM trip_fx_rate_cache')->fetchColumn() === 1, 'Fetched rates are kept');
invitation_call('test_travel_year_summary_action', 4);
invitation_expect($fx_calls === $calls + 1, 'A kept rate is not fetched again; the missing one still is');
invitation_expect($year['available_years'] === [2025], 'Only the previous calendar year is offered');
$_GET = [];
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['body']['summary']['year'] === 2025, 'Omitted year defaults to the previous year');
$_GET = ['year' => '2026'];
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['status'] === 400, 'Current incomplete year is rejected');
$_GET = ['year' => '1999'];
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['status'] === 400, 'Year out of range is rejected');
$_GET = ['year' => 'abc'];
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['status'] === 400, 'Year must be a number');
$_GET = ['year' => '2020'];
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['status'] === 400, 'Older years are not available in this season');
$emptyYear = year_summary_build($pdo, 4, 2020, 'EUR', static fn(): float => 1.0);
invitation_expect($emptyYear['trip_count'] === 0 && $emptyYear['biggest_trip'] === null && $emptyYear['top_category'] === null, 'Empty year has nulls');

// Both season boundaries are enforced by the endpoint independently of the client.
foreach ([
    '2026-12-31T23:59:59Z' => 403,
    '2027-01-01T00:00:00Z' => 200,
    '2027-03-31T23:59:59Z' => 200,
    '2027-04-01T00:00:00Z' => 403,
] as $stamp => $status) {
    $report_now = strtotime($stamp);
    $_GET = [];
    $seasonResponse = invitation_call('test_travel_year_summary_action', 4);
    invitation_expect($seasonResponse['status'] === $status, 'Season boundary ' . $stamp);
    if ($status === 403) {
        invitation_expect($seasonResponse['body']['code'] === 'year_summary_unavailable', 'Out-of-season response has a stable code');
        invitation_expect(!isset($seasonResponse['body']['summary']), 'No summary outside the season');
    } else {
        invitation_expect($seasonResponse['body']['summary']['year'] === 2026, 'Boundary response shows the completed year');
        invitation_expect($seasonResponse['body']['summary']['available_years'] === [2026], 'Boundary response has only that season year');
    }
}

// A tester with a grant sees the current year outside the season; others don't.
$report_now = strtotime('2026-11-28T12:00:00Z');
$pdo->exec("INSERT INTO trip_user_features (user_id, flag_key) VALUES (4, 'year_summary')");
$_GET = [];
$tester = invitation_call('test_travel_year_summary_action', 4);
invitation_expect($tester['status'] === 200 && $tester['body']['summary']['year'] === 2026, 'A tester gets the current year outside the season');
invitation_expect($tester['body']['summary']['available_years'] === [2026], 'Only that year is offered to the tester');
$outsider = invitation_call('test_travel_year_summary_action', 8);
invitation_expect($outsider['status'] === 403 && $outsider['body']['code'] === 'year_summary_unavailable', 'Others still wait for the season');
$pdo->exec("UPDATE trip_feature_flags SET mode = 'off' WHERE flag_key = 'year_summary'");
invitation_expect(invitation_call('test_travel_year_summary_action', 4)['status'] === 403, 'Off stops the tester too');
$pdo->exec("UPDATE trip_feature_flags SET mode = 'everyone' WHERE flag_key = 'year_summary'");
$report_now = strtotime('2026-01-15T12:00:00Z');

// Without the migration, finishing a trip still works and nothing is queued.
$pdo->exec('DROP TABLE trip_report_deliveries');
invitation_expect(!trip_report_queue_available($pdo), 'Missing queue is detected');
$pdo->exec('INSERT INTO trip_trips(id,name,created_by,trip_mode,currency_code) VALUES (30,"Late",4,"solo","EUR")');
$pdo->exec('INSERT INTO trip_trip_members(trip_id,user_id,role) VALUES (30,4,"owner")');
$usage = $pdo->query('SELECT feature, SUM(use_count) AS n FROM trip_feature_usage_counts GROUP BY feature ORDER BY feature')->fetchAll(PDO::FETCH_KEY_PAIR);
invitation_expect(($usage['trip_export_pdf'] ?? 0) > 0 && ($usage['trip_export_csv'] ?? 0) > 0, 'Successful exports are counted by format');
invitation_expect(($usage['year_summary_view'] ?? 0) > 0, 'Year summary is counted');
$before = array_sum($usage);
$pdo->exec("UPDATE trip_feature_flags SET mode = 'off' WHERE flag_key = 'year_summary'");
invitation_call('test_travel_year_summary_action', 8);
invitation_call('trip_export_action', 8);
invitation_expect((int) $pdo->query('SELECT SUM(use_count) FROM trip_feature_usage_counts')->fetchColumn() === (int) $before, 'Rejected requests are not counted');

$_SERVER['HTTP_X_TRIP_ID'] = '30';
invitation_expect(invitation_call('end_trip_action', 4)['status'] === 200, 'Finish works before the migration');
invitation_expect(process_trip_report_deliveries($pdo, $send, $render)['picked'] === 0, 'Worker is idle before the migration');
invitation_expect(!$pdo->inTransaction(), 'No transaction leaked');

echo json_encode(['assertions' => $assertions], JSON_THROW_ON_ERROR);
