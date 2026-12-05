import 'dart:async';

import '../features/quick_splits/data/quick_splits_repository.dart';
import '../features/quick_splits/presentation/quick_splits_controller.dart';

import 'package:flutter/foundation.dart';

import '../core/app_update/app_update_checker.dart';
import '../core/network/network_connection.dart';
import '../core/media/trip_image_cache.dart';
import 'router/app_router.dart';
import '../features/live_location/data/live_location_repository.dart';
import '../features/live_location/data/live_location_device.dart';
import '../features/live_location/presentation/live_location_controller.dart';
import '../features/travel_map/data/travel_places_repository.dart';
import '../features/analytics/data/analytics_repository.dart';
import '../features/trip_reports/data/trip_reports_repository.dart';
import '../features/quick_start/data/quick_start_service.dart';
import '../features/quick_start/data/quick_start_seen_store.dart';
import '../core/auth/auth_session_store.dart';
import '../core/auth/reinstall_session_guard.dart';
import '../core/auth/account_data_session.dart';
import '../core/auth/account_local_storage.dart';
import '../core/auth/current_user_store.dart';
import '../core/auth/device_token_store.dart';
import '../core/auth/user_avatar_store.dart';
import '../core/config/app_env.dart';
import '../core/deeplink/invite_deep_link_controller.dart';
import '../core/network/legacy_api_client.dart';
import '../core/network/legacy_avatar_uploader.dart';
import '../core/network/legacy_receipt_uploader.dart';
import '../core/network/legacy_trip_image_uploader.dart';
import '../core/push/push_native_bridge.dart';
import '../core/push/push_registration_service.dart';
import '../core/push/push_registration_store.dart';
import '../core/perf/perf_monitor.dart';
import 'locale/app_locale_controller.dart';
import 'theme/theme_mode_controller.dart';
import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/get_me_use_case.dart';
import '../features/auth/domain/usecases/get_notification_preferences_use_case.dart';
import '../features/auth/domain/usecases/forgot_password_use_case.dart';
import '../features/auth/domain/usecases/login_use_case.dart';
import '../features/auth/domain/usecases/logout_session_use_case.dart';
import '../features/auth/domain/usecases/register_use_case.dart';
import '../features/auth/domain/usecases/request_account_deletion_link_use_case.dart';
import '../features/auth/domain/usecases/request_email_verification_link_use_case.dart';
import '../features/auth/domain/usecases/set_credentials_use_case.dart';
import '../features/auth/domain/usecases/social_login_use_case.dart';
import '../features/auth/domain/usecases/update_notification_preferences_use_case.dart';
import '../features/auth/domain/usecases/update_profile_use_case.dart';
import '../features/auth/presentation/controllers/auth_controller.dart';
import '../features/friends/data/datasources/friends_remote_data_source.dart';
import '../features/friends/data/repositories/friends_repository_impl.dart';
import '../features/friends/domain/usecases/cancel_friend_invite_use_case.dart';
import '../features/friends/domain/usecases/get_friend_link_use_case.dart';
import '../features/friends/domain/usecases/load_friends_section_page_use_case.dart';
import '../features/friends/domain/usecases/load_friends_snapshot_use_case.dart';
import '../features/friends/domain/usecases/remove_friend_use_case.dart';
import '../features/friends/domain/usecases/resolve_friend_link_use_case.dart';
import '../features/friends/domain/usecases/respond_friend_invite_use_case.dart';
import '../features/friends/domain/usecases/send_friend_invite_use_case.dart';
import '../features/friends/presentation/controllers/friends_controller.dart';
import '../features/trips/data/datasources/trips_remote_data_source.dart';
import '../features/trips/data/local/trips_local_store.dart';
import '../features/trips/data/repositories/trips_repository_impl.dart';
import '../features/trips/domain/usecases/add_trip_members_use_case.dart';
import '../features/trips/domain/usecases/create_trip_invite_link_use_case.dart';
import '../features/trips/domain/usecases/create_trip_use_case.dart';
import '../features/trips/domain/usecases/delete_trip_use_case.dart';
import '../features/trips/domain/usecases/list_directory_users_use_case.dart';
import '../features/trips/domain/usecases/join_trip_invite_use_case.dart';
import '../features/trips/domain/usecases/manage_trip_invitations_use_case.dart';
import '../features/trips/domain/usecases/decline_trip_invite_use_case.dart';
import '../features/trips/domain/usecases/leave_trip_use_case.dart';
import '../features/trips/domain/usecases/list_trips_use_case.dart';
import '../features/trips/domain/usecases/preview_trip_invite_use_case.dart';
import '../features/trips/domain/usecases/remove_trip_member_use_case.dart';
import '../features/trips/domain/usecases/update_trip_use_case.dart';
import '../features/trips/domain/usecases/upload_trip_image_use_case.dart';
import '../features/trips/presentation/controllers/trips_controller.dart';
import '../features/workspace/data/datasources/workspace_remote_data_source.dart';
import '../features/workspace/data/local/workspace_local_store.dart';
import '../features/workspace/data/repositories/workspace_repository_impl.dart';
import '../features/workspace/presentation/controllers/workspace_controller.dart';
import '../core/media/image_crop_service.dart';
import '../core/network/legacy_image_source_uploader.dart';

