<?php
declare(strict_types=1);

function api_action_handlers(): array
{
    static $handlers = null;
    if (is_array($handlers)) {
        return $handlers;
    }

    $handlers = [
        'forgot_password'  => 'forgot_password_action',
        'reset_password'   => 'reset_password_action',
        'request_email_verification_link' => 'request_email_verification_link_action',
        'confirm_email_verification' => 'confirm_email_verification_action',
        'register_proof'   => 'register_proof_action',
        'register'         => 'register_action',
        'login'            => 'login_action',
        'social_auth'      => 'social_auth_action',
        'refresh_session' => 'refresh_session_action',
        'logout_session' => 'logout_session_action',
        'set_credentials' => 'set_credentials_action',
        'update_profile' => 'update_profile_action',
        'me' => 'me_action',
        'app_status' => 'app_status_action',
        'claim_quick_start' => 'claim_quick_start_action',
        'scan_receipt' => 'scan_receipt_action',
        'admin_panel_premium_mutate' => 'admin_panel_premium_mutate_action',
        'admin_panel_premium_list' => 'admin_panel_premium_list_action',
        'subscription_sandbox_session' => 'subscription_sandbox_session_action',
        'subscription_sandbox_verify' => 'subscription_sandbox_verify_action',
        'request_account_deletion_link' => 'request_account_deletion_link_action',
        'confirm_account_deletion' => 'confirm_account_deletion_action',
        'trips' => 'trips_action',
        'travel_place_photo' => 'travel_place_photo_action',
        'list_trip_live_locations' => 'list_trip_live_locations_action',
        'start_trip_live_location' => 'start_trip_live_location_action',
        'update_trip_live_location' => 'update_trip_live_location_action',
        'stop_trip_live_location' => 'stop_trip_live_location_action',
        'list_travel_places' => 'list_travel_places_action',
        'save_travel_place' => 'save_travel_place_action',
        'delete_travel_place' => 'delete_travel_place_action',
        'all_users' => 'all_users_action',
        'search_users' => 'search_users_action',
        'friends_list' => 'friends_list_action',
        'get_friend_link' => 'get_friend_link_action',
        'resolve_friend_link' => 'resolve_friend_link_action',
        'send_friend_invite' => 'send_friend_invite_action',
        'respond_friend_invite' => 'respond_friend_invite_action',
        'cancel_friend_invite' => 'cancel_friend_invite_action',
        'remove_friend' => 'remove_friend_action',
        'create_trip' => 'create_trip_action',
        'create_solo_trip' => 'create_solo_trip_action',
        'update_trip' => 'update_trip_action',
        'delete_trip' => 'delete_trip_action',
        'add_trip_members' => 'add_trip_members_action',
        'add_trip_guest' => 'add_trip_guest_action',
        'add_quick_split' => 'add_quick_split_action',
        'update_quick_split' => 'update_quick_split_action',
        'delete_quick_split' => 'delete_quick_split_action',
        'list_quick_splits' => 'list_quick_splits_action',
        'get_quick_split' => 'get_quick_split_action',
        'move_quick_split_to_trip' => 'move_quick_split_to_trip_action',
        'share_quick_split' => 'share_quick_split_action',
        'revoke_quick_split_share' => 'revoke_quick_split_share_action',
        'rename_trip_guest' => 'rename_trip_guest_action',
        'remove_trip_member' => 'remove_trip_member_action',
        'leave_trip' => 'leave_trip_action',
        'update_trip_member_role' => 'update_trip_member_role_action',
        'users' => 'users_action',
        'upload_trip_image' => 'upload_trip_image_action',
        'upload_receipt' => 'upload_receipt_action',
        'upload_avatar' => 'upload_avatar_action',
        'image_crop_source' => 'image_crop_source_action',
        'update_image_crop' => 'update_image_crop_action',
        'upload_travel_photo_source' => 'upload_travel_photo_source_action',
        'remove_avatar' => 'remove_avatar_action',
        'list_expense_reactions'  => 'list_expense_reactions_action',
        'toggle_expense_reaction' => 'toggle_expense_reaction_action',
        'list_expense_comment_reactions' => 'list_expense_comment_reactions_action',
        'toggle_expense_comment_reaction' => 'toggle_expense_comment_reaction_action',
        'list_expense_comments'   => 'list_expense_comments_action',
        'add_expense_comment'     => 'add_expense_comment_action',
        'update_expense_comment'  => 'update_expense_comment_action',
        'delete_expense_comment'  => 'delete_expense_comment_action',
        'add_expense' => 'add_expense_action',
        'update_expense' => 'update_expense_action',
        'delete_expense' => 'delete_expense_action',
        'list_expenses' => 'list_expenses_action',
        'balances' => 'balances_action',
        'create_trip_payment' => 'create_trip_payment_action',
        'create_trip_payment_request' => 'create_trip_payment_request_action',
        'trip_member_payment_details' => 'trip_member_payment_details_action',
        'trip_payment_request_details' => 'trip_payment_request_details_action',
        'mark_trip_payment_request_sent' => 'mark_trip_payment_request_sent_action',
        'cancel_trip_payment_request' => 'cancel_trip_payment_request_action',
        'decline_trip_payment_request' => 'decline_trip_payment_request_action',
        'confirm_trip_payment_received' => 'confirm_trip_payment_received_action',
        'cancel_trip_payment_sent' => 'cancel_trip_payment_sent_action',
        'report_trip_payment_not_received' => 'report_trip_payment_not_received_action',
        'end_trip' => 'end_trip_action',
        'trip_export' => 'trip_export_action',
        'travel_year_summary' => 'travel_year_summary_action',
        'analytics_summary' => 'analytics_summary_action',
        'set_account_locale' => 'set_account_locale_action',
        'set_ready_to_settle' => 'set_ready_to_settle_action',
        'mark_settlement_sent' => 'mark_settlement_sent_action',
        'cancel_settlement_sent' => 'cancel_settlement_sent_action',
        'report_settlement_not_received' => 'report_settlement_not_received_action',
        'confirm_settlement_received' => 'confirm_settlement_received_action',
        'remind_settlement' => 'remind_settlement_action',
        'list_notifications' => 'list_notifications_action',
        'list_notifications_global' => 'list_notifications_global_action',
        'mark_notifications_read' => 'mark_notifications_read_action',
        'mark_notifications_read_global' => 'mark_notifications_read_global_action',
        'register_push_token' => 'register_push_token_action',
        'unregister_push_token' => 'unregister_push_token_action',
        'get_notification_preferences' => 'get_notification_preferences_action',
        'update_notification_preferences' => 'update_notification_preferences_action',
        'create_trip_invite' => 'create_trip_invite_action',
        'preview_trip_invite' => 'preview_trip_invite_action',
        'decline_trip_invite' => 'decline_trip_invite_action',
        'list_received_trip_invitations' => 'list_received_trip_invitations_action',
        'list_pending_trip_invitations' => 'list_pending_trip_invitations_action',
        'revoke_trip_invitation' => 'revoke_trip_invitation_action',
        'join_trip_invite' => 'join_trip_invite_action',
        'workspace_snapshot' => 'workspace_snapshot_action',
        'list_trip_activity' => 'list_trip_activity_action',
        'shared_trips_with_user' => 'shared_trips_with_user_action',
        'generate_order' => 'generate_order_action',
        'list_orders' => 'list_orders_action',
        // ── Admin Panel v2 (session auth + RBAC) ──────────────────────────────
        'admin_panel_login'             => 'admin_panel_login_action',
        'admin_panel_verify_2fa'        => 'admin_panel_verify_2fa_action',
        'admin_panel_logout'            => 'admin_panel_logout_action',
        'admin_panel_session_check'     => 'admin_panel_session_check_action',
        'admin_panel_setup_totp'        => 'admin_panel_setup_totp_action',
        'admin_panel_confirm_totp'      => 'admin_panel_confirm_totp_action',
        'admin_panel_active_sessions'   => 'admin_panel_active_sessions_action',
        'admin_panel_revoke_session'    => 'admin_panel_revoke_session_action',
        'admin_panel_dashboard'         => 'admin_panel_dashboard_action',
        'admin_panel_system_health'     => 'admin_panel_system_health_action',
        'admin_panel_security_overview' => 'admin_panel_security_overview_action',
        'admin_panel_user_search'       => 'admin_panel_user_search_action',
        'admin_panel_user_detail'       => 'admin_panel_user_detail_action',
        'admin_panel_user_suspend'      => 'admin_panel_user_suspend_action',
        'admin_panel_user_reactivate'   => 'admin_panel_user_reactivate_action',
        'admin_panel_user_delete'       => 'admin_panel_user_delete_action',
        'admin_panel_clear_push_tokens' => 'admin_panel_clear_push_tokens_action',
        'admin_panel_user_sign_out_everywhere' => 'admin_panel_user_sign_out_everywhere_action',
        'admin_panel_features'          => 'admin_panel_features_action',
        'admin_panel_feature_set_mode'  => 'admin_panel_feature_set_mode_action',
        'admin_panel_user_feature_set'  => 'admin_panel_user_feature_set_action',
        'admin_panel_push_queue'        => 'admin_panel_push_queue_action',
        'admin_panel_push_retry'        => 'admin_panel_push_retry_action',
        'admin_panel_incidents'         => 'admin_panel_incidents_action',
        'admin_panel_create_incident'   => 'admin_panel_create_incident_action',
        'admin_panel_update_incident'   => 'admin_panel_update_incident_action',
        'admin_panel_audit_log'         => 'admin_panel_audit_log_action',
        'admin_panel_app_events'        => 'admin_panel_app_events_action',
        'admin_panel_admin_users'       => 'admin_panel_admin_users_action',
        'admin_panel_create_admin_user' => 'admin_panel_create_admin_user_action',
        'admin_panel_update_admin_user' => 'admin_panel_update_admin_user_action',
        'admin_panel_delete_admin_user' => 'admin_panel_delete_admin_user_action',
    ];

    return $handlers;
}

