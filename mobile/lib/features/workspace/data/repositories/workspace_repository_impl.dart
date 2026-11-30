import '../local/workspace_pending_snapshot.dart';
import '../../../../core/errors/api_exception.dart';
import '../../domain/entities/comment_mention_text.dart';
import '../../domain/entities/expense_comment.dart';
import '../../domain/entities/expense_comment_reaction.dart';
import '../../domain/entities/expense_reaction.dart';
import '../../domain/entities/expense_item.dart';
import '../../domain/entities/expense_split_value.dart';
import '../../domain/entities/mutation_result.dart';
import '../../domain/entities/queued_mutation.dart';
import '../../domain/entities/random_draw_result.dart';
import '../../domain/entities/receipt_scan.dart';
import '../../domain/entities/receipt_upload_payload.dart';
import '../../domain/entities/trip_expenses_page.dart';
import '../../domain/entities/uploaded_receipt.dart';
import '../../domain/entities/workspace_activity_event.dart';
import '../../domain/entities/workspace_notifications_inbox.dart';
import '../../domain/entities/workspace_shared_trip.dart';
import '../../domain/entities/workspace_snapshot.dart';
import '../../domain/repositories/workspace_repository.dart';
import '../datasources/workspace_remote_data_source.dart';
import '../local/workspace_local_store.dart';
import 'workspace_offline_queue.dart';

import '../../domain/entities/payment_details.dart';

class WorkspaceRepositoryImpl implements WorkspaceRepository {
  WorkspaceRepositoryImpl(this._remote, this._localStore)
    : _offlineQueue = WorkspaceOfflineQueue(
        remote: _remote,
        localStore: _localStore,
      );

  @override
  Future<PaymentDetails> loadMemberPaymentDetails({
    required int tripId,
    required int userId,
  }) => _localStore.storage.session.run(
    () => _remote.loadMemberPaymentDetails(tripId: tripId, userId: userId),
  );

  @override
  Future<PaymentDetails> loadPaymentRequestDetails({
    required int tripId,
    required int paymentId,
  }) => _localStore.storage.session.run(
    () =>
        _remote.loadPaymentRequestDetails(tripId: tripId, paymentId: paymentId),
  );

  final WorkspaceRemoteDataSource _remote;

  final WorkspaceLocalStore _localStore;
  final WorkspaceOfflineQueue _offlineQueue;
  final Map<String, String> _pendingPaymentMutationIds = <String, String>{};
  int _mutationSeed = 0;
  int? _paymentGeneration;
  int _notificationRevision = 0;

  @override
  Future<int> loadCurrentUserId() {
    return _remote.loadCurrentUserId();
  }

  @override
  Future<WorkspaceSnapshot?> readCachedSnapshot({required int tripId}) {
    return _localStore.storage.session.run(() async {
      final snapshot = await _localStore.readSnapshot(tripId: tripId);
      if (snapshot == null) return null;
      return _withPendingExpenses(snapshot, tripId);
    });
  }

  Future<WorkspaceSnapshot> _withPendingExpenses(
    WorkspaceSnapshot snapshot,
    int tripId,
  ) async {
    final lease = _localStore.storage.session.capture();
    final queue = await _localStore.readQueue();
    lease.check();
    return withPendingExpenses(
      snapshot,
      queue,
      tripId: tripId,
      currentUserId: lease.userId,
    );
  }

  @override
  Future<WorkspaceNotificationsInbox> loadGlobalNotifications({
    int limit = 80,
    String? cursor,
    int? offset,
  }) => _localStore.storage.session.run(() async {
    final revision = _notificationRevision;
    final isFirstPage =
        (cursor == null || cursor.trim().isEmpty) &&
        (offset == null || offset <= 0);
    try {
      final inbox = await _remote.loadGlobalNotifications(
        limit: limit,
        cursor: cursor,
        offset: offset,
      );
      if (isFirstPage && revision == _notificationRevision) {
        await _localStore.writeGlobalNotificationsInbox(inbox);
      }
      return inbox;
    } on ApiException catch (error) {
      if (!error.isNetworkError || !isFirstPage) {
        rethrow;
      }
      final cached = await _localStore.readGlobalNotificationsInbox();
      if (cached != null) {
        return WorkspaceNotificationsInbox(
          unreadCount: cached.unreadCount,
          notifications: cached.notifications,
          hasMore: cached.hasMore,
          nextCursor: cached.nextCursor,
          nextOffset: cached.nextOffset,
          isCached: true,
        );
      }
      rethrow;
    }
  });