class AppDependencies {
  AppDependencies({
    required this.authController,
    this.quickStartService,
    this.tripImageCache,
    this.travelPlacesRepository,
    this.tripReportsRepository,
    required this.analyticsRepository,
    required this.offlineStatus,
    this.liveLocationController,
    this.quickSplitsController,
    required this.tripsController,
    required this.friendsController,
    required this.workspaceController,
    required this.inviteDeepLinkController,
    required this.quickStartSeenStore,
    required this.themeModeController,
    required this.localeController,
    this.prepareSession,
    this.appUpdateChecker,
  });

  /// Runs once before the first screen: clears a session a reinstalled iOS app
  /// found in the Keychain, then sends logouts the server has not confirmed.
  final Future<void> Function()? prepareSession;

  /// Asks the server whether this build must or should update (docs/api/app-update.md).
  final AppUpdateChecker? appUpdateChecker;

  final TripImageCache? tripImageCache;
  final AuthController authController;
  final QuickStartService? quickStartService;
  final TravelPlacesRepository? travelPlacesRepository;
  final TripReportsRepository? tripReportsRepository;
  final AnalyticsRepository analyticsRepository;

  /// App-wide offline state for the single Offline indicator.
  final ValueListenable<bool> offlineStatus;
  final LiveLocationController? liveLocationController;
  final QuickSplitsController? quickSplitsController;
  final TripsController tripsController;
  final FriendsController friendsController;
  final WorkspaceController workspaceController;
  final InviteDeepLinkController inviteDeepLinkController;
  final QuickStartSeenStore quickStartSeenStore;
  final ThemeModeController themeModeController;
  final AppLocaleController localeController;

