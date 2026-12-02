<?php
declare(strict_types=1);

function db(): PDO
{
    static $pdo = null;
    if ($pdo instanceof PDO) {
        return $pdo;
    }

    if (DB_NAME === '' || DB_USER === '') {
        throw new RuntimeException('Database is not configured. Set TRIP_DB_NAME and TRIP_DB_USER in .env.');
    }

    $dsn = sprintf('mysql:host=%s;dbname=%s;charset=utf8mb4', DB_HOST, DB_NAME);
    $pdo = new PDO($dsn, DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);

    return $pdo;
}

function table_name(string $key): string
{
    $map = [
        'users' => DB_TABLE_PREFIX . 'users',
        'premium_partners' => DB_TABLE_PREFIX . 'premium_partners',
        'premium_grants' => DB_TABLE_PREFIX . 'premium_grants',
        'premium_events' => DB_TABLE_PREFIX . 'premium_events',
        'premium_trip_grants' => DB_TABLE_PREFIX . 'premium_trip_grants',
        'subscription_accounts' => DB_TABLE_PREFIX . 'subscription_accounts',
        'subscription_sandbox_attempts' => DB_TABLE_PREFIX . 'subscription_sandbox_attempts',
        'subscription_sandbox_purchases' => DB_TABLE_PREFIX . 'subscription_sandbox_purchases',
        'trips' => DB_TABLE_PREFIX . 'trips',
        'live_locations' => DB_TABLE_PREFIX . 'live_locations',
        'travel_places' => DB_TABLE_PREFIX . 'travel_places',
        'trip_members' => DB_TABLE_PREFIX . 'trip_members',
        'expenses' => DB_TABLE_PREFIX . 'expenses',
        'expense_participants' => DB_TABLE_PREFIX . 'expense_participants',
        'expense_items' => DB_TABLE_PREFIX . 'expense_items',
        'expense_item_participants' => DB_TABLE_PREFIX . 'expense_item_participants',
        'quick_splits' => DB_TABLE_PREFIX . 'quick_splits',
        'quick_split_people' => DB_TABLE_PREFIX . 'quick_split_people',
        'quick_split_items' => DB_TABLE_PREFIX . 'quick_split_items',
        'quick_split_item_people' => DB_TABLE_PREFIX . 'quick_split_item_people',
        'quick_split_shares' => DB_TABLE_PREFIX . 'quick_split_shares',
        'feature_flags' => DB_TABLE_PREFIX . 'feature_flags',
        'user_features' => DB_TABLE_PREFIX . 'user_features',
        'ai_scans' => DB_TABLE_PREFIX . 'ai_scans',
        'ai_budget' => DB_TABLE_PREFIX . 'ai_budget',
        'expense_reactions'    => DB_TABLE_PREFIX . 'expense_reactions',
        'expense_comment_reactions' => DB_TABLE_PREFIX . 'expense_comment_reactions',
        'expense_comments'     => DB_TABLE_PREFIX . 'expense_comments',
        'expense_comment_mentions' => DB_TABLE_PREFIX . 'expense_comment_mentions',
        'settlements' => DB_TABLE_PREFIX . 'settlements',
        'payments' => DB_TABLE_PREFIX . 'payments',
        'notifications' => DB_TABLE_PREFIX . 'notifications',
        'random_orders' => DB_TABLE_PREFIX . 'random_orders',
        'random_order_members' => DB_TABLE_PREFIX . 'random_order_members',
        'random_draw_state' => DB_TABLE_PREFIX . 'random_draw_state',
        'friends' => DB_TABLE_PREFIX . 'friends',
        'friend_link_tokens' => DB_TABLE_PREFIX . 'friend_link_tokens',
        'friend_link_resolutions' => DB_TABLE_PREFIX . 'friend_link_resolutions',
        'request_limits' => DB_TABLE_PREFIX . 'request_limits',
        'upload_daily_usage' => DB_TABLE_PREFIX . 'upload_daily_usage',
        'refresh_tokens' => DB_TABLE_PREFIX . 'refresh_tokens',
        'push_tokens' => DB_TABLE_PREFIX . 'user_push_tokens',
        'push_queue' => DB_TABLE_PREFIX . 'push_queue',
        'notification_preferences' => DB_TABLE_PREFIX . 'user_notification_preferences',
        'report_deliveries' => DB_TABLE_PREFIX . 'report_deliveries',
        'fx_rate_cache' => DB_TABLE_PREFIX . 'fx_rate_cache',
        'fx_rate_recent' => DB_TABLE_PREFIX . 'fx_rate_recent',
        'schema_migrations' => DB_TABLE_PREFIX . 'schema_migrations',
        'settlement_reminder_state' => DB_TABLE_PREFIX . 'settlement_reminder_state',
        'mutation_idempotency' => DB_TABLE_PREFIX . 'mutation_idempotency',
        'password_resets'      => DB_TABLE_PREFIX . 'password_resets',
        'email_verification_tokens' => DB_TABLE_PREFIX . 'email_verification_tokens',
        'account_action_tokens' => DB_TABLE_PREFIX . 'account_action_tokens',
        'account_deletion_reason_counts' => DB_TABLE_PREFIX . 'account_deletion_reason_counts',
        'feature_usage_counts' => DB_TABLE_PREFIX . 'feature_usage_counts',
        'user_identities' => DB_TABLE_PREFIX . 'user_identities',
        'trip_invites'         => DB_TABLE_PREFIX . 'trip_invites',
        'trip_invite_preview_tokens' => DB_TABLE_PREFIX . 'trip_invite_preview_tokens',
        'app_events'      => DB_TABLE_PREFIX . 'app_events',
        // Admin panel v2
        'admin_users'     => DB_TABLE_PREFIX . 'admin_users',
        'admin_sessions'  => DB_TABLE_PREFIX . 'admin_sessions',
        'admin_audit_log' => DB_TABLE_PREFIX . 'admin_audit_log',
        'admin_incidents' => DB_TABLE_PREFIX . 'admin_incidents',
    ];

    $raw = $map[$key] ?? '';
    if ($raw === '' || !preg_match('/^[A-Za-z0-9_]+$/', $raw)) {
        throw new RuntimeException('Invalid table mapping for key: ' . $key);
    }

    return '`' . $raw . '`';
}
