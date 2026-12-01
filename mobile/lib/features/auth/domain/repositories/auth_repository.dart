import '../entities/auth_user.dart';
import '../entities/notification_preferences.dart';

abstract class AuthRepository {
  Future<void> logoutSession({String? pushToken});

  Future<AuthUser> loginWithEmail({
    required String email,
    required String password,
  });

  Future<AuthUser> loginWithSocial({
    required String provider,
    required String idToken,
    String? fullName,
    String? email,
    String? authorizationCode,
  });

  Future<AuthUser> registerWithCredentials({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });

  Future<AuthUser> setCredentials({
    required String email,
    required String password,
  });

  Future<AuthUser> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    String? currentPassword,
    String? preferredCurrencyCode,
    Map<String, String?>? paymentDetails,
    bool? sharePaymentDetailsWithTrips,
  });

  Future<AuthUser> getMe();

  Future<void> requestPasswordReset({required String email});

  Future<void> requestEmailVerificationLink({required String email});

  Future<void> requestAccountDeletionLink({
    required String password,
    List<String> reasonCodes = const [],
  });

  Future<NotificationPreferences> getNotificationPreferences();

  Future<NotificationPreferences> updateNotificationPreferences({
    bool? inAppBannerEnabled,
    bool? inAppExpenseAddedEnabled,
    bool? inAppFriendInvitesEnabled,
    bool? inAppFriendInviteReceivedEnabled,
    bool? inAppFriendInviteAcceptedEnabled,
    bool? inAppTripUpdatesEnabled,
    bool? inAppTripAddedEnabled,
    bool? inAppTripMemberAddedEnabled,
    bool? inAppTripFinishedEnabled,
    bool? inAppMemberReadyToSettleEnabled,
    bool? inAppTripReadyToSettleEnabled,
    bool? inAppSettlementUpdatesEnabled,
    bool? inAppSettlementReminderEnabled,
    bool? inAppSettlementAutoReminderEnabled,
    bool? inAppSettlementSentEnabled,
    bool? inAppSettlementConfirmedEnabled,
    bool? pushExpenseAddedEnabled,
    bool? pushFriendInvitesEnabled,
    bool? pushTripUpdatesEnabled,
    bool? pushSettlementUpdatesEnabled,
    bool? pushCommentsEnabled,
    bool? pushTripInvitesEnabled,
    bool? pushTripStatusEnabled,
    bool? pushPaymentRequestsEnabled,
    bool? pushPaymentsEnabled,
    bool? pushRemindersEnabled,
    bool? pushLocationEnabled,
    bool? emailTripReportEnabled,
  });
}