  @override
  Future<WorkspaceActivityPage> loadTripActivity({
    required int tripId,
    int limit = 50,
    int? offset,
  }) {
    return _remote.loadTripActivity(
      tripId: tripId,
      limit: limit,
      offset: offset,
    );
  }

  @override
  Future<List<WorkspaceSharedTrip>> loadSharedTripsWithUser({
    required int userId,
    int limit = 20,
  }) {
    return _remote.loadSharedTripsWithUser(userId: userId, limit: limit);
  }

  @override
  Future<UploadedReceiptData> uploadReceipt({
    required ReceiptUploadPayload payload,
  }) {
    return _remote.uploadReceipt(payload: payload);
  }

  @override
  Future<ReceiptScan> scanReceipt({
    required String receiptPath,
    required String requestId,
    bool rescan = false,
  }) {
    return _remote.scanReceipt(
      receiptPath: receiptPath,
      requestId: requestId,
      rescan: rescan,
    );
  }

  @override
  Future<void> endTrip({required int tripId}) {
    return _remote.endTrip(tripId: tripId);
  }

  @override
  Future<void> setReadyToSettle({required int tripId, required bool isReady}) {
    return _remote.setReadyToSettle(tripId: tripId, isReady: isReady);
  }

  @override
  Future<void> markSettlementSent({
    required int tripId,
    required int settlementId,
  }) {
    return _remote.markSettlementSent(
      tripId: tripId,
      settlementId: settlementId,
    );
  }

  @override
  Future<void> cancelSettlementSent({
    required int tripId,
    required int settlementId,
  }) {
    return _remote.cancelSettlementSent(
      tripId: tripId,
      settlementId: settlementId,
    );
  }

  @override
  Future<void> reportSettlementNotReceived({
    required int tripId,
    required int settlementId,
  }) {
    return _remote.reportSettlementNotReceived(
      tripId: tripId,
      settlementId: settlementId,
    );
  }

  @override
  Future<void> confirmSettlementReceived({
    required int tripId,
    required int settlementId,
  }) {
    return _remote.confirmSettlementReceived(
      tripId: tripId,
      settlementId: settlementId,
    );
  }

  @override
  Future<void> remindSettlement({
    required int tripId,
    required int settlementId,
  }) {
    return _remote.remindSettlement(tripId: tripId, settlementId: settlementId);
  }

  @override
  Future<void> createTripPayment({
    required int tripId,
    required int toUserId,
    required double amount,
    String note = '',
  }) async {
    final key = _paymentMutationKey(
      type: 'create_trip_payment',
      tripId: tripId,
      counterpartyUserId: toUserId,
      amount: amount,
      note: note,
    );
    await _runIdempotentPaymentMutation(
      key: key,
      type: 'create_trip_payment',
      tripId: tripId,
      action: (mutationId) => _remote.createTripPayment(
        tripId: tripId,
        toUserId: toUserId,
        amount: amount,
        note: note,
        clientMutationId: mutationId,
      ),
    );
  }

  @override
  Future<void> createTripPaymentRequest({
    bool sharePaymentDetails = false,
    required int tripId,
    required int fromUserId,
    required double amount,
    String note = '',
  }) async {
    final baseKey = _paymentMutationKey(
      type: 'create_trip_payment_request',
      tripId: tripId,
      counterpartyUserId: fromUserId,
      amount: amount,
      note: note,
    );
    final key = '$baseKey:share=$sharePaymentDetails';
    await _runIdempotentPaymentMutation(
      key: key,
      type: 'create_trip_payment_request',
      tripId: tripId,
      action: (mutationId) => _remote.createTripPaymentRequest(
        sharePaymentDetails: sharePaymentDetails,
        tripId: tripId,
        fromUserId: fromUserId,
        amount: amount,
        note: note,
        clientMutationId: mutationId,
      ),
    );
  }

