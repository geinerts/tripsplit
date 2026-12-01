<?php
declare(strict_types=1);

// A shared quick split, for anyone with the link. See docs/api/quick-split-share-links.md.

require_once __DIR__ . '/api/config.php';
require_once __DIR__ . '/api/lib/helpers/api_core_helpers.php';
require_once __DIR__ . '/api/lib/helpers/helper_share_preview.php';
require_once __DIR__ . '/api/lib/web/splyto_share_page_text.php';
require_once __DIR__ . '/api/lib/web/splyto_split_page_text.php';
require_once __DIR__ . '/api/lib/actions/quick_splits_actions.php';

$language = splyto_share_page_language((string) ($_SERVER['HTTP_ACCEPT_LANGUAGE'] ?? ''));
$t = static fn (string $key, array $values = []): string => splyto_split_text($language, $key, $values);
$code = share_param(['code']);

$bill = null;
$status = 404;
try {
    $pdo = db();
    if (!rate_limit_try(
        $pdo,
        'quick_split_share_view',
        client_ip_address(),
        QUICK_SPLIT_SHARE_VIEW_IP_MAX,
        QUICK_SPLIT_SHARE_VIEW_WINDOW_SEC
    )) {
        $status = 429;
    } else {
        $resolved = quick_split_share_resolve($pdo, $code);
        if ($resolved !== null) {
            $bill = quick_split_share_page_data($pdo, $resolved);
            $status = 200;
        }
    }
} catch (Throwable $error) {
    error_log('Quick split share page failed.');
    $bill = null;
    $status = 404;
}

share_send_html_headers(0);
header('Vary: Accept-Language');
header('Referrer-Policy: no-referrer');
header('X-Robots-Tag: noindex, nofollow');
http_response_code($status);

$install = splyto_app_install_links();
$token = $bill !== null ? (string) quick_split_share_normalize_token($code) : '';
$pageUrl = share_absolute_url('/split', $token !== '' ? ['code' => $token] : []);

if ($bill !== null) {
    $money = static fn (int $cents): string => splyto_split_money($cents, $bill['currency_code'], $language);
    $title = $bill['note'] !== '' ? $bill['note'] : $t('title_fallback');
    $total = $money($bill['amount_cents']);
    $ogTitle = $t('og_title', ['name' => $bill['sharer_name'], 'total' => $total]);
    $ogDescription = $t('og_description');
    $imageUrl = share_absolute_url('/share-image.php', [
        'type' => 'quick_split',
        'code' => $token,
        'v' => 'card2-' . $bill['version'],
    ]);
    $peopleById = [];
    foreach ($bill['people'] as $person) {
        $peopleById[$person['id']] = $person;
    }
    $selectedId = (int) share_param(['p']);
    $selected = $peopleById[$selectedId] ?? null;
    $personLink = static fn (?int $id): string => '/split?' . http_build_query(
        $id !== null ? ['code' => $token, 'p' => $id] : ['code' => $token],
        '',
        '&',
        PHP_QUERY_RFC3986
    );
    $firstName = static function (string $name): string {
        $parts = preg_split('/\s+/u', trim($name)) ?: [];
        return $parts[0] ?? $name;
    };
    // Under "Everyone" every transfer; for one person only the ones they pay or get.
    $transfers = array_values(array_filter(
        quick_split_share_transfers($bill['people']),
        static fn (array $transfer): bool => $selected === null
            || in_array($selected['id'], [$transfer['from'], $transfer['to']], true)
    ));
    // One card per person who gets money (a quick split has one payer, so one card).
    $receivers = [];
    foreach ($transfers as $transfer) {
        $receivers[$transfer['to']][] = $transfer;
    }
    $items = $bill['items'];
    if ($selected !== null) {
        $items = array_values(array_filter(
            $items,
            static fn (array $item): bool => in_array($selected['id'], $item['person_ids'], true)
        ));
    }
} else {
    $title = $t('not_shared');
    $ogTitle = 'SPLYTO';
    $ogDescription = $t('not_shared');
    $imageUrl = share_absolute_url('/share-image.php', ['type' => 'quick_split']);
}
?>
<!DOCTYPE html>
<html lang="<?= share_html($language) ?>">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
  <meta name="robots" content="noindex, nofollow" />
  <meta name="referrer" content="no-referrer" />
  <meta name="color-scheme" content="light" />
  <meta name="theme-color" content="#FFFFFF" />
  <link rel="icon" href="/favicon.ico" sizes="48x48">
  <link rel="icon" type="image/png" sizes="192x192" href="/site/images/icon-192.png">
  <link rel="apple-touch-icon" href="/apple-touch-icon.png">
  <title><?= share_html($bill !== null ? $title . ' · SPLYTO' : 'SPLYTO') ?></title>
  <meta name="description" content="<?= share_html($ogDescription) ?>" />
  <?= share_open_graph_tags($ogTitle, $ogDescription, $pageUrl, $imageUrl, 'image/jpeg') ?>
  <link rel="stylesheet" href="/site/css/split.css?v=8">
  <script src="/site/js/split.js?v=2" defer></script>
