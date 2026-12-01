<?php
declare(strict_types=1);

require_once __DIR__ . '/helpers/api_core_helpers.php';
require_once __DIR__ . '/helpers/helper_ops_status.php';
require_once __DIR__ . '/helpers/helper_email.php';
require_once __DIR__ . '/helpers/helper_app_events.php';

require_once __DIR__ . '/actions/auth_actions.php';
require_once __DIR__ . '/actions/quick_start_actions.php';
require_once __DIR__ . '/helpers/helper_trip_guests.php';
require_once __DIR__ . '/actions/subscription_sandbox_actions.php';
require_once __DIR__ . '/actions/auth_social_actions.php';
require_once __DIR__ . '/actions/password_reset_actions.php';
require_once __DIR__ . '/actions/email_verification_actions.php';
require_once __DIR__ . '/actions/account_lifecycle_actions.php';
require_once __DIR__ . '/actions/friends_actions.php';
require_once __DIR__ . '/actions/trips_actions.php';
require_once __DIR__ . '/actions/travel_places_actions.php';
require_once __DIR__ . '/actions/live_location_actions.php';
require_once __DIR__ . '/actions/uploads_actions.php';
require_once __DIR__ . '/actions/image_crop_actions.php';
require_once __DIR__ . '/actions/expenses_actions.php';
require_once __DIR__ . '/actions/quick_splits_actions.php';
require_once __DIR__ . '/actions/expense_social_actions.php';
require_once __DIR__ . '/actions/settlements_actions.php';
require_once __DIR__ . '/actions/notifications_actions.php';
require_once __DIR__ . '/actions/orders_actions.php';
require_once __DIR__ . '/actions/workspace_actions.php';
require_once __DIR__ . '/actions/admin_panel_actions.php';
require_once __DIR__ . '/actions/premium_actions.php';
require_once __DIR__ . '/actions/feature_flags_actions.php';
require_once __DIR__ . '/actions/receipt_scan_actions.php';
require_once __DIR__ . '/actions/trip_reports_actions.php';
require_once __DIR__ . '/actions/analytics_actions.php';
require_once __DIR__ . '/actions/app_status_actions.php';

require_once __DIR__ . '/http/action_router.php';
