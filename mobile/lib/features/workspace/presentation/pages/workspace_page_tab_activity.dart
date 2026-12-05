part of 'workspace_page.dart';

extension _WorkspacePageActivityTab on _WorkspacePageState {
  List<Widget> _buildActivitySlivers() {
    final events = _collapseReadyToggles(
      _activityEvents.where(_isVisibleTripActivityEvent),
    );
    final t = context.l10n;
    final shortNames = WorkspaceMemberShortNames([
      for (final user in _snapshot?.users ?? const <WorkspaceUser>[])
        (id: user.id, name: user.fullName),
      for (final event in events)
        (id: event.actorUserId, name: event.actorName),
    ]);
    return [
      if (_activityError != null)
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(liveRegion: true, child: Text(t.activityLoadFailed)),
                TextButton.icon(
                  onPressed: _isLoadingActivity
                      ? null
                      : () => _loadTripActivity(reset: _activityFailedReset),
                  icon: const Icon(Icons.refresh),
                  label: Text(t.retryAction),
                ),
              ],
            ),
          ),
        ),
      if (_isLoadingActivity && events.isEmpty)
        const SliverPadding(
          padding: EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: Column(
              children: [
                AppSkeletonBlock(height: 60),
                SizedBox(height: 16),
                AppSkeletonBlock(height: 60),
              ],
            ),
          ),
        )
      else if (events.isEmpty && _activityError == null && _activityLoaded)
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: Text(t.workspaceNoRecentActivityYet),
          ),
        )
      else
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              // Local days, so the heading matches the clock times below it.
              final day = _activityDay(event.createdAt);
              final previous = index == 0
                  ? null
                  : _activityDay(events[index - 1].createdAt);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (day.isNotEmpty && day != previous)
                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 4),
                      child: Semantics(
                        header: true,
                        child: Text(
                          _formatDisplayDate(context, day),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  _buildActivityEventCard(event, shortNames),
                ],
              );
            },
          ),
        ),
      if (_activityHasMore)
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: OutlinedButton.icon(
              onPressed: _isLoadingActivity
                  ? null
                  : () => _loadTripActivity(reset: false),
              icon: const Icon(Icons.expand_more),
              label: Text(
                _isLoadingActivity
                    ? t.workspaceLoadingMoreExpenses
                    : t.tripsLoadMore,
              ),
            ),
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
  }

  Widget _buildActivityEventCard(
    WorkspaceActivityEvent event,
    WorkspaceMemberShortNames shortNames,
  ) {
    final theme = Theme.of(context);
    final actor = event.actorName.trim().isEmpty
        ? context.l10n.activityMember
        : event.actorName.trim();
    final meta = _activityMeta(context, event);
    final note = _activityExpenseName(context, event);
    final open = _activityOpenAction(event);
    final row = Padding(
      key: ValueKey('activity-row-${event.id}'),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _largeMemberAvatar(
            id: event.actorUserId ?? event.id,
            name: actor,
            avatarUrl: event.actorAvatarThumbUrl ?? event.actorAvatarUrl,
            size: 36,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      if (!_activityTextNamesItsOwnSubject(event.eventType))
                        TextSpan(
                          text:
                              '${_activityActorName(event.actorUserId, actor, shortNames)} ',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      TextSpan(
                        text:
                            '${_activityActionText(context, event)}${note != null && note.isNotEmpty ? ' ' : ''}',
                      ),
                      if (note != null && note.isNotEmpty)
                        TextSpan(
                          text: '“$note”',
                          style: TextStyle(
                            decoration: _isDestructiveActivity(event.eventType)
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                    ],
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    ...meta,
                    _activityTime(context, event.createdAt),
                  ].join(' · '),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ExcludeSemantics(
            child: Icon(
              workspaceActivityIcon(event.eventType),
              size: 16,
              color: _isDestructiveActivity(event.eventType)
                  ? theme.colorScheme.error
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
    if (open == null) return row;
    return InkWell(
      key: ValueKey('activity-open-${event.id}'),
      onTap: open,
      borderRadius: BorderRadius.circular(8),
      child: row,
    );
  }

  /// The name quoted after the sentence. An expense saved, edited or deleted
  /// without a note is named by its category, as the expense list names it.
  String? _activityExpenseName(
    BuildContext context,
    WorkspaceActivityEvent event,
  ) {
    final note = _payloadString(event, 'note');
    if (note != null) return note;
    const named = {'expense.created', 'expense.updated', 'expense.deleted'};
    if (!named.contains(event.eventType.trim().toLowerCase())) return null;
    final category = _payloadString(event, 'category');
    if (category == null) return null;
    return ExpenseCategoryCatalog.labelFor(
      category,
      Localizations.localeOf(context),
    );
  }

  /// What tapping a row opens: the expense, or the transfer while it is still
  /// in the list. Deleted expenses and anything else open nothing.
  VoidCallback? _activityOpenAction(WorkspaceActivityEvent event) {
    final snapshot = _snapshot;
    if (snapshot == null) return null;
    final type = event.eventType.trim().toLowerCase();
    if (type == 'expense.created' ||
        type == 'expense.updated' ||
        type == 'expense.comment_added') {
      final id = event.entityId;
      final expense = snapshot.expenses.where((e) => e.id == id).firstOrNull;
      if (expense == null) return null;
      return () =>
          unawaited(_openExpenseDetails(snapshot: snapshot, expense: expense));
    }
    if (type.startsWith('settlement.')) {
      final from = _payloadInt(event, 'from_user_id');
      final to = _payloadInt(event, 'to_user_id');
      final settlement = snapshot.settlements
          .where((row) => row.fromUserId == from && row.toUserId == to)
          .firstOrNull;
      if (settlement == null) return null;
      return () => unawaited(
        _openSettlementFlowTimelineSheet(
          snapshot: snapshot,
          item: settlement,
          usersById: {for (final user in snapshot.users) user.id: user},
        ),
      );
    }
    return null;
  }

  /// Ready and not ready switched back and forth by one person in a row show
  /// only where they ended up (the newest; the list is newest first).
  List<WorkspaceActivityEvent> _collapseReadyToggles(
    Iterable<WorkspaceActivityEvent> events,
  ) {
    bool isToggle(WorkspaceActivityEvent e) => const {
      'trip.member_ready',
      'trip.member_not_ready',
    }.contains(e.eventType.trim().toLowerCase());
    final result = <WorkspaceActivityEvent>[];
    for (final event in events) {
      final last = result.lastOrNull;
      if (last != null &&
          isToggle(last) &&
          isToggle(event) &&
          last.actorUserId == event.actorUserId) {
        continue;
      }
      result.add(event);
    }
    return result;
  }

  /// These events read as complete sentences about the whole trip, so putting
  /// the actor's name in front of them would produce nonsense.
  bool _activityTextNamesItsOwnSubject(String eventType) => const {
    'trip.all_members_ready',
    'trip.settled',
  }.contains(eventType.trim().toLowerCase());

  bool _isVisibleTripActivityEvent(WorkspaceActivityEvent event) {
    switch (event.eventType.trim().toLowerCase()) {
      case 'settlement.reminder_sent':
        return false;
      default:
        return true;
    }
  }

  String _activityActionText(
    BuildContext context,
    WorkspaceActivityEvent event,
  ) {
    final t = context.l10n;
    switch (event.eventType.trim().toLowerCase()) {
      case 'expense.created':
        return t.activityEventExpenseCreated;
      case 'expense.updated':
        return t.activityEventExpenseUpdated;
      case 'expense.deleted':
        return t.activityEventExpenseDeleted;
      case 'expense.comment_added':
        return t.activityEventExpenseCommentAdded;
      case 'trip.created':
        return t.activityEventTripCreated;
      case 'trip.updated':
        return _tripUpdatedText(context, event);
      case 'trip.members_added':
        final count = _payloadInt(event, 'members_added_count');
        return count > 0
            ? '${t.activityEventTripMembersAdded}: $count'
            : t.activityEventTripMembersAdded;
      case 'trip.members_invited':
        return t.activityEventTripMembersInvited(
          _payloadInt(event, 'members_invited_count'),
        );
      case 'trip.member_joined':
        return t.activityEventTripMemberJoined;
      case 'trip.invitation_declined':
        return t.activityEventTripInvitationDeclined;
      case 'trip.invitation_revoked':
        return t.activityEventTripInvitationRevoked;
      case 'trip.guest_added':
        final name = _payloadString(event, 'guest_name');
        return name == null
            ? t.activityEventTripGuestAddedNoName
            : t.activityEventTripGuestAdded(name);
      case 'trip.guest_renamed':
        final name = _payloadString(event, 'guest_name');
        final previous = _payloadString(event, 'previous_name');
        return name == null || previous == null
            ? t.activityEventTripGuestRenamedNoName
            : t.activityEventTripGuestRenamed(previous, name);
      case 'trip.member_removed':
        return t.activityEventTripMemberRemoved(
          (_payloadString(event, 'removed_user_name') ?? '').isEmpty
              ? t.activityMember
              : _payloadString(event, 'removed_user_name')!,
        );
      case 'trip.member_left':
        return t.activityEventTripMemberLeft;
      case 'trip.member_role_updated':
        return t.activityEventTripMemberRoleUpdated(
          (_payloadString(event, 'target_user_name') ?? '').isEmpty
              ? t.activityMember
              : _payloadString(event, 'target_user_name')!,
          switch (_payloadString(event, 'role')) {
            'owner' => t.workspaceTripOwner,
            'admin' => t.activityRoleAdmin,
            _ => t.workspaceMember,
          },
        );
      case 'trip.member_ready':
        return t.activityEventTripMemberReady;
      case 'trip.member_not_ready':
        return t.activityEventTripMemberNotReady;
      case 'trip.all_members_ready':
        return t.activityEventTripAllMembersReady;
      case 'trip.finished':
        return t.activityEventTripFinished;
      case 'trip.settled':
        return t.activityEventTripSettled;
      case 'settlement.marked_sent':
        return t.activityEventSettlementMarkedSent;
      case 'settlement.confirmed':
        return t.activityEventSettlementConfirmed;
      case 'settlement.sent_cancelled':
        return t.activityEventSettlementSentCancelled;
      case 'settlement.not_received':
        return t.activityEventSettlementNotReceived;
      case 'settlement.reminder_sent':
        return t.activityEventSettlementReminderSent;
      case 'payment.marked_sent':
        return t.activityEventPaymentMarkedSent;
      case 'payment.requested':
        return t.activityEventPaymentRequested;
      case 'payment.request_marked_sent':
        return t.activityEventPaymentRequestMarkedSent;
      case 'payment.request_cancelled':
        return t.activityEventPaymentRequestCancelled;
      case 'payment.request_declined':
        return t.activityEventPaymentRequestDeclined;
      case 'payment.confirmed':
        return t.activityEventPaymentConfirmed;
      case 'payment.cancelled':
        return t.activityEventPaymentCancelled;
      case 'payment.not_received':
        return t.activityEventPaymentNotReceived;
      default:
        return t.activityEventUnknown;
    }
  }

  /// Names the change when exactly one trip detail changed.
  String _tripUpdatedText(BuildContext context, WorkspaceActivityEvent event) {
    final t = context.l10n;
    final specific = <String>[
      if (event.payload['name_changed'] == true) t.activityEventTripRenamed,
      if (event.payload['currency_changed'] == true)
        t.activityEventTripCurrencyChanged,
      if (event.payload['image_changed'] == true)
        t.activityEventTripPhotoChanged,
      if (event.payload['budget_changed'] == true)
        t.activityEventTripBudgetChanged,
      if (event.payload['destinations_changed'] == true)
        t.activityEventTripDestinationsChanged,
    ];
    return specific.length == 1 ? specific.single : t.activityEventTripUpdated;
  }

  List<String> _activityMeta(
    BuildContext context,
    WorkspaceActivityEvent event,
  ) {
    final t = context.l10n;
    final type = event.eventType.trim().toLowerCase();
    final items = <String>[];
    // Transfers and payments: who paid whom.
    if (type.startsWith('settlement.') || type.startsWith('payment.')) {
      final from = _payloadInt(event, 'from_user_id');
      final to = _payloadInt(event, 'to_user_id');
      if (from > 0 && to > 0) {
        items.add('${_activityUserName(from)} → ${_activityUserName(to)}');
      }
    }
    final amount = _activityAmount(context, event, 'amount_cents');
    final changed = event.payload['changed'];
    final changes = changed is List
        ? changed.whereType<String>().toList(growable: false)
        : const <String>[];
    final previous = _activityAmount(context, event, 'previous_amount_cents');
    if (changes.contains('amount') &&
        previous.isNotEmpty &&
        amount.isNotEmpty &&
        previous != amount) {
      items.add('$previous → $amount');
    } else if (amount.isNotEmpty) {
      items.add(amount);
    }
    final category = _payloadString(event, 'category');
    if (category != null && category.isNotEmpty) {
      final type = _payloadString(event, 'subcategory');
      final label = ExpenseCategoryCatalog.labelFor(
        category,
        Localizations.localeOf(context),
      );
      items.add(
        type == null ? label : '$label · ${expenseTypeLabel(context, type)}',
      );
    }
    // What an edit changed besides the amount, which is shown above.
    final others = [
      for (final change in changes)
        if (change != 'amount') _activityChangeLabel(context, change),
    ].whereType<String>().toList(growable: false);
    if (others.isNotEmpty) {
      items.add(t.activityChangedParts(others.join(', ')));
    } else if (event.payload['is_personal'] == true) {
      // Others get only the amount of a personal expense; it is named so.
      items.add(t.expenseSplitPersonal);
    } else {
      final splitMode = _payloadString(event, 'split_mode');
      if (splitMode != null && splitMode.isNotEmpty) {
        items.add(_splitModeShortLabel(context, splitMode));
      }
    }
    return items.take(3).toList(growable: false);
  }

  String? _activityChangeLabel(BuildContext context, String change) {
    final t = context.l10n;
    return switch (change) {
      'payer' => t.activityChangePayer,
      'category' => t.activityChangeCategory,
      'note' => t.activityChangeNote,
      'date' => t.activityChangeDate,
      'split' => t.activityChangeSplit,
      'receipt' => t.activityChangeReceipt,
      _ => null,
    };
  }

  String _activityUserName(int id) {
    final user = _snapshot?.users.where((u) => u.id == id).firstOrNull;
    final name = (user?.preferredName ?? '').trim();
    return name.isEmpty ? context.l10n.activityMember : name;
  }

  String _activityAmount(
    BuildContext context,
    WorkspaceActivityEvent event, [
    String key = 'amount_cents',
  ]) {
    final amountCents = _payloadInt(event, key);
    if (amountCents <= 0) {
      return '';
    }
    final currencyCode =
        _payloadString(event, 'trip_currency_code') ?? widget.trip.currencyCode;
    return AppFormatters.displayCurrencyFromCents(
      context,
      amountCents,
      currencyCode: currencyCode,
    );
  }

  int _payloadInt(WorkspaceActivityEvent event, String key) {
    final value = event.payload[key];
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value.trim()) ?? 0;
    }
    return 0;
  }

  String? _payloadString(WorkspaceActivityEvent event, String key) {
    final value = event.payload[key];
    if (value == null) {
      return null;
    }
    final result = value.toString().trim();
    return result.isEmpty ? null : result;
  }

  DateTime _activityDate(String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) {
      return DateTime.fromMillisecondsSinceEpoch(0);
    }

    final mysqlUtc = RegExp(
      r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$',
    ).hasMatch(value);
    if (mysqlUtc) {
      final parsedUtc = DateTime.tryParse('${value.replaceFirst(' ', 'T')}Z');
      if (parsedUtc != null) {
        return parsedUtc.toLocal();
      }
    }

    final parsed = DateTime.tryParse(value);
    if (parsed != null) {
      return parsed.toLocal();
    }
    return DateTime.fromMillisecondsSinceEpoch(0);
  }

  String _activityDay(String? raw) {
    final moment = _activityDate(raw);
    if (moment.millisecondsSinceEpoch == 0) return '';
    return '${moment.year.toString().padLeft(4, '0')}-'
        '${moment.month.toString().padLeft(2, '0')}-'
        '${moment.day.toString().padLeft(2, '0')}';
  }

  /// Under a day heading: "12 h ago" today, the clock time on older days,
  /// since the heading already says which day.
  String _activityTime(BuildContext context, String? raw) {
    final moment = _activityDate(raw);
    if (moment.millisecondsSinceEpoch == 0) {
      return context.l10n.workspaceUnknownTime;
    }
    final now = DateTime.now();
    if (moment.year == now.year &&
        moment.month == now.month &&
        moment.day == now.day) {
      return _activityRelativeTime(context, raw);
    }
    return MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(moment),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
  }

  String _activityRelativeTime(BuildContext context, String? raw) {
    final moment = _activityDate(raw);
    if (moment.millisecondsSinceEpoch == 0) {
      return context.l10n.workspaceUnknownTime;
    }
    final diff = DateTime.now().difference(moment);
    if (diff.inMinutes < 1) {
      return context.l10n.workspaceJustNow;
    }
    if (diff.inMinutes < 60) {
      return context.l10n.workspaceMinAgo(diff.inMinutes);
    }
    if (diff.inHours < 24) {
      return context.l10n.workspaceHAgo(diff.inHours);
    }
    if (diff.inDays < 7) {
      return context.l10n.workspaceDAgo(diff.inDays);
    }

    final day = moment.day.toString().padLeft(2, '0');
    final month = moment.month.toString().padLeft(2, '0');
    final hour = moment.hour.toString().padLeft(2, '0');
    final minute = moment.minute.toString().padLeft(2, '0');
    return '$day.$month $hour:$minute';
  }

  bool _isDestructiveActivity(String type) {
    final normalized = type.trim().toLowerCase();
    return normalized.contains('deleted');
  }
}

extension _WorkspaceActivityTripNames on _WorkspacePageState {
  /// The trip's short name while everyone sharing the first name is still a
  /// member. A former member with the same first name means the full name.
  String _activityActorName(
    int? userId,
    String actor,
    WorkspaceMemberShortNames shortNames,
  ) {
    final members = <int, WorkspaceUser>{
      for (final user in _snapshot?.users ?? const <WorkspaceUser>[])
        user.id: user,
    };
    final member = userId == null ? null : members[userId];
    if (member == null) return shortNames.labelFor(userId, actor);
    final owners = shortNames.ownersOf(actor);
    final onlyMembers = owners.every(
      (owner) => owner is int && members.containsKey(owner),
    );
    return onlyMembers ? member.preferredName : actor.trim();
  }
}
