<?php
declare(strict_types=1);

// Tells an app build whether it must or should update. Public, no database.
// See docs/api/app-update.md.

require_once __DIR__ . '/../web/splyto_share_page_text.php';

/** `required` below the minimum, `recommended` below the recommended build, else `none`. */
function app_update_decision(int $build, int $minBuild, int $recommendedBuild): string
{
    if ($minBuild > 0 && $build < $minBuild) {
        return 'required';
    }
    if ($recommendedBuild > 0 && $build < $recommendedBuild) {
        return 'recommended';
    }
    return 'none';
}

/** @return array{min_build: int, recommended_build: int, store_url: string} */
function app_update_settings(string $platform): array
{
    $links = splyto_app_install_links();
    return $platform === 'ios'
        ? ['min_build' => APP_MIN_BUILD_IOS, 'recommended_build' => APP_RECOMMENDED_BUILD_IOS, 'store_url' => $links['ios']]
        : ['min_build' => APP_MIN_BUILD_ANDROID, 'recommended_build' => APP_RECOMMENDED_BUILD_ANDROID, 'store_url' => $links['android']];
}

function app_status_action(): void
{
    if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'GET') {
        json_out(['ok' => false, 'error' => 'Method not allowed.'], 405);
    }
    $platform = $_GET['platform'] ?? '';
    if (!is_string($platform) || !in_array($platform, ['ios', 'android'], true)) {
        json_out(['ok' => false, 'error' => 'Invalid platform.'], 400);
    }
    $build = $_GET['build'] ?? '';
    if (!is_string($build) || !preg_match('/^[0-9]{1,10}$/D', $build)) {
        json_out(['ok' => false, 'error' => 'Invalid build.'], 400);
    }
    $settings = app_update_settings($platform);
    json_out([
        'ok' => true,
        'update' => app_update_decision((int) $build, $settings['min_build'], $settings['recommended_build']),
        'min_build' => $settings['min_build'],
        'recommended_build' => $settings['recommended_build'],
        'store_url' => $settings['store_url'],
    ]);
}
