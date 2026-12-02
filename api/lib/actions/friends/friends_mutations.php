<?php
declare(strict_types=1);

/** Invite notifications one sender can cause one person per UTC day (docs/api/friend-invites.md). */
const FRIEND_INVITE_NOTIFICATIONS_PER_PAIR_PER_DAY = 3;

/** After someone refuses or removes a sender, that sender cannot invite them again for this long. */
function friend_invite_refusal_cooldown_seconds(): int
{
    return 30 * 86400;
}

function send_friend_invite_action(): void
{
    require_post();
    $me = get_me();
    $body = read_json();
    $meId = (int) ($me['id'] ?? 0);
    $targetUserId = (int) ($body['user_id'] ?? 0);
    if ($targetUserId <= 0) {
        json_out(['ok' => false, 'error' => 'user_id is required.'], 400);
    }

    $pdo = db();
    enforce_rate_limit(
        $pdo,
        'friends_invite_ip',
        client_ip_address(),
        RATE_LIMIT_FRIENDS_INVITE_IP_MAX,
        RATE_LIMIT_MUTATION_WINDOW_SEC
    );
    enforce_rate_limit(
        $pdo,
        'friends_invite_actor',
        (string) $meId,
        RATE_LIMIT_FRIENDS_INVITE_USER_MAX,
        RATE_LIMIT_MUTATION_WINDOW_SEC
    );

    [$userAId, $userBId] = friend_pair_ids($meId, $targetUserId);
    // Only people the sender reached by friend link or QR code, shares a trip with, or
    // who already invited the sender. Everyone else looks like an unknown id, so the
    // endpoint cannot list users or reach strangers (docs/api/friend-invites.md).
    if (!friend_invite_target_reachable($pdo, $meId, $targetUserId)) {
        json_out(['ok' => false, 'error' => 'User not found.'], 404);
    }
    $targetUser = find_public_user_by_id($pdo, $targetUserId, true);
    if (!$targetUser) {
        json_out(['ok' => false, 'error' => 'User not found.'], 404);
    }

    $friendsTable = table_name('friends');
    $requestId = 0;
    $status = 'pending';
    $created = false;
    $autoAccepted = false;

    $pdo->beginTransaction();
    try {
        $existingStmt = $pdo->prepare(
            'SELECT id, requested_by, status, closed_by, responded_at
             FROM ' . $friendsTable . '
             WHERE user_a_id = :user_a_id
               AND user_b_id = :user_b_id
             LIMIT 1
             FOR UPDATE'
        );
        $existingStmt->execute([
            'user_a_id' => $userAId,
            'user_b_id' => $userBId,
        ]);
        $existing = $existingStmt->fetch();

        if (!$existing) {
            $insert = $pdo->prepare(
                'INSERT INTO ' . $friendsTable . '
                 (user_a_id, user_b_id, requested_by, status, responded_at)
                 VALUES (:user_a_id, :user_b_id, :requested_by, "pending", NULL)'
            );
            $insert->execute([
                'user_a_id' => $userAId,
                'user_b_id' => $userBId,
                'requested_by' => $meId,
            ]);
            $requestId = (int) $pdo->lastInsertId();
            $status = 'pending';
            $created = true;
        } else {
            $requestId = (int) ($existing['id'] ?? 0);
            $existingStatus = strtolower(trim((string) ($existing['status'] ?? '')));
            $existingRequestedBy = (int) ($existing['requested_by'] ?? 0);

            if ($existingStatus === 'accepted') {
                $pdo->rollBack();
                json_out(['ok' => false, 'error' => 'Already friends.'], 409);
            }

            if ($existingStatus === 'pending' && $existingRequestedBy === $meId) {
                $pdo->rollBack();
                json_out(['ok' => false, 'error' => 'Invite already sent.'], 409);
            }

            if ($existingStatus === 'pending' && $existingRequestedBy !== $meId) {
                $update = $pdo->prepare(
                    'UPDATE ' . $friendsTable . '
                     SET status = "accepted",
                         responded_at = UTC_TIMESTAMP()
                     WHERE id = :id'
                );
                $update->execute(['id' => $requestId]);
                $status = 'accepted';
                $autoAccepted = true;
            } else {
                // The other person refused or removed the sender: no new invite from
                // the sender for 30 days.
                $closedBy = (int) ($existing['closed_by'] ?? 0);
                $closedAt = strtotime((string) ($existing['responded_at'] ?? '') . ' UTC');
                if ($closedBy === $targetUserId && $closedAt !== false
                    && $closedAt > time() - friend_invite_refusal_cooldown_seconds()) {
                    $pdo->rollBack();
                    json_out(['ok' => false, 'error' => 'Invite already sent.'], 409);
                }
                $update = $pdo->prepare(
                    'UPDATE ' . $friendsTable . '
                     SET requested_by = :requested_by,
                         status = "pending",
                         responded_at = NULL,
                         closed_by = NULL,
                         created_at = UTC_TIMESTAMP()
                     WHERE id = :id'
                );
                $update->execute([
                    'requested_by' => $meId,
                    'id' => $requestId,
                ]);
                $status = 'pending';
            }
        }

        if ($autoAccepted) {
            mark_friend_invitation_notification_read($pdo, $meId, $requestId);
        } elseif (rate_limit_try($pdo, 'friend_invite_notify_pair', $meId . ':' . $targetUserId,
            FRIEND_INVITE_NOTIFICATIONS_PER_PAIR_PER_DAY, 86400)) {
            // Cancelling and sending again must not turn into a stream of pushes: the
            // invite is still stored, but only the first few per day notify the person.
            create_user_notification($pdo, 0, $targetUserId, 'friend_invite_received',
                'Friend invite', actor_display_name($me) . ' sent you a friend invite.',
                ['request_id' => $requestId, 'from_user_id' => $meId, 'status' => 'pending']);
        }

        $pdo->commit();
    } catch (Throwable $error) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $error;
    }

    if ($autoAccepted && $requestId > 0) {
        create_user_notification(
            $pdo,
            0,
            $targetUserId,
            'friend_invite_accepted',
            'Invite accepted',
            actor_display_name($me) . ' accepted your friend invite.',
            [
                'request_id' => $requestId,
                'from_user_id' => $meId,
                'status' => 'accepted',
            ]
        );
    }

    json_out([
        'ok' => true,
        'request_id' => $requestId,
        'status' => $status,
        'created' => $created,
        'auto_accepted' => $autoAccepted,
        'user' => friend_user_payload_from_row($targetUser),
    ]);
}

