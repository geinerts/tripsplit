import '../../../live_location/presentation/live_location_controller.dart';
import '../../../travel_map/data/travel_places_repository.dart';
import '../../../analytics/data/analytics_repository.dart';
import '../../../trip_reports/data/trip_reports_repository.dart';
import '../../../trip_reports/presentation/trip_export_flow.dart';
import '../../../trip_reports/presentation/year_summary_home_banner.dart';
import '../../../trip_reports/presentation/year_summary_page.dart';
import '../../../travel_map/presentation/travel_map_page.dart';

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../../../../app/theme/app_design.dart';
import '../../../../core/deeplink/invite_deep_link_controller.dart';
import '../../../../core/errors/api_exception.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/l10n/notification_localizer.dart';
import '../../../../core/monitoring/app_monitoring.dart';
import '../../../../core/ui/app_bottom_nav_bar.dart';
import '../../../../core/ui/app_components.dart';
import '../../../../core/ui/app_scaffold.dart';
import '../../../../core/ui/app_formatters.dart';
import '../../../../core/ui/app_sheet.dart';
import '../../../../core/ui/test_keys.dart';
import '../../../quick_start/data/quick_start_service.dart';
import '../../../quick_start/presentation/quick_start_sheet.dart';
import '../../../analytics/presentation/pages/analytics_page.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/pages/profile_page.dart';
import '../../../friends/domain/entities/friend_request.dart';
import '../../../friends/domain/entities/friends_snapshot.dart';
import '../../../friends/presentation/controllers/friends_controller.dart';
import '../../../friends/presentation/pages/friends_page.dart';
import '../../../trips/domain/entities/trip.dart';
import '../../../trips/domain/entities/trip_invite_preview.dart';
import '../../../trips/presentation/controllers/trips_controller.dart';
import '../../../trips/presentation/pages/trips_page.dart';
import '../../../trips/presentation/widgets/trip_invitation_dialog.dart';
import '../../../workspace/presentation/controllers/workspace_controller.dart';
import '../../../workspace/domain/entities/workspace_notification.dart';
import '../../../workspace/domain/entities/workspace_notifications_inbox.dart';
import '../../../workspace/presentation/pages/workspace_page.dart';
import '../../../workspace/domain/entities/expense_draft.dart';
import '../../../workspace/domain/entities/workspace_focus.dart';
import '../../../../core/push/push_tap.dart';
import '../push_tap_destination.dart';
import '../../../workspace/domain/entities/expense_item.dart';
import '../../../workspace/domain/entities/uploaded_receipt.dart';
import '../../../workspace/presentation/widgets/receipt_open_action.dart';
import '../../../workspace/presentation/widgets/receipt_viewer_page.dart';
import '../../../quick_splits/domain/quick_split.dart';
import '../../../quick_splits/presentation/quick_splits_controller.dart';
import '../../../quick_splits/presentation/quick_splits_views.dart';
import '../../../../core/currency/app_currency.dart';
import '../widgets/notifications_sheet.dart';

part 'main_shell_page_quick_start.dart';
part 'main_shell_page_navigation.dart';
part 'main_shell_page_notifications.dart';
part 'main_shell_page_widgets.dart';
part 'main_shell_page_quick_splits.dart';

class MainShellPage extends StatefulWidget {
  const MainShellPage({
    super.key,
    required this.authController,
    required this.tripsController,
    required this.friendsController,
    required this.workspaceController,
    required this.inviteDeepLinkController,
    required this.analyticsRepository,
    this.quickStartService,
    this.travelPlacesRepository,
    this.tripReportsRepository,
    this.liveLocationController,
    this.offlineStatus,
    this.initialTabIndex = 0,
    this.openCreateTripOnStart = false,
    this.openAddExpenseOnStart = false,
    this.quickSplitsController,
  });

  final QuickStartService? quickStartService;
  final TravelPlacesRepository? travelPlacesRepository;
  final TripReportsRepository? tripReportsRepository;
  final AnalyticsRepository analyticsRepository;
  final LiveLocationController? liveLocationController;

