import '../../domain/entities/auth_user.dart';
import '../../domain/entities/notification_preferences.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<void> logoutSession({String? pushToken}) {
    return _remote.logoutSession(pushToken: pushToken);
  }

  @override
  Future<AuthUser> loginWithEmail({
    required String email,
    required String password,
  }) {
    return _remote.loginWithEmail(email: email, password: password);
  }

  @override
  Future<AuthUser> loginWithSocial({
    required String provider,
    required String idToken,
    String? fullName,
    String? email,
    String? authorizationCode,
  }) {
    return _remote.loginWithSocial(
      provider: provider,
      idToken: idToken,
      fullName: fullName,
      email: email,
      authorizationCode: authorizationCode,
    );
  }

  @override
  Future<AuthUser> registerWithCredentials({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) {
    return _remote.registerWithCredentials(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthUser> setCredentials({
    required String email,
    required String password,
  }) {
    return _remote.setCredentials(email: email, password: password);
  }

  @override
  Future<AuthUser> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    String? currentPassword,
    String? preferredCurrencyCode,
    Map<String, String?>? paymentDetails,
    bool? sharePaymentDetailsWithTrips,
  }) {
    return _remote.updateProfile(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      currentPassword: currentPassword,
      preferredCurrencyCode: preferredCurrencyCode,
      paymentDetails: paymentDetails,
      sharePaymentDetailsWithTrips: sharePaymentDetailsWithTrips,
    );
  }

  @override
  Future<AuthUser> getMe() {
    return _remote.getMe();
  }

  @override
  Future<void> requestPasswordReset({required String email}) {
    return _remote.requestPasswordReset(email: email);
  }

  @override
  Future<void> requestEmailVerificationLink({required String email}) {
    return _remote.requestEmailVerificationLink(email: email);
  }

  @override
  Future<void> requestAccountDeletionLink({
    required String password,
    List<String> reasonCodes = const [],
  }) {
    return _remote.requestAccountDeletionLink(
      password: password,
      reasonCodes: reasonCodes,
    );
  }

  @override
  Future<NotificationPreferences> getNotificationPreferences() {
    return _remote.getNotificationPreferences();
  }

  @override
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
  }) {
    return _remote.updateNotificationPreferences(
      inAppBannerEnabled: inAppBannerEnabled,
      inAppExpenseAddedEnabled: inAppExpenseAddedEnabled,
      inAppFriendInvitesEnabled: inAppFriendInvitesEnabled,
      inAppFriendInviteReceivedEnabled: inAppFriendInviteReceivedEnabled,
      inAppFriendInviteAcceptedEnabled: inAppFriendInviteAcceptedEnabled,
      inAppTripUpdatesEnabled: inAppTripUpdatesEnabled,
      inAppTripAddedEnabled: inAppTripAddedEnabled,
      inAppTripMemberAddedEnabled: inAppTripMemberAddedEnabled,
      inAppTripFinishedEnabled: inAppTripFinishedEnabled,
      inAppMemberReadyToSettleEnabled: inAppMemberReadyToSettleEnabled,
      inAppTripReadyToSettleEnabled: inAppTripReadyToSettleEnabled,
      inAppSettlementUpdatesEnabled: inAppSettlementUpdatesEnabled,
      inAppSettlementReminderEnabled: inAppSettlementReminderEnabled,
      inAppSettlementAutoReminderEnabled: inAppSettlementAutoReminderEnabled,
      inAppSettlementSentEnabled: inAppSettlementSentEnabled,
      inAppSettlementConfirmedEnabled: inAppSettlementConfirmedEnabled,
      pushExpenseAddedEnabled: pushExpenseAddedEnabled,
      pushFriendInvitesEnabled: pushFriendInvitesEnabled,
      pushTripUpdatesEnabled: pushTripUpdatesEnabled,
      pushSettlementUpdatesEnabled: pushSettlementUpdatesEnabled,
      pushCommentsEnabled: pushCommentsEnabled,
      pushTripInvitesEnabled: pushTripInvitesEnabled,
      pushTripStatusEnabled: pushTripStatusEnabled,
      pushPaymentRequestsEnabled: pushPaymentRequestsEnabled,
      pushPaymentsEnabled: pushPaymentsEnabled,
      pushRemindersEnabled: pushRemindersEnabled,
      pushLocationEnabled: pushLocationEnabled,
      emailTripReportEnabled: emailTripReportEnabled,
    );
  }
}