function respond_friend_invite_action(): void
{
    require_post();
    $me = get_me();
    $body = read_json();
    $meId = (int) ($me['id'] ?? 0);
    $requestId = (int) ($body['request_id'] ?? 0);
    if ($requestId <= 0) {
        json_out(['ok' => false, 'error' => 'request_id is required.'], 400);
    }
    $accept = (bool) ($body['accept'] ?? false);

    $pdo = db();
    enforce_rate_limit(
        $pdo,
        'friends_respond_ip',
        client_ip_address(),
        RATE_LIMIT_SEARCH_IP_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );
    enforce_rate_limit(
        $pdo,
        'friends_respond_actor',
        (string) $meId,
        RATE_LIMIT_SEARCH_USER_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );

    $friendsTable = table_name('friends');
    $request = null;
    $otherUserId = 0;
    $nextStatus = $accept ? 'accepted' : 'rejected';

    $pdo->beginTransaction();
    try {
        $select = $pdo->prepare(
            'SELECT id, user_a_id, user_b_id, requested_by, status
             FROM ' . $friendsTable . '
             WHERE id = :id
             LIMIT 1
             FOR UPDATE'
        );
        $select->execute(['id' => $requestId]);
        $request = $select->fetch();
        if (!$request) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Request not found.'], 404);
        }

        $currentStatus = strtolower(trim((string) ($request['status'] ?? '')));
        if ($currentStatus !== 'pending') {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Request is no longer pending.'], 409);
        }

        $userAId = (int) ($request['user_a_id'] ?? 0);
        $userBId = (int) ($request['user_b_id'] ?? 0);
        $requestedBy = (int) ($request['requested_by'] ?? 0);
        if ($meId !== $userAId && $meId !== $userBId) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Access denied for this request.'], 403);
        }
        if ($requestedBy === $meId) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Cannot respond to your own invite.'], 403);
        }

        $otherUserId = $requestedBy;
        $update = $pdo->prepare(
            'UPDATE ' . $friendsTable . '
             SET status = :status,
                 responded_at = UTC_TIMESTAMP(),
                 closed_by = :closed_by
             WHERE id = :id'
        );
        $update->execute([
            'status' => $nextStatus,
            'closed_by' => $nextStatus === 'rejected' ? $meId : null,
            'id' => $requestId,
        ]);

        mark_friend_invitation_notification_read($pdo, $meId, $requestId);

        $pdo->commit();
    } catch (Throwable $error) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $error;
    }

    if ($accept && $otherUserId > 0 && $requestId > 0) {
        create_user_notification(
            $pdo,
            0,
            $otherUserId,
            'friend_invite_accepted',
            'Invite accepted',
            actor_display_name($me) . ' accepted your friend invite.',
            [
                'request_id' => $requestId,
                'from_user_id' => $meId,
                'status' => $nextStatus,
            ]
        );
    }

    if ($accept) {
        app_event($pdo, $meId, 'friend.accepted', 'friends', $requestId);
    }
    $otherUser = find_public_user_by_id($pdo, $otherUserId);
    json_out([
        'ok' => true,
        'request_id' => $requestId,
        'status' => $nextStatus,
        'user' => $otherUser ? friend_user_payload_from_row($otherUser) : null,
    ]);
}

