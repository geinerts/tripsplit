<?php
declare(strict_types=1);

require_once __DIR__ . '/api/config.php';
require_once __DIR__ . '/api/lib/helpers/api_core_helpers.php';
require_once __DIR__ . '/api/lib/helpers/helper_share_preview.php';
require_once __DIR__ . '/api/lib/web/splyto_web_page.php';
require_once __DIR__ . '/api/lib/web/splyto_share_page_text.php';

$rawCode = share_param(['code', 'friend_token', 'friend_code']);
$token = share_normalize_friend_token($rawCode);
$hasToken = is_string($token) && $token !== '';
$friendMeta = share_friend_meta($token);
$pageUrl = share_absolute_url('/friend', $hasToken ? ['code' => $token] : []);
$imageUrl = share_absolute_url('/share-image.php', [
    'type' => 'friend',
    'code' => $hasToken ? $token : '',
    'v' => $hasToken ? 'myqr6-' . substr(hash('sha256', $token), 0, 12) : 'myqr6-missing',
]);
$friendDisplayName = trim((string) ($friendMeta['display_name'] ?? ''));
$isValid = (bool) ($friendMeta['valid'] ?? false);
$title = $isValid && $friendDisplayName !== ''
    ? 'Add ' . $friendDisplayName . ' on Splyto'
    : 'Add me on Splyto';
$description = '';
$appQuery = $hasToken ? 'code=' . rawurlencode($token) : '';

$language = splyto_share_page_language((string) ($_SERVER['HTTP_ACCEPT_LANGUAGE'] ?? ''));
$text = SPLYTO_SHARE_PAGE_TEXT[$language];
$install = splyto_app_install_links();

share_send_html_headers($isValid ? 300 : 60);
header('Vary: Accept-Language');
?>
<!DOCTYPE html>
<html lang="<?= share_html($language) ?>">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="robots" content="noindex, nofollow" />
  <link rel="icon" href="/favicon.ico" sizes="48x48">
  <link rel="icon" type="image/png" sizes="192x192" href="/site/images/icon-192.png">
  <link rel="apple-touch-icon" href="/apple-touch-icon.png">
  <title><?= share_html($title) ?></title>
  <meta name="description" content="<?= share_html($description) ?>" />
  <?= share_open_graph_tags($title, $description, $pageUrl, $imageUrl) ?>
  <?= splyto_share_page_meta() ?>
  <?= splyto_web_page_styles() ?>
  <?= splyto_share_page_styles() ?>
</head>
<body>
  <main class="card">
    <?= splyto_share_page_header() ?>
    <div class="content">
      <?php if ($hasToken): ?>
        <h1 class="alone"><?= share_html($text['friend_title']) ?></h1>
        <?php if ($install['ios'] !== ''): ?>
          <a id="installIos" class="btn" href="<?= share_html($install['ios']) ?>"><?= share_html($text['install']) ?></a>
        <?php endif; ?>
        <a id="installAndroid" class="btn" href="<?= share_html($install['android']) ?>"><?= share_html($text['install']) ?></a>
        <p id="returnHint" class="return-hint"><?= share_html($text['friend_return']) ?></p>
      <?php else: ?>
        <h1 class="alone"><?= share_html($text['friend_missing']) ?></h1>
      <?php endif; ?>
      <!-- The script sets a verified https link on phones; hidden elsewhere. -->
      <a id="openAppLink" class="open-app" href="#" hidden><?= share_html($text['open_app']) ?></a>
    </div>
  </main>
  <script>
    (function () {
      var appQuery = <?= json_encode($appQuery, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>;
      var openLink = document.getElementById('openAppLink');
      var ua = navigator.userAgent.toLowerCase();
      var isAndroid = ua.indexOf('android') >= 0;
      var isIos = /iphone|ipad|ipod/.test(ua);
      var installIos = document.getElementById('installIos');
      var installAndroid = document.getElementById('installAndroid');
      var returnHint = document.getElementById('returnHint');
      // Unknown devices, like a computer, keep both links.
      if (installIos && isAndroid) installIos.hidden = true;
      if (installAndroid && isIos) installAndroid.hidden = true;
      // Nothing to install yet, so don't talk about installing.
      if (returnHint && isIos && !installIos) returnHint.hidden = true;

      // The app opens only through verified https links, never a custom scheme
      // that another app could claim. iOS opens a verified link only when it
      // leads to another host, hence www; Android names the app's package.
      if (!appQuery || !(isIos || isAndroid)) return;
      var path = '/friend?' + appQuery;
      if (isAndroid) {
        openLink.href = 'intent://splyto.eu' + path +
          '#Intent;scheme=https;package=com.tripsplit.app.tripsplit;S.browser_fallback_url=' +
          encodeURIComponent('https://play.google.com/store/apps/details?id=com.tripsplit.app.tripsplit') +
          ';end';
      } else {
        openLink.href = 'https://www.splyto.eu' + path;
      }
      openLink.hidden = false;
    })();
  </script>
</body>
</html>