function dispatch_api_action(string $action): bool
{
    $action = trim($action);
    if ($action === '') {
        return false;
    }

    $handlers = api_action_handlers();
    if (!array_key_exists($action, $handlers)) {
        return false;
    }

    // Hide every admin route (including login and future admin actions) on the
    // public API. SERVER_NAME must come from the trusted web-server vhost.
    if (str_starts_with($action, 'admin_panel_')) {
        if (!admin_request_is_on_private_host($_SERVER)) {
            return false;
        }
        if (strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET')) === 'POST'
            && !admin_request_has_same_origin($_SERVER)) {
            json_out(['ok' => false, 'error' => 'Request origin is not allowed.'], 403);
        }
    }

    $handler = $handlers[$action];
    if (!is_string($handler) || $handler === '' || !function_exists($handler)) {
        throw new RuntimeException('Action handler is not available for "' . $action . '".');
    }

    $handler();
    return true;
}

/** Reject forwarded-host spoofing and wrong/default TLS virtual hosts. */
function admin_request_is_on_private_host(array $server): bool
{
    $expected = strtolower(trim(defined('ADMIN_PANEL_HOST') ? ADMIN_PANEL_HOST : 'ops.splyto.eu'));
    if ($expected === '' || !preg_match('/^[a-z0-9]+(?:[.-][a-z0-9]+)*$/D', $expected)) {
        return false;
    }
    $https = strtolower((string) ($server['HTTPS'] ?? ''));
    if ($https !== 'on' && $https !== '1') {
        return false;
    }
    $vhost = strtolower((string) ($server['SERVER_NAME'] ?? ''));
    $host = strtolower((string) ($server['HTTP_HOST'] ?? ''));
    return $vhost === $expected && ($host === $expected || $host === $expected . ':443');
}

/** Cookie-authenticated writes need an explicit same-origin browser request. */
function admin_request_has_same_origin(array $server): bool
{
    if (!admin_request_is_on_private_host($server)) {
        return false;
    }
    $host = strtolower((string) $server['SERVER_NAME']);
    $origin = strtolower((string) ($server['HTTP_ORIGIN'] ?? ''));
    return ($origin === 'https://' . $host || $origin === 'https://' . $host . ':443')
        && !in_array(strtolower((string) ($server['HTTP_SEC_FETCH_SITE'] ?? '')), ['cross-site', 'same-site'], true);
}