function cancel_friend_invite_action(): void
{
    require_post();
    $me = get_me();
    $body = read_json();
    $meId = (int) ($me['id'] ?? 0);
    $requestId = (int) ($body['request_id'] ?? 0);
    if ($requestId <= 0) {
        json_out(['ok' => false, 'error' => 'request_id is required.'], 400);
    }

    $pdo = db();
    enforce_rate_limit(
        $pdo,
        'friends_cancel_ip',
        client_ip_address(),
        RATE_LIMIT_SEARCH_IP_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );
    enforce_rate_limit(
        $pdo,
        'friends_cancel_actor',
        (string) $meId,
        RATE_LIMIT_SEARCH_USER_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );

    $friendsTable = table_name('friends');
    $otherUserId = 0;

    $pdo->beginTransaction();
    try {
        $select = $pdo->prepare(
            'SELECT id, user_a_id, user_b_id, requested_by, status
             FROM ' . $friendsTable . '
             WHERE id = :id
             LIMIT 1
             FOR UPDATE'
        );
        $select->execute(['id' => $requestId]);
        $request = $select->fetch();
        if (!$request) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Request not found.'], 404);
        }

        $userAId = (int) ($request['user_a_id'] ?? 0);
        $userBId = (int) ($request['user_b_id'] ?? 0);
        $requestedBy = (int) ($request['requested_by'] ?? 0);
        if ($meId !== $userAId && $meId !== $userBId) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Access denied for this request.'], 403);
        }
        if ($requestedBy !== $meId) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Only sender can cancel this invite.'], 403);
        }

        $currentStatus = strtolower(trim((string) ($request['status'] ?? '')));
        if ($currentStatus !== 'pending') {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Only pending invites can be cancelled.'], 409);
        }

        $otherUserId = $userAId === $meId ? $userBId : $userAId;
        $update = $pdo->prepare(
            'UPDATE ' . $friendsTable . '
             SET status = "rejected",
                 responded_at = UTC_TIMESTAMP(),
                 closed_by = :closed_by
             WHERE id = :id'
        );
        $update->execute(['id' => $requestId, 'closed_by' => $meId]);

        mark_friend_invitation_notification_read($pdo, $otherUserId, $requestId);

        $pdo->commit();
    } catch (Throwable $error) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $error;
    }

    $otherUser = find_public_user_by_id($pdo, $otherUserId);
    json_out([
        'ok' => true,
        'request_id' => $requestId,
        'status' => 'rejected',
        'user' => $otherUser ? friend_user_payload_from_row($otherUser) : null,
    ]);
}

function remove_friend_action(): void
{
    require_post();
    $me = get_me();
    $body = read_json();
    $meId = (int) ($me['id'] ?? 0);
    $targetUserId = (int) ($body['user_id'] ?? 0);
    if ($targetUserId <= 0) {
        json_out(['ok' => false, 'error' => 'user_id is required.'], 400);
    }

    $pdo = db();
    enforce_rate_limit(
        $pdo,
        'friends_remove_ip',
        client_ip_address(),
        RATE_LIMIT_SEARCH_IP_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );
    enforce_rate_limit(
        $pdo,
        'friends_remove_actor',
        (string) $meId,
        RATE_LIMIT_SEARCH_USER_MAX,
        RATE_LIMIT_SEARCH_WINDOW_SEC
    );

    [$userAId, $userBId] = friend_pair_ids($meId, $targetUserId);
    $friendsTable = table_name('friends');

    $pdo->beginTransaction();
    try {
        $select = $pdo->prepare(
            'SELECT id, status
             FROM ' . $friendsTable . '
             WHERE user_a_id = :user_a_id
               AND user_b_id = :user_b_id
             LIMIT 1
             FOR UPDATE'
        );
        $select->execute([
            'user_a_id' => $userAId,
            'user_b_id' => $userBId,
        ]);
        $request = $select->fetch();
        if (!$request) {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Friendship not found.'], 404);
        }

        $currentStatus = strtolower(trim((string) ($request['status'] ?? '')));
        if ($currentStatus !== 'accepted') {
            $pdo->rollBack();
            json_out(['ok' => false, 'error' => 'Only accepted friends can be removed.'], 409);
        }

        $update = $pdo->prepare(
            'UPDATE ' . $friendsTable . '
             SET requested_by = :requested_by,
                 status = "rejected",
                 responded_at = UTC_TIMESTAMP(),
                 closed_by = :closed_by
             WHERE id = :id'
        );
        $update->execute([
            'closed_by' => $meId,
            'requested_by' => $meId,
            'id' => (int) ($request['id'] ?? 0),
        ]);

        $pdo->commit();
    } catch (Throwable $error) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $error;
    }

    $targetUser = find_public_user_by_id($pdo, $targetUserId);
    json_out([
        'ok' => true,
        'user' => $targetUser ? friend_user_payload_from_row($targetUser) : null,
    ]);
}

// The invitation remains in history after a response or cancellation.
function mark_friend_invitation_notification_read(PDO $pdo, int $userId, int $requestId): void
{
    $stmt = $pdo->prepare('UPDATE ' . table_name('notifications') . '
        SET is_read = 1, read_at = COALESCE(read_at, CURRENT_TIMESTAMP)
        WHERE user_id = :user_id AND type = "friend_invite_received"
          AND CAST(JSON_EXTRACT(payload_json, "$.request_id") AS UNSIGNED) = :request_id AND is_read = 0');
    $stmt->execute(['user_id' => $userId, 'request_id' => $requestId]);
}