  /// When true, the app bar shows Offline and a retry button next to the bell.
  final ValueListenable<bool>? offlineStatus;
  final AuthController authController;
  final TripsController tripsController;
  final FriendsController friendsController;
  final WorkspaceController workspaceController;
  final InviteDeepLinkController inviteDeepLinkController;
  final int initialTabIndex;
  final bool openCreateTripOnStart;
  final bool openAddExpenseOnStart;

  /// Quick splits; null hides the home tab and keeps Expenses trip-only.
  final QuickSplitsController? quickSplitsController;

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage>
    with WidgetsBindingObserver {
  static const int _tabHome = 0;
  static const int _tabActivities = 1;
  static const int _tabAddExpense = 2;
  static const int _tabFriends = 3;
  static const int _tabProfile = 4;

  late final TripsPageCommandController _tripsCommandController;
  AnalyticsPageCommandController? _analyticsCommandController;
  late final FriendsPageCommandController _friendsCommandController;
  late final ProfilePageCommandController _profileCommandController;
  late final WorkspacePageCommandController _workspaceCommandController;
  late int _selectedTabIndex;
  Trip? _openedTrip;
  final _quickStartPresenter = QuickStartPresenter();
  Timer? _quickStartTimer;
  bool _homeConfirmedEmpty = false;
  bool _homeInteractionBusy = false;
  bool _quickStartChecking = false;
  bool _quickStartClaimed = false;
  bool _quickStartFinished = false;
  bool _quickStartOpen = false;
  bool _isOpeningExpense = false;
  int? _quickStartGeneration;
  bool _openAddExpenseOnWorkspaceStart = false;
  ExpenseDraft? _workspaceExpenseDraft;
  WorkspaceFocus? _workspaceFocus;

  /// Bumped to start the trip page again, e.g. to open a filled form.
  int _workspaceSession = 0;
  bool _quickSplitsShown = false;

  /// Null until read, so a card closed earlier never flashes on start.
  bool? _yearSummaryBannerClosed;
  bool _isProfileInEditMode = false;
  final bool _isLoggingOut = false;
  bool _isNotificationsLoading = false;
  bool _notificationsSheetOpen = false;
  bool _isMarkingNotifications = false;
  int _notificationsGeneration = 0;
  int _unreadNotificationsCount = 0;
  bool _notificationsPrimed = false;
  DateTime? _lastUnreadNotificationHintAt;
  Timer? _notificationsPollTimer;
  Duration? _activeNotificationsPollInterval;
  bool _isAppInForeground = true;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  StreamSubscription<String>? _inviteCodeSubscription;
  StreamSubscription<FriendDeepLinkTarget>? _friendTargetSubscription;
  StreamSubscription<String>? _friendLinkTokenSubscription;
  bool _isFlushingWorkspaceQueue = false;
  bool _isProcessingInviteDeepLink = false;
  String? _queuedInviteDeepLinkCode;
  String? _lastProcessedInviteDeepLinkCode;
  DateTime? _lastProcessedInviteDeepLinkAt;
  bool _isProcessingFriendDeepLink = false;
  int _friendLinkResolutions = 0;
  FriendDeepLinkTarget? _queuedFriendDeepLinkTarget;
  String? _queuedFriendDeepLinkToken;
  int? _lastProcessedFriendDeepLinkUserId;
  String? _lastProcessedFriendDeepLinkToken;
  DateTime? _lastProcessedFriendDeepLinkAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _selectedTabIndex = _normalizeInitialTabIndex(widget.initialTabIndex);
    _tripsCommandController = TripsPageCommandController();
    _analyticsCommandController = AnalyticsPageCommandController();
    _friendsCommandController = FriendsPageCommandController();
    _profileCommandController = ProfilePageCommandController();
    _workspaceCommandController = WorkspacePageCommandController();
    unawaited(
      AppMonitoring.updateRuntimeContext(
        userId: widget.authController.currentUser?.id,
        tripId: _openedTrip?.id,
      ),
    );
    _syncNotificationsPollingSchedule();
    unawaited(() async {
      try {
        await widget.authController.loadNotificationPreferences();
      } catch (_) {
        // Keep default preferences when endpoint/migration is not yet available.
      }
    }());
    unawaited(_refreshGlobalNotifications());
    _startConnectivityQueueSync();
    _wasOffline = widget.offlineStatus?.value ?? false;
    widget.offlineStatus?.addListener(_onOfflineStatusChanged);
    _bindInviteDeepLinkHandling();
    _bindPushTaps();
    unawaited(_loadYearSummaryBannerClosed());
    unawaited(_flushWorkspaceQueueBestEffort());
    if (widget.openCreateTripOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _requestCreateTrip();
      });
    }
    if (widget.openAddExpenseOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        unawaited(_requestAddExpenseFromNav());
      });
    }
  }

  Future<void> _loadYearSummaryBannerClosed() async {
    final repository = widget.tripReportsRepository;
    if (repository == null) return;
    var closed = false;
    try {
      closed = await repository.isYearSummaryBannerClosed(_yearSummaryYear);
    } catch (_) {
      // Unreadable storage shows the card, which can be closed again.
    }
    if (mounted) setState(() => _yearSummaryBannerClosed = closed);
  }

  void _hideYearSummaryBanner() {
    final repository = widget.tripReportsRepository;
    if (repository == null) return;
    setState(() => _yearSummaryBannerClosed = true);
    unawaited(
      repository
          .closeYearSummaryBanner(_yearSummaryYear)
          .catchError((Object _) {}),
    );
    _showSnack(context.l10n.yearSummaryBannerHidden, isError: false);
  }

  @override
  void dispose() {
    _quickStartTimer?.cancel();
    _notificationsPollTimer?.cancel();
    _connectivitySubscription?.cancel();
    widget.offlineStatus?.removeListener(_onOfflineStatusChanged);
    _inviteCodeSubscription?.cancel();
    _friendTargetSubscription?.cancel();
    _friendLinkTokenSubscription?.cancel();
    PushTapChannel.stop(this);
    unawaited(
      AppMonitoring.updateRuntimeContext(
        userId: widget.authController.currentUser?.id,
        tripId: null,
      ),
    );
    WidgetsBinding.instance.removeObserver(this);
    _tripsCommandController.dispose();
    _analyticsCommandController?.dispose();
    _friendsCommandController.dispose();
    _profileCommandController.dispose();
    _workspaceCommandController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final nextIsForeground = state == AppLifecycleState.resumed;
    if (_isAppInForeground == nextIsForeground) {
      return;
    }
    _isAppInForeground = nextIsForeground;
    _scheduleQuickStart();
    if (_isAppInForeground) {
      unawaited(widget.authController.syncPushRegistration());
      unawaited(_flushWorkspaceQueueBestEffort());
    }
    _syncNotificationsPollingSchedule();
  }

  void _startConnectivityQueueSync() {
    final connectivity = Connectivity();
    _connectivitySubscription = connectivity.onConnectivityChanged.listen((
      results,
    ) {
      if (!_hasOnlineConnectivity(results)) {
        return;
      }
      unawaited(_flushWorkspaceQueueBestEffort());
    });

    unawaited(() async {
      final current = await connectivity.checkConnectivity();
      if (_hasOnlineConnectivity(current)) {
        await _flushWorkspaceQueueBestEffort();
      }
    }());
  }

  void _bindInviteDeepLinkHandling() {
    final pending = widget.inviteDeepLinkController.consumePendingInviteCode();
    if (pending != null && pending.trim().isNotEmpty) {
      unawaited(_handleInviteDeepLinkCode(pending));
    }
    final pendingFriendTarget = widget.inviteDeepLinkController
        .consumePendingFriendTarget();
    if (pendingFriendTarget != null && pendingFriendTarget.userId > 0) {
      unawaited(_handleFriendDeepLinkTarget(pendingFriendTarget));
    }
    final pendingFriendToken = widget.inviteDeepLinkController
        .consumePendingFriendLinkToken();
    if (pendingFriendToken != null && pendingFriendToken.trim().isNotEmpty) {
      unawaited(_handleFriendDeepLinkToken(pendingFriendToken));
    }
    _inviteCodeSubscription = widget.inviteDeepLinkController.inviteCodeStream
        .listen((inviteCode) {
          // Handled here, so it must not wait for the next sign-in too.
          widget.inviteDeepLinkController.consumePendingInviteCode();
          unawaited(_handleInviteDeepLinkCode(inviteCode));
        });
    _friendTargetSubscription = widget
        .inviteDeepLinkController
        .friendTargetStream
        .listen((target) {
          widget.inviteDeepLinkController.consumePendingFriendTarget();
          unawaited(_handleFriendDeepLinkTarget(target));
        });
    _friendLinkTokenSubscription = widget
        .inviteDeepLinkController
        .friendLinkTokenStream
        .listen((token) {
          widget.inviteDeepLinkController.consumePendingFriendLinkToken();
          unawaited(_handleFriendDeepLinkToken(token));
        });
  }

  Future<void> _handleFriendDeepLinkToken(String rawToken) async {
    final token = rawToken.trim().toUpperCase();
    if (token.isEmpty || _isLoggingOut) {
      return;
    }

    if (_isProcessingFriendDeepLink) {
      _queuedFriendDeepLinkToken = token;
      return;
    }

    final now = DateTime.now();
    final lastToken = _lastProcessedFriendDeepLinkToken;
    final lastAt = _lastProcessedFriendDeepLinkAt;
    if (lastToken == token &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }
    _lastProcessedFriendDeepLinkToken = token;

    _friendLinkResolutions++;
    _quickStartPresenter.dismiss();

    try {
      final resolved = await widget.friendsController.resolveFriendLink(
        token: token,
      );
      final user = resolved.user;
      if (user.id <= 0 || !mounted) {
        return;
      }
      await _handleFriendDeepLinkTarget(
        FriendDeepLinkTarget(userId: user.id, displayName: user.preferredName),
      );
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      final message = error.message.trim();
      _showSnack(
        message.isNotEmpty ? message : context.l10n.shellFailedToOpenFriendLink,
        isError: true,
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.shellFailedToOpenFriendLink, isError: true);
    } finally {
      _friendLinkResolutions--;
    }
  }

  Future<void> _handleInviteDeepLinkCode(String rawInviteCode) async {
    final inviteCode = rawInviteCode.trim().toLowerCase();
    if (inviteCode.isEmpty || _isLoggingOut) {
      return;
    }

    if (_isProcessingInviteDeepLink) {
      _queuedInviteDeepLinkCode = inviteCode;
      return;
    }

    final now = DateTime.now();
    final lastCode = _lastProcessedInviteDeepLinkCode;
    final lastAt = _lastProcessedInviteDeepLinkAt;
    if (lastCode == inviteCode &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }
    _lastProcessedInviteDeepLinkCode = inviteCode;
    _lastProcessedInviteDeepLinkAt = now;
    _isProcessingInviteDeepLink = true;
    _quickStartPresenter.dismiss();

    try {
      final lease = widget.tripsController.accountSession.capture();
      final preview = await widget.tripsController.previewTripInvite(
        inviteToken: inviteCode,
      );
      lease.check();
      if (!mounted) {
        return;
      }

      final confirmed = await _showInviteJoinConfirmDialog(preview);
      lease.check();
      if (!mounted || confirmed == null) {
        return;
      }
      if (!confirmed) {
        if (preview.isDirected && !preview.alreadyMember) {
          await widget.tripsController.declineTripInvite(
            inviteToken: inviteCode,
          );
          lease.check();
          if (mounted) {
            _showSnack(context.l10n.tripInvitationDeclined, isError: false);
          }
        }
        return;
      }

      final joined = await widget.tripsController.joinTripInvite(
        inviteToken: inviteCode,
        previewNonce: preview.previewNonce,
      );
      lease.check();
      if (!mounted) {
        return;
      }

      Trip resolvedTrip = joined.trip;
      try {
        final refreshedTrips = await widget.tripsController.loadTrips(
          forceRefresh: true,
        );
        if (!mounted) {
          return;
        }
        for (final trip in refreshedTrips) {
          if (trip.id == joined.trip.id) {
            resolvedTrip = trip;
            break;
          }
        }
      } catch (_) {
        // Keep fallback trip from join payload when reload fails.
      }

      lease.check();
      if (!mounted) {
        return;
      }
      _showSnack(
        joined.alreadyMember
            ? context.l10n.shellTripAlreadyInListOpened
            : context.l10n.shellJoinedTripFromInviteLink,
        isError: false,
      );
      _openWorkspaceInShell(resolvedTrip);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      final message = error.message.trim();
      _showSnack(
        message.isNotEmpty ? message : context.l10n.shellFailedToOpenInviteLink,
        isError: true,
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.shellFailedToOpenInviteLink, isError: true);
    } finally {
      _isProcessingInviteDeepLink = false;
      final queued = _queuedInviteDeepLinkCode;
      _queuedInviteDeepLinkCode = null;
      if (queued != null &&
          queued.isNotEmpty &&
          queued != inviteCode &&
          mounted) {
        unawaited(_handleInviteDeepLinkCode(queued));
      }
    }
  }

  Future<void> _handleFriendDeepLinkTarget(FriendDeepLinkTarget target) async {
    final userId = target.userId;
    if (userId <= 0 || _isLoggingOut) {
      return;
    }

    if (_isProcessingFriendDeepLink) {
      _queuedFriendDeepLinkTarget = target;
      return;
    }

    final now = DateTime.now();
    final lastUserId = _lastProcessedFriendDeepLinkUserId;
    final lastAt = _lastProcessedFriendDeepLinkAt;
    if (lastUserId == userId &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }
    _lastProcessedFriendDeepLinkUserId = userId;
    _lastProcessedFriendDeepLinkAt = now;
    _isProcessingFriendDeepLink = true;
    _quickStartPresenter.dismiss();

    try {
      final currentUser =
          widget.authController.currentUser ??
          await widget.authController.readCachedCurrentUser();
      if (!mounted) {
        return;
      }
      if (currentUser != null && currentUser.id == userId) {
        _showSnack(context.l10n.friendsYouCannotAddYourself, isError: true);
        return;
      }

      final snapshot = await widget.friendsController.loadSnapshot(
        forceRefresh: true,
      );
      if (!mounted) {
        return;
      }

      if (snapshot.friends.any((friend) => friend.id == userId)) {
        _showSnack(
          context.l10n.friendsThisUserIsAlreadyInYourFriendsList,
          isError: false,
        );
        _openFriendsTabAfterFriendLink();
        return;
      }

      for (final request in snapshot.pendingReceived) {
        if (request.user.id != userId) {
          continue;
        }
        final confirmed = await _showFriendLinkConfirmDialog(
          displayName: request.user.preferredName,
          isAcceptingIncomingRequest: true,
        );
        if (!mounted || !confirmed) {
          return;
        }
        await widget.friendsController.respondInvite(
          requestId: request.requestId,
          accept: true,
        );
        if (!mounted) {
          return;
        }
        _showSnack(context.l10n.friendsFriendAdded, isError: false);
        widget.friendsController.clearSnapshotCache();
        _openFriendsTabAfterFriendLink();
        return;
      }

      if (snapshot.pendingSent.any((request) => request.user.id == userId)) {
        _showSnack(
          context.l10n.friendsInviteToThisUserIsAlreadySent,
          isError: false,
        );
        _openFriendsTabAfterFriendLink();
        return;
      }

      final confirmed = await _showFriendLinkConfirmDialog(
        displayName:
            _knownFriendLinkDisplayName(snapshot, userId) ?? target.displayName,
        isAcceptingIncomingRequest: false,
      );
      if (!mounted || !confirmed) {
        return;
      }

      await widget.friendsController.sendInvite(userId: userId);
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.friendsFriendRequestProcessed, isError: false);
      widget.friendsController.clearSnapshotCache();
      _openFriendsTabAfterFriendLink();
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      final message = error.message.trim();
      _showSnack(
        message.isNotEmpty ? message : context.l10n.shellFailedToOpenFriendLink,
        isError: true,
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      _showSnack(context.l10n.shellFailedToOpenFriendLink, isError: true);
    } finally {
      _isProcessingFriendDeepLink = false;
      final queued = _queuedFriendDeepLinkTarget;
      _queuedFriendDeepLinkTarget = null;
      final queuedToken = _queuedFriendDeepLinkToken;
      _queuedFriendDeepLinkToken = null;
      if (queued != null &&
          queued.userId > 0 &&
          queued.userId != userId &&
          mounted) {
        unawaited(_handleFriendDeepLinkTarget(queued));
      } else if (queuedToken != null &&
          queuedToken.isNotEmpty &&
          queuedToken != _lastProcessedFriendDeepLinkToken &&
          mounted) {
        unawaited(_handleFriendDeepLinkToken(queuedToken));
      }
    }
  }

  void _openFriendsTabAfterFriendLink() {
    if (!mounted) {
      return;
    }
    _friendsCommandController.requestRefresh();
    if (_selectedTabIndex == _tabFriends && !_isWorkspaceOpen) {
      return;
    }
    _updateState(() {
      _selectedTabIndex = _tabFriends;
      _openedTrip = null;
      _openAddExpenseOnWorkspaceStart = false;
      _workspaceExpenseDraft = null;
      _workspaceFocus = null;
    });
  }

  String? _knownFriendLinkDisplayName(FriendsSnapshot snapshot, int userId) {
    for (final friend in snapshot.friends) {
      if (friend.id == userId) {
        final name = friend.preferredName.trim();
        return name.isEmpty ? null : name;
      }
    }
    for (final request in <FriendRequest>[
      ...snapshot.pendingReceived,
      ...snapshot.pendingSent,
    ]) {
      if (request.user.id == userId) {
        final name = request.user.preferredName.trim();
        return name.isEmpty ? null : name;
      }
    }
    return null;
  }

  Future<bool> _showFriendLinkConfirmDialog({
    required String? displayName,
    required bool isAcceptingIncomingRequest,
  }) {
    final name = (displayName ?? '').trim().isEmpty
        ? context.l10n.friendsUser
        : displayName!.trim();
    return showAppConfirmationDialog(
      context: context,
      title: context.l10n.friendsConfirmAddFriendTitle(name),
      message: isAcceptingIncomingRequest
          ? context.l10n.friendsConfirmAcceptFriendRequestText(name)
          : context.l10n.friendsConfirmSendFriendInviteText(name),
      confirmLabel: isAcceptingIncomingRequest
          ? context.l10n.friendsAccept
          : context.l10n.friendsInviteAction,
      cancelLabel: context.l10n.cancelAction,
      icon: Icons.person_add_alt_1_rounded,
      overlaySafe: true,
    );
  }

  Future<bool?> _showInviteJoinConfirmDialog(TripInvitePreview preview) async {
    final inviterName = preview.inviterName.trim();
    final tripName = preview.tripName.trim().isNotEmpty
        ? preview.tripName.trim()
        : context.l10n.tripTitleShort;
    final inviterLabel = inviterName.isNotEmpty
        ? inviterName
        : context.l10n.unknownLabel;

    final message = preview.alreadyMember
        ? context.l10n.shellInviteAlreadyMemberOpenTripNow(
            tripName,
            inviterLabel,
          )
        : context.l10n.shellInviteJoinTripQuestion(tripName, inviterLabel);

    final directed = preview.isDirected && !preview.alreadyMember;
    return showDialog<bool>(
      context: context,
      builder: (_) => TripInvitationDialog(
        message: message,
        acceptLabel: directed ? null : context.l10n.shellYesAction,
        declineLabel: directed ? null : context.l10n.shellNoAction,
      ),
    );
  }

  bool _wasOffline = false;

  /// Back online: reload what is on screen so cached data is replaced.
  void _onOfflineStatusChanged() {
    final offline = widget.offlineStatus?.value ?? false;
    final recovered = _wasOffline && !offline;
    _wasOffline = offline;
    if (recovered && mounted && !_isLoggingOut) _refreshVisiblePage();
  }

  /// Reloads the visible tab (or the open trip) and sends queued changes.
  void _refreshVisiblePage() {
    if (_isWorkspaceOpen) {
      _workspaceCommandController.requestRefresh();
    } else if (_selectedTabIndex == _tabActivities) {
      _analyticsCommandController?.requestRefresh();
    } else if (_selectedTabIndex == _tabFriends) {
      _friendsCommandController.requestRefresh();
    } else if (_selectedTabIndex == _tabProfile) {
      _profileCommandController.requestRefresh();
    } else {
      _tripsCommandController.requestRefresh();
    }
    unawaited(_flushWorkspaceQueueBestEffort());
  }

  bool _hasOnlineConnectivity(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }

  Future<void> _flushWorkspaceQueueBestEffort() async {
    if (_isFlushingWorkspaceQueue || _isLoggingOut) {
      return;
    }
    _isFlushingWorkspaceQueue = true;
    try {
      await widget.workspaceController.flushPendingMutations();
    } catch (_) {
      // Queue flush is best-effort and must never block UI flow.
    } finally {
      _isFlushingWorkspaceQueue = false;
    }
  }

  void _syncNotificationsPollingSchedule() {
    final nextInterval = _resolveNotificationsPollInterval();
    if (_activeNotificationsPollInterval == nextInterval &&
        _notificationsPollTimer?.isActive == true) {
      return;
    }

    _notificationsPollTimer?.cancel();
    _activeNotificationsPollInterval = nextInterval;
    _notificationsPollTimer = Timer.periodic(nextInterval, (_) {
      if (_isLoggingOut || !_isAppInForeground) {
        return;
      }
      unawaited(_refreshGlobalNotifications());
    });
  }

  Duration _resolveNotificationsPollInterval() {
    if (!_isAppInForeground) {
      return const Duration(seconds: 120);
    }
    if (_isWorkspaceOpen ||
        _selectedTabIndex == _tabHome ||
        _selectedTabIndex == _tabFriends) {
      return const Duration(seconds: 20);
    }
    if (_selectedTabIndex == _tabActivities) {
      return const Duration(seconds: 35);
    }
    return const Duration(seconds: 45);
  }

  int _normalizeInitialTabIndex(int value) {
    if (value == _tabAddExpense) {
      // Keep compatibility with older links where index 2 used Friends.
      return _tabFriends;
    }
    return value.clamp(_tabHome, _tabProfile);
  }

  int get _stackIndex {
    if (_selectedTabIndex == _tabActivities) {
      return 1;
    }
    if (_selectedTabIndex == _tabFriends) {
      return 2;
    }
    if (_selectedTabIndex == _tabProfile) {
      return 3;
    }
    return 0;
  }

  bool get _isWorkspaceOpen => _openedTrip != null;
  bool get _showTopBackButton =>
      _isWorkspaceOpen ||
      (_selectedTabIndex == _tabProfile
          ? _isProfileInEditMode
          : _selectedTabIndex != _tabHome &&
                _selectedTabIndex != _tabActivities);

  void _updateState(VoidCallback update) {
    if (!mounted) {
      return;
    }
    setState(update);
    _scheduleQuickStart();
    unawaited(
      AppMonitoring.updateRuntimeContext(
        userId: widget.authController.currentUser?.id,
        tripId: _openedTrip?.id,
      ),
    );
    _syncNotificationsPollingSchedule();
  }

  @override
  Widget build(BuildContext context) {
    return _buildShellScaffold(context);
  }
}
