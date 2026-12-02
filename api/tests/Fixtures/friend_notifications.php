<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require __DIR__ . '/isolated_mysql.php';
require __DIR__ . '/../../lib/helpers/helper_trip.php';
require __DIR__ . '/../../lib/helpers/helper_pagination.php';
require __DIR__ . '/../../lib/actions/notifications_actions.php';
require __DIR__ . '/../../lib/actions/friends/friends_helpers.php';
require __DIR__ . '/../../lib/actions/friends/friends_mutations.php';
require __DIR__ . '/../../lib/actions/friends/friends_links.php';
require __DIR__ . '/../../lib/actions/friends/friends_search.php';
if (!function_exists('ids_from_csv')) { function ids_from_csv(string $csv): array { return []; } }
if (!function_exists('str_length')) { function str_length(string $v): int { return mb_strlen($v); } }
foreach (['RATE_LIMIT_FRIENDS_INVITE_IP_MAX','RATE_LIMIT_FRIENDS_INVITE_USER_MAX','RATE_LIMIT_MUTATION_WINDOW_SEC','RATE_LIMIT_SEARCH_IP_MAX','RATE_LIMIT_SEARCH_USER_MAX','RATE_LIMIT_SEARCH_WINDOW_SEC'] as $key) define($key, 100);
class Response extends RuntimeException {
    public function __construct(public array $payload, public int $status) { parent::__construct(); }
}
function json_out(array $payload, int $status = 200): void { throw new Response($payload, $status); }
function table_name(string $key): string { return 'trip_' . $key; }
function db(): PDO { return $GLOBALS['pdo']; }
function get_me(): array { return ['id'=>$GLOBALS['actor'], 'nickname'=>'User '.$GLOBALS['actor']]; }
function require_post(): void {}
function read_json(): array { return $GLOBALS['body']; }
function client_ip_address(): string { return '192.0.2.1'; }
function enforce_rate_limit(...$args): void {}
function rate_limit_try(PDO $pdo, string $scope, string $subject, int $max, int $window): bool {
    $key = $scope . '|' . $subject;
    $GLOBALS['limits'][$key] = ($GLOBALS['limits'][$key] ?? 0) + 1;
    return $GLOBALS['limits'][$key] <= $max;
}
function avatar_public_url(?string $path): ?string { return $path ? 'https://example.test/' . $path : null; }
function avatar_thumb_public_url(?string $path): ?string { return $path ? 'https://example.test/thumb/' . $path : null; }
function users_name_columns_available(PDO $pdo): bool { return false; }
function users_active_filter_sql(...$args): string { return ''; }
function normalize_me_name_value($value): ?string { return $value ?: null; }
function combine_full_name($first, $last): ?string { return null; }
function me_display_name(array $user): string { return $user['nickname']; }
function normalize_user_ids(array $ids): array { return array_values(array_unique(array_filter(array_map('intval', $ids), fn($id)=>$id>0))); }
function push_should_queue_notification_type(string $type): bool { return true; }
// Like the real preference lookup, run a SELECT between the notification INSERT and the push queue.
function user_allows_push_notification(PDO $pdo, ...$args): bool { $pdo->query('SELECT 1')->fetchAll(); return true; }
function queue_push_notification(...$args): void { $GLOBALS['pushes'][] = $args; }
function log_api_exception(...$args): void { throw new RuntimeException('Unexpected push failure'); }
function app_event(...$args): void {}
class_alias(class_exists('Pdo\\Sqlite') ? 'Pdo\\Sqlite' : PDO::class, 'FriendSQLiteBase');
class FriendSQLite extends FriendSQLiteBase {
    public function prepare(string $query, array $options = []): PDOStatement|false {
        return parent::prepare(str_replace(['FOR UPDATE', 'UTC_TIMESTAMP()'], ['', 'CURRENT_TIMESTAMP'], $query), $options);
    }
}
$mysql = getenv('SPLYTO_ISOLATED_MYSQL') === '1';
$pdo = $mysql ? isolated_test_mysql() : new FriendSQLite('sqlite::memory:', null, null,
    [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);
if ($mysql) {
    foreach (['trip_notifications','trip_friend_link_resolutions','trip_friends','trip_trip_members','trip_trips','trip_users'] as $table) $pdo->exec('DROP TABLE IF EXISTS '.$table);
} else {
    $pdo->exec('PRAGMA foreign_keys=ON');
}
$idType = $mysql ? 'INT UNSIGNED' : 'INTEGER';
$id = $idType . ' PRIMARY KEY ' . ($mysql ? 'AUTO_INCREMENT' : 'AUTOINCREMENT');
$pdo->exec('CREATE TABLE trip_users (id '.$idType.' PRIMARY KEY, nickname VARCHAR(64), avatar_path TEXT, guest_trip_id INT NULL, email VARCHAR(190) NULL)');
$pdo->exec('INSERT INTO trip_users VALUES (1,"One",NULL,NULL,NULL),(2,"Two",NULL,NULL,"two.person@example.test"),(3,"Three",NULL,NULL,NULL),(4,"Guest",NULL,99,NULL)');
$pdo->exec('CREATE TABLE trip_friends (id '.$id.',user_a_id INT,user_b_id INT,requested_by INT,status VARCHAR(20),responded_at TIMESTAMP NULL,closed_by INT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,UNIQUE(user_a_id,user_b_id))');
$pdo->exec('CREATE TABLE trip_trips (id '.$idType.' PRIMARY KEY,name TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)');
$pdo->exec('CREATE TABLE trip_friend_link_resolutions (actor_user_id INT, target_user_id INT, resolved_at TIMESTAMP, PRIMARY KEY(actor_user_id,target_user_id))');
$pdo->exec('CREATE TABLE trip_trip_members (trip_id INT, user_id INT)');
$pdo->exec('CREATE TABLE trip_notifications (id '.$id.',trip_id '.$idType.($mysql ? ' NOT NULL' : ' NULL').',user_id '.$idType.',type VARCHAR(48),title TEXT,body TEXT,payload_json '.($mysql ? 'JSON' : 'TEXT').',is_read INT DEFAULT 0,read_at TIMESTAMP NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(trip_id) REFERENCES trip_trips(id), FOREIGN KEY(user_id) REFERENCES trip_users(id))');
$migration = __DIR__.'/../../../sql/migrations/2026-10-23-persist-friend-notifications.sql';
if ($mysql) $pdo->exec(file_get_contents($migration));
$pushes=[]; $assertions=0;
function check(bool $ok): void { if (!$ok) throw new RuntimeException('Assertion failed at '.json_encode(debug_backtrace(DEBUG_BACKTRACE_IGNORE_ARGS,1))); $GLOBALS['assertions']++; }
function callAction(string $name, int $actor, array $body=[], array $query=[]): array {
    $GLOBALS['actor']=$actor; $GLOBALS['body']=$body; $_GET=$query;
    try { $name(); } catch (Response $r) { return [$r->status,$r->payload]; }
    throw new RuntimeException('Missing response');
}
function inbox(int $actor, array $query=[]): array { return callAction('list_notifications_global_action',$actor,[],['paged'=>1]+$query)[1]; }
// A trip guest (no account, named by another trip's owner) cannot be invited
// and its name is not returned.
$guestInvite=callAction('send_friend_invite_action',1,['user_id'=>4]);
check($guestInvite[0]===404 && !str_contains(json_encode($guestInvite[1]),'Guest'));
check((int)$pdo->query('SELECT COUNT(*) FROM trip_friends')->fetchColumn()===0);
// Without a friend link, QR code, shared trip or incoming invite a person cannot be
// invited, and the answer is the same as for an id that does not exist.
$stranger=callAction('send_friend_invite_action',1,['user_id'=>2]);
$unknown=callAction('send_friend_invite_action',1,['user_id'=>999]);
check($stranger[0]===404 && $stranger===$unknown && !str_contains(json_encode($stranger[1]),'Two'));
check((int)$pdo->query('SELECT COUNT(*) FROM trip_friends')->fetchColumn()===0 && count($pushes)===0);
// Opening the person's friend link (resolve_friend_link) opens the path for an hour.
friend_link_record_resolution($pdo,1,2);
friend_link_record_resolution($pdo,1,3);
// A new account with no trips receives one durable notification and one push.
check(callAction('send_friend_invite_action',1,['user_id'=>2])[0]===200);
$first=inbox(2); $id=$first['notifications'][0]['id'];
check($id>0 && $first['unread_count']===1 && count($first['notifications'])===1);
check($first['notifications'][0]['trip_id']===0 && count($pushes)===1);
// The push keeps the stored notification id; MySQL would otherwise hand back 0 and fail the queue FK.
check($pushes[0][7]===$id);
check(callAction('send_friend_invite_action',1,['user_id'=>2])[0]===409);
check(count(inbox(2)['notifications'])===1 && count($pushes)===1);
// Reading does not accept the invitation; the badge stays clear on reload.
check(callAction('mark_notifications_read_global_action',2)[1]['unread_count']===0);
check(inbox(2)['pending_friend_invites_count']===1 && inbox(2)['unread_count']===0);
check(callAction('respond_friend_invite_action',2,['request_id'=>1,'accept'=>true])[0]===200);
check(inbox(2)['notifications'][0]['id']===$id && inbox(2)['notifications'][0]['is_read']);
check(inbox(1)['notifications'][0]['type']==='friend_invite_accepted' && count($pushes)===2);
// Wrong recipient cannot read another account's notifications.
callAction('mark_notifications_read_global_action',3,['notification_ids'=>[inbox(1)['notifications'][0]['id']]]);
check(inbox(1)['unread_count']===1);
check(callAction('mark_notifications_read_global_action',1,['notification_ids'=>[-1]])[0]===400);
check(inbox(1)['unread_count']===1);
// Removing and re-inviting preserves prior history and creates a new event.
callAction('remove_friend_action',1,['user_id'=>2]);
callAction('send_friend_invite_action',1,['user_id'=>2]);
check(count(inbox(2)['notifications'])===2 && inbox(2)['unread_count']===1);
// Reciprocal invite accepts without a shared trip and consumes the unread invite.
check(callAction('send_friend_invite_action',2,['user_id'=>1])[1]['auto_accepted']);
check(inbox(2)['unread_count']===0 && count(inbox(2)['notifications'])===2);
// Cancellation retains history without an outstanding unread badge.
callAction('send_friend_invite_action',1,['user_id'=>3]);
callAction('cancel_friend_invite_action',1,['request_id'=>2]);
check(count(inbox(3)['notifications'])===1 && inbox(3)['unread_count']===0);
// Cursor and legacy lists both use durable rows without synthetic duplicates.
$page=inbox(2,['limit'=>1]);
check($page['pagination']['has_more'] && count($page['notifications'])===1);
$next=inbox(2,['limit'=>1,'cursor'=>$page['pagination']['next_cursor']]);
check($next['notifications'][0]['id']===$id && !$next['pagination']['has_more']);
$legacy=callAction('list_notifications_global_action',2)[1];
check(count($legacy['notifications'])===2 && $legacy['unread_count']===0);
if ($mysql) {
    // Simulate the legacy synthetic-only inbox, then replay the real migration.
    callAction('send_friend_invite_action',1,['user_id'=>3]);
    $pdo->exec('DELETE FROM trip_notifications WHERE type="friend_invite_received"');
    $pdo->exec(file_get_contents($migration));
    check(count(inbox(2)['notifications'])===1 && inbox(2)['unread_count']===0);
    check(count(inbox(3)['notifications'])===1 && inbox(3)['unread_count']===1);
    $pdo->exec(file_get_contents($migration));
    check(count(inbox(2)['notifications'])===1 && count(inbox(3)['notifications'])===1);
}
// History uses the actor's current photo, not the recipient's photo.
$pdo->exec("UPDATE trip_users SET avatar_path='one.jpg' WHERE id=1");
$pdo->exec("UPDATE trip_users SET avatar_path='two.jpg' WHERE id=2");
$photo=inbox(2)['notifications'][0];
check($photo['actor_user_id']===1);
check($photo['actor_avatar_url']==='https://example.test/one.jpg');
check($photo['actor_avatar_thumb_url']==='https://example.test/thumb/one.jpg');
check(inbox(1)['notifications'][0]['actor_avatar_url']==='https://example.test/two.jpg');
$pdo->exec("UPDATE trip_users SET avatar_path='updated.jpg' WHERE id=1");
check(inbox(2)['notifications'][0]['actor_avatar_url']==='https://example.test/updated.jpg');
$pdo->exec("UPDATE trip_users SET avatar_path=NULL WHERE id=1");
check(inbox(2)['notifications'][0]['actor_avatar_url']===null);
$types = ['trip_finished'=>'ended_by_user_id', 'trip_invitation'=>'invited_by_user_id',
    'member_ready_to_settle'=>'user_id', 'expense_added'=>'paid_by_user_id',
    'settlement_reminder'=>'reminded_by_user_id', 'payment_requested'=>'to_user_id',
    'payment_sent'=>'from_user_id', 'payment_confirmed'=>'to_user_id',
    'payment_request_declined'=>'from_user_id'];
foreach ($types as $type=>$key) {
    $items=notifications_with_actor_avatars($pdo, [['type'=>$type, 'payload'=>[$key=>2]]]);
    check($items[0]['actor_user_id']===2 && $items[0]['actor_avatar_url']==='https://example.test/two.jpg');
}
foreach ([['type'=>'trip_ready_to_settle', 'payload'=>['user_id'=>2]],
          ['type'=>'trip_finished', 'payload'=>null],
          ['type'=>'trip_finished', 'payload'=>['ended_by_user_id'=>999]],
          ['type'=>'trip_finished', 'payload'=>['ended_by_user_id'=>'invalid']]] as $item) {
    check(notifications_with_actor_avatars($pdo, [$item])[0]['actor_avatar_url']===null);
}
// A refusal blocks the same sender for 30 days; cancelling your own invite does not.
friend_link_record_resolution($pdo,3,2);
check(callAction('send_friend_invite_action',3,['user_id'=>2])[0]===200);
$refusedId=(int)$pdo->query('SELECT id FROM trip_friends WHERE user_a_id=2 AND user_b_id=3')->fetchColumn();
check(callAction('respond_friend_invite_action',2,['request_id'=>$refusedId,'accept'=>false])[0]===200);
$pushCount=count($pushes);
$again=callAction('send_friend_invite_action',3,['user_id'=>2]);
check($again[0]===409 && $again[1]['error']==='Invite already sent.' && count($pushes)===$pushCount);
$pdo->exec("UPDATE trip_friends SET responded_at='".gmdate('Y-m-d H:i:s', time()-31*86400)."' WHERE id=".$refusedId);
check(callAction('send_friend_invite_action',3,['user_id'=>2])[0]===200);
check(callAction('cancel_friend_invite_action',3,['request_id'=>$refusedId])[0]===200);
check(callAction('send_friend_invite_action',3,['user_id'=>2])[0]===200);
// Cancel and send again: the invite is stored each time, but one sender notifies one
// person at most three times a day. Sender 3 already notified user 2 three times above.
$pushCount=count($pushes);
check(callAction('cancel_friend_invite_action',3,['request_id'=>$refusedId])[0]===200);
$resent=callAction('send_friend_invite_action',3,['user_id'=>2]);
check($resent[0]===200 && $resent[1]['status']==='pending' && count($pushes)===$pushCount);
// An expired link no longer opens the path.
$pdo->exec("DELETE FROM trip_friend_link_resolutions");
$pdo->exec("INSERT INTO trip_friend_link_resolutions VALUES (2,1,'".gmdate('Y-m-d H:i:s', time()-7200)."')");
$pdo->exec("UPDATE trip_friends SET status='rejected', closed_by=1 WHERE user_a_id=1 AND user_b_id=2");
check(callAction('send_friend_invite_action',2,['user_id'=>1])[0]===404);
// Friend search only covers people you share a trip with: no global name,
// email or "newest users" listing (2026-11-19). New friends come by QR or link.
$searchIds = static fn(string $q): array => array_column(callAction('search_users_action',1,[],['q'=>$q])[1]['users'],'id');
check($searchIds('')===[]);
check($searchIds('Two')===[] && $searchIds('two.person@example.test')===[]);
$pdo->exec("INSERT INTO trip_trips (id,name) VALUES (7,'Shared')");
$pdo->exec('INSERT INTO trip_trip_members VALUES (7,1),(7,3)');
check($searchIds('')===[3]);
check($searchIds('Three')===[3]);
check($searchIds('Two')===[] && $searchIds('two.person@example.test')===[]);
// Sharing a trip opens the path without a link.
$pdo->exec("DELETE FROM trip_friend_link_resolutions");
check(callAction('send_friend_invite_action',1,['user_id'=>3])[0]===200);
echo json_encode(['assertions'=>$assertions]);
