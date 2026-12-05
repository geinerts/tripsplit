<?php
declare(strict_types=1);

// Read-only Sentry summary for the ops Today page. Only these functions build
// the request and shape the answer; they never see the token.

/** True for an https URL on sentry.io or one of its subdomains, so the token never goes elsewhere. */
function admin_sentry_is_sentry_url(string $url): bool
{
    $parts = parse_url($url);
    if (!is_array($parts) || ($parts['scheme'] ?? '') !== 'https' || isset($parts['user']) || isset($parts['port'])) {
        return false;
    }
    $host = strtolower((string) ($parts['host'] ?? ''));
    return $host === 'sentry.io' || str_ends_with($host, '.sentry.io');
}

/** The unresolved issues seen in the last 24 hours, newest first; null when the settings are invalid. */
function admin_sentry_issues_url(string $base, string $org, string $projectId, int $limit = 25): ?string
{
    $base = rtrim(trim($base), '/');
    // Only the origin: a path or query in the setting could change the request.
    if (!admin_sentry_is_sentry_url($base) || !in_array(parse_url($base, PHP_URL_PATH), [null, ''], true)
        || parse_url($base, PHP_URL_QUERY) !== null) {
        return null;
    }
    if (!preg_match('/^[a-z0-9][a-z0-9-]{0,63}$/', $org) || ($projectId !== '' && !ctype_digit($projectId))) {
        return null;
    }
    $query = ['query' => 'is:unresolved', 'statsPeriod' => '24h', 'sort' => 'date', 'limit' => $limit];
    if ($projectId !== '') {
        $query['project'] = $projectId;
    }
    return $base . '/api/0/organizations/' . $org . '/issues/?' . http_build_query($query, '', '&', PHP_QUERY_RFC3986);
}

/** Where "Open Sentry" leads: the organization's unresolved issues of the last 24 hours. */
function admin_sentry_issues_page(string $org): string
{
    return 'https://' . $org . '.sentry.io/issues/?query=is%3Aunresolved&statsPeriod=24h';
}

/**
 * Shapes Sentry's issue list for the panel: counts, and the latest few issues with only
 * what the card shows. $hits is Sentry's X-Hits header (the full count) when present.
 */
function admin_sentry_summary(array $issues, int $now, ?int $hits, string $org, int $shown = 5): array
{
    $dayAgo = $now - 86400;
    $new = 0;
    $list = [];
    foreach ($issues as $issue) {
        if (!is_array($issue)) {
            continue;
        }
        $firstSeen = strtotime((string) ($issue['firstSeen'] ?? ''));
        if ($firstSeen !== false && $firstSeen >= $dayAgo) {
            $new++;
        }
        if (count($list) >= $shown) {
            continue;
        }
        $link = (string) ($issue['permalink'] ?? '');
        $lastSeen = strtotime((string) ($issue['lastSeen'] ?? ''));
        $list[] = [
            'title' => mb_substr(trim((string) ($issue['title'] ?? '')), 0, 200),
            'culprit' => mb_substr(trim((string) ($issue['culprit'] ?? '')), 0, 200),
            'level' => preg_match('/^[a-z]{1,16}$/', (string) ($issue['level'] ?? '')) ? (string) $issue['level'] : 'error',
            'events' => max(0, (int) ($issue['count'] ?? 0)),
            'users' => max(0, (int) ($issue['userCount'] ?? 0)),
            'first_seen' => $firstSeen === false ? null : gmdate('Y-m-d H:i:s', $firstSeen),
            'last_seen' => $lastSeen === false ? null : gmdate('Y-m-d H:i:s', $lastSeen),
            'link' => admin_sentry_is_sentry_url($link) ? $link : null,
        ];
    }
    $fetched = count(array_filter($issues, 'is_array'));
    $total = $hits !== null && $hits >= $fetched ? $hits : $fetched;
    return [
        'configured' => true,
        'available' => true,
        'issues_24h' => $total,
        'new_24h' => $new,
        // The new count covers only the fetched page; more issues may be new.
        'new_complete' => $total <= $fetched,
        'issues' => $list,
        'link' => admin_sentry_issues_page($org),
    ];
}