</head>
<body>
  <header class="top"><img src="/site/images/logo.svg" alt="Splyto" width="112" height="44"></header>
  <main class="page">
<?php if ($bill === null): ?>
    <h1 class="gone"><?= share_html($t('not_shared')) ?></h1>
<?php else: ?>
    <section class="hero" aria-labelledby="billTitle">
      <div class="title-row">
        <h1 id="billTitle"><?= share_html($title) ?></h1>
        <time class="date" datetime="<?= share_html($bill['date']) ?>"><?= share_html(splyto_split_date($bill['date'], $language)) ?></time>
      </div>
      <div class="figures">
        <div>
          <p class="label"><?= share_html($t('total')) ?></p>
          <p class="amount"><?= share_html($total) ?></p>
        </div>
<?php if ($selected !== null): ?>
        <div class="mine">
          <p class="label"><?= share_html($selected['name']) ?></p>
          <p class="amount accent"><?= share_html($money($selected['amount_cents'])) ?></p>
        </div>
<?php endif; ?>
      </div>
    </section>

    <nav class="people" aria-label="<?= share_html($t('people')) ?>">
      <a class="chip<?= $selected === null ? ' on' : '' ?>" href="<?= share_html($personLink(null)) ?>" aria-label="<?= share_html($t('everyone')) ?>"<?= $selected === null ? ' aria-current="page"' : '' ?>>
        <span class="avatar group" aria-hidden="true"><svg viewBox="0 0 24 24" focusable="false"><circle cx="9" cy="8" r="3.2"/><path d="M2.8 19.2c0-3.4 2.8-5.6 6.2-5.6s6.2 2.2 6.2 5.6"/><path d="M15.4 4.9a3.2 3.2 0 0 1 0 6.2"/><path d="M17.6 13.9c2.1.6 3.6 2.5 3.6 5.3"/></svg></span>
        <span class="chip-name" aria-hidden="true"><?= share_html($t('everyone')) ?></span>
      </a>
<?php foreach ($bill['people'] as $person): ?>
<?php $on = $selected !== null && $selected['id'] === $person['id']; ?>
      <a class="chip<?= $on ? ' on' : '' ?>" href="<?= share_html($personLink($person['id'])) ?>" aria-label="<?= share_html($person['name']) ?>" title="<?= share_html($person['name']) ?>"<?= $on ? ' aria-current="page"' : '' ?>>
        <span class="avatar" aria-hidden="true"><?= share_html($person['initials']) ?></span>
        <span class="chip-name" aria-hidden="true"><?= share_html($firstName($person['name'])) ?></span>
      </a>
<?php endforeach; ?>
    </nav>

<?php if ($transfers !== []): ?>
    <section class="block">
      <h2><?= share_html($t('who_pays_whom')) ?></h2>