  @override
  Future<void> markTripPaymentRequestSent({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.markTripPaymentRequestSent(
      tripId: tripId,
      paymentId: paymentId,
    );
  }

  @override
  Future<void> cancelTripPaymentRequest({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.cancelTripPaymentRequest(
      tripId: tripId,
      paymentId: paymentId,
    );
  }

  @override
  Future<void> declineTripPaymentRequest({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.declineTripPaymentRequest(
      tripId: tripId,
      paymentId: paymentId,
    );
  }

  @override
  Future<void> confirmTripPaymentReceived({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.confirmTripPaymentReceived(
      tripId: tripId,
      paymentId: paymentId,
    );
  }

  @override
  Future<void> cancelTripPaymentSent({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.cancelTripPaymentSent(tripId: tripId, paymentId: paymentId);
  }

  @override
  Future<void> reportTripPaymentNotReceived({
    required int tripId,
    required int paymentId,
  }) {
    return _remote.reportTripPaymentNotReceived(
      tripId: tripId,
      paymentId: paymentId,
    );
  }

  @override
  Future<void> markNotificationsRead({
    required int tripId,
    List<int> notificationIds = const <int>[],
  }) {
    return _remote.markNotificationsRead(
      tripId: tripId,
      notificationIds: notificationIds,
    );
  }

  @override
  Future<int> markGlobalNotificationsRead({
    List<int> notificationIds = const <int>[],
  }) => _localStore.storage.session.run(() async {
    _notificationRevision++;
    final count = await _remote.markGlobalNotificationsRead(
      notificationIds: notificationIds,
    );
    _notificationRevision++;
    final cached = await _localStore.readGlobalNotificationsInbox();
    if (cached != null) {
      await _localStore.writeGlobalNotificationsInbox(
        WorkspaceNotificationsInbox(
          unreadCount: count,
          notifications: cached.notifications
              .map(
                (item) =>
                    notificationIds.isEmpty || notificationIds.contains(item.id)
                    ? item.copyWith(isRead: true)
                    : item,
              )
              .toList(),
          hasMore: cached.hasMore,
          nextCursor: cached.nextCursor,
          nextOffset: cached.nextOffset,
        ),
      );
    }
    return count;
  });

  @override
  Future<WorkspaceSnapshot> loadSnapshot({
    required int tripId,
    bool allowOfflineCache = true,
  }) => _localStore.storage.session.run(() async {
    await _offlineQueue.flushBestEffort();

    try {
      final snapshot = await _remote.loadSnapshot(tripId: tripId);
      await _localStore.writeSnapshot(tripId: tripId, snapshot: snapshot);
      return await _withPendingExpenses(snapshot, tripId);
    } on ApiException catch (error) {
      if (!error.isNetworkError || !allowOfflineCache) {
        rethrow;
      }

      final cached = await readCachedSnapshot(tripId: tripId);
      if (cached != null) {
        return cached;
      }
      rethrow;
    }
  });

  @override
  Future<TripExpensesPage> loadExpensesPage({
    required int tripId,
    int limit = 50,
    String? cursor,
    int? offset,
  }) {
    return _remote.loadExpensesPage(
      tripId: tripId,
      limit: limit,
      cursor: cursor,
      offset: offset,
    );
  }

  @override
  Future<int> pendingQueueCount({int? tripId}) {
    return _offlineQueue.pendingCount(tripId: tripId);
  }

  @override
  Future<List<QueuedMutation>> listQueuedMutations({int? tripId}) {
    return _offlineQueue.listQueuedMutations(tripId: tripId);
  }

  @override
  Future<MutationResult> addExpense({
    required int tripId,
    required double amount,
    required String currencyCode,
    required String category,
    required String note,
    required String date,
    required List<int> participants,
    required String splitMode,
    required List<ExpenseSplitValue> splitValues,
    List<ExpenseItem> items = const [],
    double extraAmount = 0,
    String? subcategory,
    int? paidBy,
    bool isPersonal = false,
    String? receiptPath,
  }) async {
    final mutationId = _newClientMutationId(
      type: 'add_expense',
      tripId: tripId,
    );
    int? expenseId;
    final result = await _runMutationOrQueue(
      remoteAction: () async {
        expenseId = await _remote.addExpense(
          tripId: tripId,
          amount: amount,
          currencyCode: currencyCode,
          category: category,
          note: note,
          date: date,
          participants: participants,
          splitMode: splitMode,
          splitValues: splitValues,
          items: items,
          extraAmount: extraAmount,
          subcategory: subcategory,
          paidBy: paidBy,
          isPersonal: isPersonal,
          receiptPath: receiptPath,
          clientMutationId: mutationId,
        );
      },
      enqueueOnNetworkError: () {
        return _offlineQueue.enqueueAddExpense(
          tripId: tripId,
          amount: amount,
          currencyCode: currencyCode,
          category: category,
          note: note,
          date: date,
          participants: participants,
          splitMode: splitMode,
          splitValues: splitValues,
          items: items,
          extraAmount: extraAmount,
          subcategory: subcategory,
          paidBy: paidBy,
          isPersonal: isPersonal,
          receiptPath: receiptPath,
          mutationId: mutationId,
        );
      },
    );
    return result.queued
        ? result
        : MutationResult(queued: false, expenseId: expenseId);
  }

  @override
  Future<MutationResult> updateExpense({
    required int tripId,
    required int expenseId,
    required double amount,
    required String currencyCode,
    required String category,
    required String note,
    required String date,
    required List<int> participants,
    required String splitMode,
    required List<ExpenseSplitValue> splitValues,
    List<ExpenseItem> items = const [],
    double extraAmount = 0,
    String? subcategory,
    int? paidBy,
    bool? isPersonal,
    String? receiptPath,
    bool removeReceipt = false,
  }) {
    final mutationId = _newClientMutationId(
      type: 'update_expense',
      tripId: tripId,
    );
    return _runMutationOrQueue(
      remoteAction: () {
        return _remote.updateExpense(
          tripId: tripId,
          expenseId: expenseId,
          amount: amount,
          currencyCode: currencyCode,
          category: category,
          note: note,
          date: date,
          participants: participants,
          splitMode: splitMode,
          splitValues: splitValues,
          items: items,
          extraAmount: extraAmount,
          subcategory: subcategory,
          paidBy: paidBy,
          isPersonal: isPersonal,
          receiptPath: receiptPath,
          removeReceipt: removeReceipt,
          clientMutationId: mutationId,
        );
      },
      enqueueOnNetworkError: () {
        return _offlineQueue.enqueueUpdateExpense(
          tripId: tripId,
          expenseId: expenseId,
          amount: amount,
          currencyCode: currencyCode,
          category: category,
          note: note,
          date: date,
          participants: participants,
          splitMode: splitMode,
          splitValues: splitValues,
          items: items,
          extraAmount: extraAmount,
          subcategory: subcategory,
          paidBy: paidBy,
          isPersonal: isPersonal,
          receiptPath: receiptPath,
          removeReceipt: removeReceipt,
          mutationId: mutationId,
        );
      },
    );
  }

  @override
  Future<void> addTripGuest({required int tripId, required String name}) {
    return _remote.addTripGuest(tripId: tripId, name: name);
  }

  @override
  Future<void> renameTripGuest({
    required int tripId,
    required int userId,
    required String name,
  }) {
    return _remote.renameTripGuest(tripId: tripId, userId: userId, name: name);
  }

  @override
  Future<MutationResult> deleteExpense({
    required int tripId,
    required int expenseId,
  }) {
    final mutationId = _newClientMutationId(
      type: 'delete_expense',
      tripId: tripId,
    );
    return _runMutationOrQueue(
      remoteAction: () {
        return _remote.deleteExpense(
          tripId: tripId,
          expenseId: expenseId,
          clientMutationId: mutationId,
        );
      },
      enqueueOnNetworkError: () {
        return _offlineQueue.enqueueDeleteExpense(
          tripId: tripId,
          expenseId: expenseId,
          mutationId: mutationId,
        );
      },
    );
  }

  @override
  Future<void> flushPendingMutations() {
    return _offlineQueue.flushBestEffort();
  }

  @override
  Future<RandomDrawResult> generateOrder({
    required int tripId,
    required List<int> members,
  }) {
    return _remote.generateOrder(tripId: tripId, members: members);
  }

  Future<MutationResult> _runMutationOrQueue({
    required Future<void> Function() remoteAction,
    required Future<void> Function() enqueueOnNetworkError,
  }) => _localStore.storage.session.run(() async {
    try {
      await remoteAction();
      return const MutationResult(queued: false);
    } on ApiException catch (error) {
      if (!error.isNetworkError) {
        rethrow;
      }

      await enqueueOnNetworkError();
      return const MutationResult(queued: true);
    }
  });

  String _newClientMutationId({required String type, required int tripId}) {
    _mutationSeed += 1;
    final now = DateTime.now().microsecondsSinceEpoch;
    final seed = _mutationSeed.toString().padLeft(4, '0');
    return 'm_${type}_${tripId}_${now}_$seed';
  }

  String _paymentMutationKey({
    required String type,
    required int tripId,
    required int counterpartyUserId,
    required double amount,
    required String note,
  }) {
    final amountCents = (amount * 100).round();
    final lease = _localStore.storage.session.capture();
    if (_paymentGeneration != lease.generation) {
      _pendingPaymentMutationIds.clear();
      _paymentGeneration = lease.generation;
    }
    return '${lease.userId}:${lease.generation}:$type:$tripId:$counterpartyUserId:$amountCents:${note.trim()}';
  }

  Future<void> _runIdempotentPaymentMutation({
    required String key,
    required String type,
    required int tripId,
    required Future<void> Function(String mutationId) action,
  }) => _localStore.storage.session.run(() async {
    final mutationId = _pendingPaymentMutationIds.putIfAbsent(
      key,
      () => _newClientMutationId(type: type, tripId: tripId),
    );
    try {
      await action(mutationId);
      _pendingPaymentMutationIds.remove(key);
    } on ApiException catch (error) {
      if (!error.isNetworkError) {
        _pendingPaymentMutationIds.remove(key);
      }
      rethrow;
    } catch (_) {
      _pendingPaymentMutationIds.remove(key);
      rethrow;
    }
  });

  @override
  Future<List<ExpenseReaction>> listExpenseReactions({
    required int expenseId,
    required int tripId,
  }) {
    return _remote.listExpenseReactions(expenseId: expenseId, tripId: tripId);
  }

  @override
  Future<void> toggleExpenseReaction({
    required int expenseId,
    required int tripId,
    required String emoji,
  }) {
    return _remote.toggleExpenseReaction(
      expenseId: expenseId,
      tripId: tripId,
      emoji: emoji,
    );
  }

  @override
  Future<List<ExpenseCommentReaction>> listExpenseCommentReactions({
    required int expenseId,
    required int tripId,
  }) {
    return _remote.listExpenseCommentReactions(
      expenseId: expenseId,
      tripId: tripId,
    );
  }

  @override
  Future<void> toggleExpenseCommentReaction({
    required int commentId,
    required int expenseId,
    required int tripId,
    required String emoji,
  }) {
    return _remote.toggleExpenseCommentReaction(
      commentId: commentId,
      expenseId: expenseId,
      tripId: tripId,
      emoji: emoji,
    );
  }

  @override
  Future<List<ExpenseComment>> listExpenseComments({
    required int expenseId,
    required int tripId,
  }) {
    return _remote.listExpenseComments(expenseId: expenseId, tripId: tripId);
  }

  @override
  Future<ExpenseComment> addExpenseComment({
    required int expenseId,
    required int tripId,
    required String body,
    int? parentCommentId,
    List<int> mentionedUserIds = const <int>[],
    List<CommentMentionSpan> mentionSpans = const <CommentMentionSpan>[],
  }) {
    return _remote.addExpenseComment(
      expenseId: expenseId,
      tripId: tripId,
      body: body,
      parentCommentId: parentCommentId,
      mentionedUserIds: mentionedUserIds,
      mentionSpans: mentionSpans,
    );
  }

  @override
  Future<ExpenseComment> updateExpenseComment({
    required int commentId,
    required int expenseId,
    required int tripId,
    required String body,
    List<int> mentionedUserIds = const <int>[],
    List<CommentMentionSpan> mentionSpans = const <CommentMentionSpan>[],
  }) {
    return _remote.updateExpenseComment(
      commentId: commentId,
      expenseId: expenseId,
      tripId: tripId,
      body: body,
      mentionedUserIds: mentionedUserIds,
      mentionSpans: mentionSpans,
    );
  }

  @override
  Future<void> deleteExpenseComment({
    required int commentId,
    required int expenseId,
    required int tripId,
  }) {
    return _remote.deleteExpenseComment(
      commentId: commentId,
      expenseId: expenseId,
      tripId: tripId,
    );
  }
}