  factory AppDependencies.bootstrap() {
    final env = AppEnv.current;
    final accountSession = AccountDataSession(namespace: env.apiBaseUrl);
    final accountStorage = AccountLocalStorage(accountSession);
    final tripImageCache = TripImageCache(accountSession);
    PerfMonitor.configure(
      enabled: env.enableVerboseLogs || env.enablePerformanceLogs,
    );

    final tokenStore = DeviceTokenStore();
    final authSessionStore = AuthSessionStore();
    final currentUserStore = CurrentUserStore();
    final avatarStore = UserAvatarStore();
    final themeModeController = ThemeModeController();
    final localeController = AppLocaleController();
    final networkConnection = NetworkConnection(
      probe: () => probeApiConnection(env.apiBaseUrl),
    );
    final apiClient = LegacyApiClient(
      baseUrl: env.apiBaseUrl,
      tokenStore: tokenStore,
      authSessionStore: authSessionStore,
      enableVerboseLogs: env.enableVerboseLogs,
      requestTimeout: env.apiRequestTimeout,
      isOffline: networkConnection.isOffline,
      onNetworkFailure: networkConnection.markNetworkFailure,
    );
    final receiptUploader = LegacyReceiptUploader(
      baseUrl: env.apiBaseUrl,
      tokenStore: tokenStore,
      authSessionStore: authSessionStore,
      isOffline: networkConnection.isOffline,
    );
    final avatarUploader = LegacyAvatarUploader(
      baseUrl: env.apiBaseUrl,
      tokenStore: tokenStore,
      authSessionStore: authSessionStore,
    );
    final tripImageUploader = LegacyTripImageUploader(
      baseUrl: env.apiBaseUrl,
      tokenStore: tokenStore,
      authSessionStore: authSessionStore,
    );
    final pushRegistrationService = PushRegistrationService(
      apiClient: apiClient,
      deviceTokenStore: tokenStore,
      nativeBridge: PushNativeBridge(),
      registrationStore: PushRegistrationStore(),
      localeCodeProvider: () => localeController.effectiveLocale.languageCode,
    );
    final inviteDeepLinkController = InviteDeepLinkController();
    final quickStartSeenStore = QuickStartSeenStore();

    final tripsRemote = TripsRemoteDataSourceImpl(apiClient, tripImageUploader);
    final tripsLocalStore = TripsLocalStore(accountStorage);
    final tripsRepository = TripsRepositoryImpl(tripsRemote, tripsLocalStore);
    final tripsController = TripsController(
      ListTripsUseCase(tripsRepository),
      ListDirectoryUsersUseCase(tripsRepository),
      CreateTripUseCase(tripsRepository),
      AddTripMembersUseCase(tripsRepository),
      RemoveTripMemberUseCase(tripsRepository),
      LeaveTripUseCase(tripsRepository),
      DeleteTripUseCase(tripsRepository),
      CreateTripInviteLinkUseCase(tripsRepository),
      PreviewTripInviteUseCase(tripsRepository),
      JoinTripInviteUseCase(tripsRepository),
      ManageTripInvitationsUseCase(tripsRepository),
      DeclineTripInviteUseCase(tripsRepository),
      UpdateTripUseCase(tripsRepository),
      UploadTripImageUseCase(tripsRepository),
      tripsLocalStore,
    );

    final friendsRemote = FriendsRemoteDataSourceImpl(apiClient);
    final friendsRepository = FriendsRepositoryImpl(friendsRemote);
    final friendsController = FriendsController(
      LoadFriendsSnapshotUseCase(friendsRepository),
      LoadFriendsSectionPageUseCase(friendsRepository),
      SendFriendInviteUseCase(friendsRepository),
      GetFriendLinkUseCase(friendsRepository),
      ResolveFriendLinkUseCase(friendsRepository),
      RespondFriendInviteUseCase(friendsRepository),
      CancelFriendInviteUseCase(friendsRepository),
      RemoveFriendUseCase(friendsRepository),
      tripsController,
    );

    final workspaceRemote = WorkspaceRemoteDataSourceImpl(
      apiClient,
      receiptUploader,
    );
    final workspaceLocalStore = WorkspaceLocalStore(accountStorage);
    final workspaceRepository = WorkspaceRepositoryImpl(
      workspaceRemote,
      workspaceLocalStore,
    );
    final workspaceController = WorkspaceController(workspaceRepository);
    final quickSplitsController = QuickSplitsController(
      ApiQuickSplitsRepository(apiClient, accountSession),
    );

    final liveLocationController = LiveLocationController(
      ApiLiveLocationRepository(apiClient, accountSession),
      NativeLiveLocationDevice(),
      accountSession,
    );
    final imageCropService = ImageCropService(apiClient);
    tripsController.imageCropService = imageCropService;
    final authRemote = AuthRemoteDataSourceImpl(apiClient);
    final authRepository = AuthRepositoryImpl(authRemote);
    final authController = AuthController(
      LoginUseCase(authRepository),
      LogoutSessionUseCase(authRepository),
      SocialLoginUseCase(authRepository),
      RegisterUseCase(authRepository),
      SetCredentialsUseCase(authRepository),
      UpdateProfileUseCase(authRepository),
      GetMeUseCase(authRepository),
      ForgotPasswordUseCase(authRepository),
      RequestEmailVerificationLinkUseCase(authRepository),
      RequestAccountDeletionLinkUseCase(authRepository),
      GetNotificationPreferencesUseCase(authRepository),
      UpdateNotificationPreferencesUseCase(authRepository),
      tokenStore,
      authSessionStore,
      currentUserStore,
      avatarStore,
      avatarUploader,
      pushRegistrationService,
      () async {
        inviteDeepLinkController.clearPending();
        tripsController.clearTripsCache();
        friendsController.clearSnapshotCache();
        quickSplitsController.clear();
        await accountStorage.clear();
        await tripImageCache.clear();
      },
      accountSession: accountSession,
      // Signing out leads to the sign-in page, also after a restart, never the guide.
      beforeLogout: () async {
        await quickStartSeenStore.markSeen();
        await liveLocationController.stopAll();
      },
    );
    authController.imageCropService = imageCropService;
    apiClient.onSessionInvalidated = () async {
      await quickStartSeenStore.markSeen();
      if (await authController.endInvalidatedSession()) {
        await AppRouter.navigatorKey.currentState?.pushNamedAndRemoveUntil(
          AppRouter.authIntro,
          (route) => false,
        );
      }
    };

    return AppDependencies(
      appUpdateChecker: AppUpdateChecker(apiClient: apiClient),
      tripImageCache: tripImageCache,
      liveLocationController: liveLocationController,
      quickSplitsController: quickSplitsController,
      quickStartService: QuickStartService(
        apiClient,
        accountSession,
        seenStore: quickStartSeenStore,
      ),
      tripReportsRepository: ApiTripReportsRepository(
        apiClient,
        storage: accountStorage,
      ),
      analyticsRepository: ApiAnalyticsRepository(apiClient, accountSession),
      offlineStatus: networkConnection.offlineStatus,
      travelPlacesRepository: ApiTravelPlacesRepository(
        apiClient,
        accountStorage,
        cropService: imageCropService,
        sourceUploader: LegacyTravelPhotoSourceUploader(
          baseUrl: env.apiBaseUrl,
          tokenStore: tokenStore,
          authSessionStore: authSessionStore,
        ),
      ),
      authController: authController,
      tripsController: tripsController,
      friendsController: friendsController,
      workspaceController: workspaceController,
      inviteDeepLinkController: inviteDeepLinkController,
      quickStartSeenStore: quickStartSeenStore,
      themeModeController: themeModeController,
      localeController: localeController,
      prepareSession: () async {
        try {
          await ReinstallSessionGuard(authSessionStore).run();
        } catch (_) {
          // Never blocks start-up.
        }
        unawaited(apiClient.retryPendingLogouts().catchError((_) {}));
      },
    );
  }
}