<?php foreach ($receivers as $toId => $group): ?>
<?php $to = $peopleById[$toId]; $toFirst = $firstName($to['name']); ?>
      <div class="owed">
        <p class="owed-head">
          <span class="avatar" aria-hidden="true"><?= share_html($to['initials']) ?></span>
          <span class="name"><?= share_html($to['name']) ?><span class="sub"><?= share_html($t('paid_total', ['total' => $total])) ?></span></span>
<?php if ($selected === null || $selected['id'] === $toId): ?>
          <span class="own"><?= share_html($money($to['amount_cents'])) ?><span class="sub"><?= share_html($t('own_share')) ?></span></span>
<?php endif; ?>
        </p>
        <ul class="rows">
<?php foreach ($group as $transfer): ?>
<?php $from = $peopleById[$transfer['from']]; ?>
          <li>
            <span class="avatar" aria-hidden="true"><?= share_html($from['initials']) ?></span>
            <span class="name"><?= share_html($from['name']) ?><span class="who"><span class="arrow" role="img" aria-label="<?= share_html($t('pays')) ?>">→</span> <?= share_html($toFirst) ?></span></span>
            <span class="value"><?= share_html($money($transfer['amount_cents'])) ?></span>
          </li>
<?php endforeach; ?>
        </ul>
      </div>
<?php endforeach; ?>
    </section>
<?php endif; ?>

<?php if ($items !== []): ?>
    <section class="block">
      <h2><?= share_html($t('items')) ?></h2>
      <ul class="rows items">
<?php foreach ($items as $item): ?>
<?php $count = max(1, count($item['person_ids'])); ?>
        <li>
          <span class="name"><?= share_html($item['name']) ?>
<?php if ($selected === null): ?>
            <span class="who"><?php $names = []; foreach ($item['person_ids'] as $pid) { if (isset($peopleById[$pid])) { $names[] = $peopleById[$pid]['name']; } } echo share_html(implode(', ', $names)); ?></span>
<?php elseif ($count > 1): ?>
            <span class="who">1/<?= $count ?> · <?= share_html($t('shared')) ?></span>
<?php endif; ?>
          </span>
          <span class="value"><?= share_html($money($selected !== null ? intdiv($item['amount_cents'], $count) : $item['amount_cents'])) ?></span>
        </li>
<?php endforeach; ?>
<?php if ($selected === null && $bill['extra_cents'] !== 0): ?>
        <li><span class="name"><?= share_html($t('extra')) ?></span><span class="value"><?= share_html($money($bill['extra_cents'])) ?></span></li>
<?php endif; ?>
      </ul>
    </section>
<?php endif; ?>

<?php if ($bill['receipt_url'] !== null): ?>
    <a class="receipt-row" href="#receipt"><span><?= share_html($t('receipt')) ?></span><span class="view"><?= share_html($t('view')) ?></span></a>
    <div id="receipt" class="viewer" role="dialog" aria-label="<?= share_html($t('receipt')) ?>">
      <a class="viewer-close" href="#"><?= share_html($t('close')) ?></a>
      <img src="<?= share_html($bill['receipt_url']) ?>" alt="<?= share_html($t('receipt')) ?>" loading="lazy">
    </div>
<?php endif; ?>
<?php endif; ?>

    <section class="cta">
      <p><?= share_html($t('cta')) ?></p>
      <div class="stores">
<?php if ($install['ios'] !== ''): ?>
        <a class="store" href="<?= share_html($install['ios']) ?>">
          <svg class="store__logo" aria-hidden="true"><use href="/site/images/icons.svg?v=2#apple"/></svg>
          <b>App Store</b>
        </a>
<?php endif; ?>
        <a class="store" href="<?= share_html($install['android']) ?>">
          <svg class="store__logo" aria-hidden="true"><use href="/site/images/icons.svg?v=2#google-play"/></svg>
          <b>Google Play</b>
        </a>
      </div>
    </section>
  </main>
</body>
</html>
