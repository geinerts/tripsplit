<?php
declare(strict_types=1);

// The PHP error log's entries of the last 24 hours, for the admin panel's Today
// page. The server reports nothing to Sentry, so this is where its own errors
// show. Only the end of the file is read. Messages are shortened, and addresses,
// IP addresses and token-like strings are masked, because a log line can quote
// request data.

const PHP_ERROR_LOG_TAIL_BYTES = 1_048_576;
const PHP_ERROR_LOG_TOP = 5;

/** TRIP_PHP_ERROR_LOG, else the error_log setting of the running PHP. */
function php_error_log_path(): string
{
    $configured = function_exists('env_string') ? trim(env_string('TRIP_PHP_ERROR_LOG', '')) : '';
    if ($configured !== '') {
        return $configured;
    }
    $setting = trim((string) ini_get('error_log'));
    return $setting === 'syslog' ? '' : $setting;
}

/**
 * Counts per level (fatal, warning, notice, other) and the most frequent
 * messages. complete is false when the window starts before the part read.
 */
function php_error_log_summary(int $now, ?string $path = null, int $windowSeconds = 86_400): array
{
    $path ??= php_error_log_path();
    if ($path === '' || !is_file($path) || !is_readable($path)) {
        return ['available' => false];
    }
    $size = (int) @filesize($path);
    $start = max(0, $size - PHP_ERROR_LOG_TAIL_BYTES);
    $handle = @fopen($path, 'rb');
    if ($handle === false) {
        return ['available' => false];
    }
    if ($start > 0) {
        fseek($handle, $start);
    }
    $data = (string) stream_get_contents($handle);
    fclose($handle);
    if ($start > 0) {
        // The first line read is cut; skip it.
        $newline = strpos($data, "\n");
        $data = $newline === false ? '' : substr($data, $newline + 1);
    }

    $from = $now - $windowSeconds;
    $counts = ['fatal' => 0, 'warning' => 0, 'notice' => 0, 'other' => 0];
    $groups = [];
    $earliest = null;
    foreach (explode("\n", $data) as $line) {
        // Entries start with "[06-Dec-2026 14:28:00 UTC] "; stack trace lines do not.
        if (!preg_match('/^\[([^\]]{10,48})\] (.+)$/D', rtrim($line, "\r"), $match)) {
            continue;
        }
        $time = php_error_log_time($match[1]);
        if ($time === null) {
            continue;
        }
        $earliest ??= $time;
        if ($time < $from || $time > $now + 300) {
            continue;
        }
        $level = php_error_log_level($match[2]);
        $counts[$level]++;
        $message = php_error_log_mask($match[2]);
        $key = $level . '|' . preg_replace('/\d+/', '#', $message);
        $groups[$key] ??= ['level' => $level, 'message' => $message, 'count' => 0, 'last_at' => $time];
        $groups[$key]['count']++;
        if ($time >= $groups[$key]['last_at']) {
            $groups[$key]['last_at'] = $time;
            $groups[$key]['message'] = $message;
        }
    }

    $rank = ['fatal' => 0, 'warning' => 1, 'other' => 2, 'notice' => 3];
    $top = array_values($groups);
    usort($top, static fn(array $a, array $b): int
        => [$rank[$a['level']], -$a['count'], -$a['last_at']] <=> [$rank[$b['level']], -$b['count'], -$b['last_at']]);
    $top = array_map(static fn(array $group): array => [
        'level' => $group['level'],
        'message' => $group['message'],
        'count' => $group['count'],
        'last_at' => gmdate('Y-m-d\TH:i:s\Z', $group['last_at']),
    ], array_slice($top, 0, PHP_ERROR_LOG_TOP));

    return [
        'available' => true,
        'window_hours' => intdiv($windowSeconds, 3600),
        'total' => array_sum($counts),
        'counts' => $counts,
        'top' => $top,
        'complete' => $start === 0 || ($earliest !== null && $earliest <= $from),
    ];
}

/** "06-Dec-2026 14:28:00 UTC" (or a zone name such as Europe/Riga) as a Unix time. */
function php_error_log_time(string $stamp): ?int
{
    try {
        $time = DateTimeImmutable::createFromFormat('d-M-Y H:i:s e', $stamp);
    } catch (Throwable) {
        $time = false;
    }
    if ($time instanceof DateTimeImmutable) {
        return $time->getTimestamp();
    }
    $parsed = strtotime($stamp);
    return $parsed === false ? null : $parsed;
}

function php_error_log_level(string $message): string
{
    if (preg_match('/^PHP (Fatal error|Parse error|Recoverable fatal error)\b/', $message)
        || str_contains($message, 'Uncaught ')) {
        return 'fatal';
    }
    if (str_starts_with($message, 'PHP Warning')) {
        return 'warning';
    }
    if (preg_match('/^PHP (Notice|Deprecated|Strict Standards)\b/', $message)) {
        return 'notice';
    }
    // Lines our own code writes with error_log().
    return 'other';
}

function php_error_log_mask(string $message): string
{
    $message = preg_replace('/^PHP ([A-Za-z ]+):\s+/', 'PHP $1: ', $message) ?? $message;
    $message = preg_replace('/[^\s@"\'<>(),;]+@[^\s@"\'<>(),;]+\.[A-Za-z]{2,}/', '[email]', $message) ?? $message;
    $message = preg_replace('/\b\d{1,3}(?:\.\d{1,3}){3}\b/', '[ip]', $message) ?? $message;
    // Long runs of letters and digits mixed are tokens or hashes; paths and names are not.
    $message = preg_replace_callback('/(?<![\/\w])[A-Za-z0-9+=_-]{20,}/', static fn(array $m): string
        => preg_match('/\d/', $m[0]) && preg_match('/[A-Za-z]/', $m[0]) ? '[token]' : $m[0], $message) ?? $message;
    $message = trim(preg_replace('/\s+/', ' ', $message) ?? $message);
    return mb_strlen($message) > 200 ? mb_substr($message, 0, 199) . '…' : $message;
}
