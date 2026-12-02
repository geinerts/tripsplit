// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeFirstTrip => 'Your first trip';

  @override
  String get homeYourShareAllTrips => 'Your share across all trips';

  @override
  String get homeAllTime => 'All time';

  @override
  String get homeShareByCurrencyTitle => 'Your share by currency';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Converted to $currency at each expense\'s rate';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips',
      one: '1 trip',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Total';

  @override
  String get homeSolo => 'Solo';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Trip actions: $name';
  }

  @override
  String get homeNoActiveTrips => 'No active trips';

  @override
  String get homeNoArchivedTrips => 'No archived trips';

  @override
  String get homeLoadingTrips => 'Loading your trips';

  @override
  String get homeLoadErrorTitle => 'Could not load your trips';

  @override
  String get homeLoadErrorBody => 'Please try again in a moment.';

  @override
  String get homeOfflineTitle => 'You\'re offline';

  @override
  String get homeOfflineNoData => 'Your trips aren\'t available on this device yet.';

  @override
  String get homeOfflineCached => 'Offline. Showing saved trips.';

  @override
  String get homeRefreshError => 'Couldn\'t refresh. Showing previously loaded trips.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Share my saved payment details with $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Only while this request is awaiting payment. Cancelling the request ends access.';

  @override
  String get paymentDetailsUnavailable => 'Payment details are unavailable. Connect to the internet and check that the request is still open.';

  @override
  String get paymentDetailsRetry => 'Try again';

  @override
  String get tripModeSolo => 'Just me';

  @override
  String get tripModeGroup => 'With others';

  @override
  String get premiumFree => 'Free';

  @override
  String get premiumStatusUnavailable => 'Plan status unavailable';

  @override
  String premiumGrantedUntil(String date) {
    return 'Premium granted until $date';
  }

  @override
  String get premiumBillingNotActive => 'No active subscription';

  @override
  String get premiumRefreshStatus => 'Refresh plan status';

  @override
  String get accountSectionTitle => 'Account';

  @override
  String get activeStatus => 'Active';

  @override
  String get activeTripPlural => 'active trips';

  @override
  String get activeTripSingle => 'active trip';

  @override
  String get activeTrips => 'Active trips';

  @override
  String get activitiesComingSoon => 'Activities section coming soon.';

  @override
  String get addAction => 'Add';

  @override
  String get addExpenseTitle => 'Add expense';

  @override
  String get addExpensesAction => 'Add expenses';

  @override
  String get addMembersAction => 'Add members';

  @override
  String get addTripMembersTitle => 'Invite trip members';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations sent.',
      one: '$count invitation sent.',
    );
    return '$_temp0';
  }

  @override
  String get tripInvitationDeclined => 'Trip invitation declined.';

  @override
  String get tripInviteAction => 'Invite';

  @override
  String get tripInvitationsPending => 'Awaiting response';

  @override
  String get tripInvitationsRetry => 'Invitations unavailable. Retry';

  @override
  String get tripInvitationRevoke => 'Cancel invitation';

  @override
  String get tripInvitationRevokeFailed => 'Could not cancel invitation. Try again.';

  @override
  String get tripInvitationBody => 'You have been invited to a trip. Open the invitation to respond.';

  @override
  String get allCaughtUp => 'All caught up';

  @override
  String get allFilter => 'All';

  @override
  String get allMembersLabel => 'All members';

  @override
  String get allPaymentsConfirmed => 'All payments are confirmed.';

  @override
  String get allTrips => 'All trips';

  @override
  String get amountHint => '12.50';

  @override
  String get amountLabel => 'Amount';

  @override
  String get amountMustBeGreaterThanZero => 'Amount must be greater than 0.';

  @override
  String get appearance => 'Appearance';

  @override
  String get archivedStatus => 'Archived';

  @override
  String get authSubtitleLogin => 'Split travel expenses with friends';

  @override
  String get authSubtitleRegister => 'Create account and start splitting trips';

  @override
  String breakdownConfirmedCount(Object count) {
    return 'confirmed: $count';
  }

  @override
  String breakdownPendingCount(Object count) {
    return 'pending: $count';
  }

  @override
  String breakdownSentCount(Object count) {
    return 'sent: $count';
  }

  @override
  String breakdownSuggestedCount(Object count) {
    return 'suggested: $count';
  }

  @override
  String get cancelAction => 'Cancel';

  @override
  String get changeEmailWithPasswordHelper => 'Enter your password to change email.';

  @override
  String get chooseReceiptFile => 'Choose receipt file';

  @override
  String get completeAccountSetupDescription => 'Set your email and password to complete your account.';

  @override
  String get completeAccountSetupTitle => 'Complete account setup';

  @override
  String get confirmReceivedAction => 'Confirm received';

  @override
  String get confirmedAllSettlementsArchived => 'All settlements confirmed. Trip archived.';

  @override
  String get confirmedAsReceived => 'Confirmed as received.';

  @override
  String get confirmedLabel => 'Confirmed';

  @override
  String get couldNotOpenReceiptLink => 'Could not open receipt link.';

  @override
  String get createAction => 'Create';

  @override
  String get createFirstTripHint => 'Create your first trip to get started.';

  @override
  String get createNewTripTitle => 'Create new trip';

  @override
  String get createTripAction => 'Create trip';

  @override
  String get createTripFirst => 'Create a trip first.';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date  -  Created by $creator';
  }

  @override
  String get creatorMustFinishTripFirst => 'Trip creator must finish the trip to start settlement confirmation.';

  @override
  String currentEmailLabel(Object email) {
    return 'Current email: $email';
  }

  @override
  String get currentReceiptAttached => 'Current receipt is attached.';

  @override
  String get dateFormatHint => 'YYYY-MM-DD';

  @override
  String get dateLabel => 'Date';

  @override
  String get dateMustMatchFormat => 'Date must match YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Date unknown';

  @override
  String get deleteAction => 'Delete';

  @override
  String get deleteExpenseConfirmQuestion => 'Delete this expense?';

  @override
  String get deleteExpenseTitle => 'Delete expense';

  @override
  String get editExpenseConfirmTitle => 'Save expense changes?';

  @override
  String get editExpenseConfirmText => 'This will update balances for everyone in the trip.';

  @override
  String directlyExplainedByExpenses(Object amount) {
    return 'Directly explained by expenses: $amount';
  }

  @override
  String get doneStatus => 'Done';

  @override
  String get editAction => 'Edit';

  @override
  String get editExpenseTitle => 'Edit expense';

  @override
  String get emailAddressLabel => 'Email address';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailRequired => 'Email is required.';

  @override
  String get enterValidExactAmounts => 'Enter valid exact amounts for all participants.';

  @override
  String get enterValidPercentages => 'Enter valid percentages for all participants.';

  @override
  String get equalSplitLabel => 'Equal split';

  @override
  String exactAmountWithValue(Object value) {
    return 'Exact: $value';
  }

  @override
  String get exactAmountsLabel => 'Exact amounts';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'Exact split must sum to $amount.';
  }

  @override
  String get expenseAdded => 'Expense added.';

  @override
  String get expenseBreakdownSubtitle => 'How this member is affected by each expense.';

  @override
  String get expenseBreakdownTitle => 'Expense breakdown';

  @override
  String get expenseDeleted => 'Expense deleted.';

  @override
  String expenseIdDate(Object date, Object id) {
    return 'Expense #$id  -  $date';
  }

  @override
  String expenseImpactLine(Object date, Object owes, Object paid) {
    return '$date  -  Paid $paid  -  Owes $owes';
  }

  @override
  String get expenseReactionsTitle => 'Reactions';

  @override
  String get expenseCommentsTitle => 'Comments';

  @override
  String get expenseNoComments => 'No comments yet.';

  @override
  String get expenseAddCommentHint => 'Add a comment...';

  @override
  String get expenseCommentSend => 'Send';

  @override
  String get expenseMentionNoMatches => 'No matching members';

  @override
  String get expenseMentionMembersLabel => 'Trip members to mention';

  @override
  String get expenseDeleteCommentTitle => 'Delete comment?';

  @override
  String get expenseUpdated => 'Expense updated.';

  @override
  String expenseWithId(Object id) {
    return 'Expense #$id';
  }

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '$count expense',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Expenses';

  @override
  String get failedToCreateTrip => 'Failed to create trip.';

  @override
  String get failedToLoadUsersDirectory => 'Failed to load users directory.';

  @override
  String get filterSettlementByMemberSubtitle => 'Filter settlements by member';

  @override
  String get finishSoloTripConfirmationText => 'Finish this trip and move it to your archive? Your expenses will remain available to view.';

  @override
  String get soloTripArchived => 'Trip finished and archived.';

  @override
  String get finishTripSyncPending => 'Sync your pending changes before finishing this trip.';

  @override
  String get finishTripAction => 'Finish trip';

  @override
  String get finishTripConfirmationText => 'Finish this trip and start settlements?';

  @override
  String get finishTripStartSettlementsAction => 'Finish and start settlements';

  @override
  String get finishTripTitle => 'Finish trip';

  @override
  String forParticipants(Object participants) {
    return 'For: $participants';
  }

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get profileSetPassword => 'Set password';

  @override
  String get profileManagePassword => 'Set or change password';

  @override
  String get profilePasswordByEmail => 'Set password by email';

  @override
  String get passwordEmailBackToProfile => 'Back to profile';

  @override
  String get forgotPasswordSubtitle => 'Enter your email and we will send a password reset link.';

  @override
  String get forgotPasswordSuccessMessage => 'If an account with this email exists, we have sent a password reset link.';

  @override
  String get passwordResetSentTitle => 'Check your inbox';

  @override
  String get passwordResetSentHint => 'The link is valid for 1 hour. If you don\'t see the email, check your spam folder.';

  @override
  String get forgotPasswordTitle => 'Reset password';

  @override
  String get friendsProgressSubtitle => 'Each member and their confirmation state.';

  @override
  String get friendsProgressTitle => 'Friends progress';

  @override
  String get friendsSectionComingSoon => 'Friends section coming soon.';

  @override
  String fromDirection(Object name) {
    return 'From $name';
  }

  @override
  String fromToLine(Object from, Object to) {
    return '$from to $to';
  }

  @override
  String get generateTurnAction => 'Generate turn';

  @override
  String get hasAccountQuestion => 'Already have an account?';

  @override
  String helloUser(Object name) {
    return 'Hi, $name!';
  }

  @override
  String get iSentAction => 'I sent';

  @override
  String get invalidEmailFormat => 'Invalid email format.';

  @override
  String get languageAction => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageLatvian => 'Latvian';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageSystem => 'System';

  @override
  String get languageSystemSubtitle => 'Use device language';

  @override
  String get leaveEmptyKeepPasswordHelper => 'Leave empty to keep current password.';

  @override
  String get logInButton => 'Log in';

  @override
  String get logOutButton => 'Log out';

  @override
  String get logoutFromDeviceQuestion => 'Log out from this device?';

  @override
  String get logoutRevocationUnconfirmed => 'Signed out on this device. Server session revocation could not be confirmed.';

  @override
  String get markedAsSent => 'Marked as sent.';

  @override
  String get markSettlementSentConfirmTitle => 'Mark transfer as sent?';

  @override
  String get markSettlementSentConfirmText => 'Use this only after you have actually sent the payment. The receiver will be asked to confirm.';

  @override
  String get settlementCancelSentAction => 'Mark as not sent';

  @override
  String get settlementCancelSentConfirmTitle => 'Cancel sent status?';

  @override
  String get settlementCancelSentConfirmText => 'This will move the transfer back to pending and notify the receiver.';

  @override
  String get settlementSentCancelled => 'Transfer moved back to pending.';

  @override
  String get settlementNotReceivedAction => 'I didn’t receive this';

  @override
  String get settlementNotReceivedConfirmTitle => 'Report not received?';

  @override
  String get settlementNotReceivedConfirmText => 'This will move the transfer back to pending and notify the payer.';

  @override
  String get settlementMarkedNotReceived => 'Marked as not received.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Confirm received?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Confirm only after the money is visible in your account. This action may complete the settlement.';

  @override
  String get memberSummariesSubtitle => 'Current balance state for both sides.';

  @override
  String get memberSummariesTitle => 'Member summaries';

  @override
  String memberToPaySummary(Object confirmed, Object total, Object waiting) {
    return 'To pay $total  -  confirmed $confirmed  -  waiting $waiting';
  }

  @override
  String get membersImpactSubtitle => 'Estimated payment impact per member.';

  @override
  String get membersImpactTitle => 'Members impact';

  @override
  String get membersIncludedInExpense => 'Members included';

  @override
  String get membersLabel => 'Members';

  @override
  String moreCount(Object count) {
    return '+$count more';
  }

  @override
  String get myFilter => 'My';

  @override
  String get myImpactTitle => 'My impact';

  @override
  String get firstNameHint => 'Your first name';

  @override
  String get firstNameLabel => 'First name';

  @override
  String get firstNameLengthValidation => 'First name must be 2-64 characters.';

  @override
  String get fullNameHint => 'John Smith';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameValidation => 'Enter first and last name (at least 2 characters each).';

  @override
  String get lastNameHint => 'Your last name';

  @override
  String get lastNameLabel => 'Last name';

  @override
  String get lastNameLengthValidation => 'Last name must be 2-64 characters.';

  @override
  String get nameHint => 'Your name';

  @override
  String get nameLabel => 'Name';

  @override
  String get nameLengthValidation => 'Name must be at least 2 characters.';

  @override
  String get navActivities => 'Analytics';

  @override
  String get navAddTrip => 'Add trip';

  @override
  String get navBalances => 'Balances';

  @override
  String get navExpenses => 'Expenses';

  @override
  String get navFriends => 'Friends';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profile';

  @override
  String get navRandom => 'Random';

  @override
  String get netLabel => 'Net';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get nicknameHint => 'How friends will see you';

  @override
  String get nicknameLabel => 'Nickname';

  @override
  String get nicknameLengthValidation => 'Nickname must be at least 2 characters.';

  @override
  String get noAccountQuestion => 'No account yet?';

  @override
  String get noBalancesYet => 'No balances yet.';

  @override
  String get noChangesToSave => 'No changes to save.';

  @override
  String get noDirectExpenseLink => 'No direct single-expense link found. This settlement is calculated from full trip balance.';

  @override
  String get noExpenseImpactForMember => 'No expense impact for this member.';

  @override
  String noExpensesByUserYet(Object name) {
    return 'No expenses for $name yet.';
  }

  @override
  String get noExpensesYet => 'No expenses yet.';

  @override
  String get noExtraUsersToAdd => 'No extra users to add.';

  @override
  String get noInternetDeleteQueued => 'No internet. Delete queued.';

  @override
  String get noInternetExpenseQueued => 'No internet. Expense queued.';

  @override
  String get noInternetUpdateQueued => 'No internet. Update queued.';

  @override
  String get noMatchingRows => 'No matching rows.';

  @override
  String get noMembersFound => 'No members found.';

  @override
  String get noNewMembersAdded => 'These people are already members or have pending invitations.';

  @override
  String get noNotePlaceholder => 'No note';

  @override
  String get notificationsToday => 'Today';

  @override
  String get notificationsEmptyBody => 'Updates about trips, expenses and friends will appear here.';

  @override
  String get notificationsCached => 'Offline — showing saved notifications.';

  @override
  String get notificationsRefreshFailed => 'Could not refresh. Previously loaded notifications are shown.';

  @override
  String get notificationsJustNow => 'Just now';

  @override
  String notificationsMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String notificationsHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String get notificationsUnread => 'Unread';

  @override
  String get noNotificationsYet => 'No notifications yet.';

  @override
  String get noParticipantData => 'No participant data.';

  @override
  String get noParticipantsSelected => 'No participants selected.';

  @override
  String get noPaymentRowsInTrip => 'No payment rows in this trip.';

  @override
  String get noPaymentsNeeded => 'No payments needed.';

  @override
  String get noPicksYet => 'No picks yet.';

  @override
  String get noSettlementActivityForMember => 'No settlement activity for this member.';

  @override
  String get noSettlementRowsYet => 'No settlement rows yet.';

  @override
  String get noSettlements => 'No settlements';

  @override
  String get noTransferNeededForFilter => 'No transfer needed for selected filter.';

  @override
  String get noTransferRowsToShow => 'No transfer rows to show.';

  @override
  String get noTripDataLoaded => 'No trip data loaded.';

  @override
  String get noTripsYet => 'No trips yet.';

  @override
  String get noUsersFoundYet => 'No users found yet.';

  @override
  String get notSetValue => 'Not set';

  @override
  String get notYetConfirmedTitle => 'Not yet confirmed';

  @override
  String get noteHint => 'Dinner, taxi, tickets...';

  @override
  String get noteLabel => 'Note';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'Note must be at most $max chars.';
  }

  @override
  String get notificationFallbackTitle => 'Notification';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name added an expense';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name sent you $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name wants to be friends';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name is now your friend';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name mentioned you';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name commented';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Invitation to $trip';
  }

  @override
  String get notificationAnswerReceived => 'Received';

  @override
  String get notificationAnswerNotReceived => 'Not received';

  @override
  String get notificationAnswerAccepted => 'Accepted';

  @override
  String get notificationAnswerDeclined => 'Declined';

  @override
  String get notificationFriendInviteTitle => 'Friend invite';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name sent you a friend invite.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'You received a friend invite.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Invite accepted';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name accepted your friend invite.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Your friend invite was accepted.';

  @override
  String get notificationFriendInviteRejectedTitle => 'Invite declined';

  @override
  String notificationFriendInviteRejectedBody(Object name) {
    return '$name declined your friend invite.';
  }

  @override
  String get notificationFriendInviteRejectedBodyGeneric => 'Your friend invite was declined.';

  @override
  String get notificationTripAddedTitle => 'Added to trip';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name added you to trip \"$trip\".';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'You were added to trip \"$trip\".';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'You were added to a trip.';

  @override
  String get notificationExpenseAddedTitle => 'New expense added';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name added an expense of $amount in \"$trip\".';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name added an expense of $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'A new expense was added.';

  @override
  String get notificationCommentMentionTitle => 'You were mentioned in a comment';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name mentioned you in a comment on \"$note\".';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name mentioned you in a comment.';
  }

  @override
  String get notificationTripFinishedTitle => 'Trip finished';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name finished \"$trip\". Settlements are ready.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name finished \"$trip\". Trip is archived.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '\"$trip\" was finished.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Trip status was updated.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Member marked ready';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name is ready to settle in \"$trip\".';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'A member is ready to settle in \"$trip\".';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'A member is ready to settle.';

  @override
  String get notificationTripReadyToSettleTitle => 'All members are ready';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'All members marked ready in \"$trip\". You can start settlements.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'All members are ready. You can start settlements.';

  @override
  String get notificationSettlementReminderTitle => 'Settlement reminder';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor reminded $target to mark $amount as sent.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor reminded $target to confirm receiving $amount.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'You received a settlement reminder.';

  @override
  String get notificationPaymentReminderTitle => 'Payment reminder';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Reminder: please mark $amount as sent to $target in \"$trip\".';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Reminder: please mark the payment as sent.';

  @override
  String get notificationConfirmationReminderTitle => 'Confirmation reminder';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Reminder: please confirm receiving $amount from $payer in \"$trip\".';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Reminder: please confirm receiving the payment.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Trip starts tomorrow';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '\"$trip\" starts tomorrow.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Your trip starts tomorrow.';

  @override
  String get notificationQuickSplitAddedTitle => 'Quick split';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name added you to a quick split: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name added you to a quick split of $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'You were added to a quick split.';

  @override
  String get notificationSettlementSentTitle => 'Transfer marked as sent';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name marked $amount as sent to you.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'A transfer was marked as sent.';

  @override
  String get notificationSettlementConfirmedTitle => 'Transfer confirmed';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name confirmed receiving $amount from you.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'A transfer was confirmed.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending changes',
      one: '$count pending change',
    );
    return 'Offline queue: $_temp0';
  }

  @override
  String get syncAllSynced => 'All synced';

  @override
  String syncChangesWaiting(Object count) {
    return '$count waiting to sync';
  }

  @override
  String get syncFailedTapToRetry => 'Sync failed, tap to retry';

  @override
  String get offlineQueueStatus => 'Offline queue';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get onlineStatus => 'Online';

  @override
  String get onlyCreatorCanFinishTrip => 'Only trip creator can finish the trip.';

  @override
  String get openLabel => 'Open';

  @override
  String get openReceiptAction => 'Open receipt';

  @override
  String get openSettlements => 'Open settlements';

  @override
  String get overviewTitle => 'Overview';

  @override
  String get owesLabel => 'Owes';

  @override
  String get paidByLabel => 'Paid by';

  @override
  String get paidLabel => 'Paid';

  @override
  String paidOwesLine(Object owes, Object paid) {
    return 'Paid $paid  -  Owes $owes';
  }

  @override
  String get participantsEmptyMeansAll => 'Participants (empty = all members)';

  @override
  String get participantsTitle => 'Participants';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordComplexityHelper => 'Use at least 1 uppercase letter, 1 number and 1 symbol.';

  @override
  String get passwordComplexityValidation => 'Password must include 1 uppercase letter, 1 number and 1 symbol.';

  @override
  String get passwordMinLength => 'Password must be at least 8 characters.';

  @override
  String get passwordMinLengthShort => 'Password must be at least 6 characters.';

  @override
  String get passwordResetComingSoon => 'Password reset coming soon.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String payerName(Object name) {
    return '$name (payer)';
  }

  @override
  String get pendingLabel => 'Pending';

  @override
  String get pendingPaymentsSubtitle => 'Payments still waiting for full confirmation.';

  @override
  String get percentLabel => 'Percent';

  @override
  String get percentSplitMustBe100 => 'Percent split must sum to exactly 100%.';

  @override
  String percentWithValue(Object value) {
    return '$value';
  }

  @override
  String get percentagesLabel => 'Percentages';

  @override
  String get pickAtLeastOneParticipant => 'Pick at least one participant.';

  @override
  String get pickMembersGenerateTurn => 'Pick members and generate a turn.';

  @override
  String pickedCycleCompleted(Object name) {
    return '$name picked. Cycle completed.';
  }

  @override
  String pickedUser(Object name) {
    return '$name picked.';
  }

  @override
  String get profileRefreshCachedData => 'Could not refresh profile. Showing cached data.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileUpdated => 'Profile updated.';

  @override
  String get uploadAvatarAction => 'Upload avatar';

  @override
  String get takePhotoAction => 'Take a picture';

  @override
  String get chooseFromLibraryAction => 'Choose from Library';

  @override
  String get removeAvatarAction => 'Remove avatar';

  @override
  String get avatarUpdatedMessage => 'Avatar updated.';

  @override
  String get avatarRemovedMessage => 'Avatar removed.';

  @override
  String get avatarFileTooLarge => 'Avatar file is too large (max 5 MB).';

  @override
  String get avatarPickFailed => 'Could not load avatar image.';

  @override
  String get queueAddExpense => 'Add expense';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'Queued: add expense $amount';
  }

  @override
  String get queueDeleteExpense => 'Delete expense';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'Queued: delete expense #$id';
  }

  @override
  String get queuePendingStatus => 'Queue pending';

  @override
  String get queueUpdateExpense => 'Update expense';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'Queued: update expense #$id';
  }

  @override
  String get queuedChange => 'Queued change';

  @override
  String queuedChangesTitle(Object count) {
    return 'Queued changes ($count)';
  }

  @override
  String queuedCountLabel(Object count) {
    return 'Queued ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Cycle $cycleNo, draw $drawNo - $remaining left';
  }

  @override
  String get receiptFallbackName => 'receipt';

  @override
  String get receiptLinkInvalid => 'Receipt link is invalid.';

  @override
  String get receiptOptionalLabel => 'Receipt (optional)';

  @override
  String get recentPicksTitle => 'Recent picks';

  @override
  String get reloadProfile => 'Reload profile';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get removeCurrentReceipt => 'Remove current receipt';

  @override
  String get repeatNewPasswordLabel => 'Repeat new password';

  @override
  String get repeatPasswordLabel => 'Repeat password';

  @override
  String get requestFailedTryAgain => 'Request failed. Try again.';

  @override
  String get retryAction => 'Retry';

  @override
  String get rowsLabel => 'Rows';

  @override
  String get backToLoginAction => 'Back to login';

  @override
  String get saveAction => 'Save';

  @override
  String get saveCredentialsButton => 'Save credentials';

  @override
  String get saveProfileButton => 'Save profile';

  @override
  String get sendResetLinkButton => 'Send reset link';

  @override
  String get searchUsersHint => 'Search people by name or email';

  @override
  String get selectedPeopleLabel => 'Selected people';

  @override
  String get noSearchMatches => 'No matching users found.';

  @override
  String get savingButton => 'Saving...';

  @override
  String get selectAtLeastTwoMembers => 'Select at least two members.';

  @override
  String get selectMembersHint => 'Select members';

  @override
  String selectedFileLabel(Object name) {
    return 'Selected: $name';
  }

  @override
  String get selectedLabel => 'Selected';

  @override
  String get selectedUserFallback => 'Selected user';

  @override
  String get settings => 'Settings';

  @override
  String get settleUpAction => 'Settle up';

  @override
  String get settledLabel => 'Settled';

  @override
  String get settledStatus => 'Settled';

  @override
  String get settlementActivitySubtitle => 'Transfers linked to this member.';

  @override
  String get settlementActivityTitle => 'Settlement activity';

  @override
  String get settlementCompletedTitle => 'Settlement completed';

  @override
  String settlementConfirmedProgress(Object confirmed, Object total) {
    return '$confirmed/$total confirmed';
  }

  @override
  String settlementCountLabel(Object count) {
    return '$count settlements';
  }

  @override
  String get settlementImpactTitle => 'Settlement impact';

  @override
  String settlementImpactWithFilter(Object name) {
    return 'Settlement impact: $name';
  }

  @override
  String get settlementInProgress => 'Settlement in progress';

  @override
  String get settlementInProgressTitle => 'Settlement in progress';

  @override
  String get settlementLabel => 'Settlement';

  @override
  String get settlementOverviewArchivedSubtitle => 'Trip archived. All settlements completed.';

  @override
  String get settlementOverviewInProgressSubtitle => 'Track settlement confirmations.';

  @override
  String get settlementOverviewPreviewSubtitle => 'Preview transfers for when trip finishes.';

  @override
  String get settlementPreview => 'Settlement preview';

  @override
  String get settlementPreviewTitle => 'Settlement preview';

  @override
  String get settlementProgressTripArchived => 'Trip archived';

  @override
  String settlementWithId(Object id) {
    return 'Settlement #$id';
  }

  @override
  String get settlements => 'Settlements';

  @override
  String get settlementsAlreadyCompletedSubtitle => 'Settlements already completed.';

  @override
  String get settlementsDone => 'Settlements done';

  @override
  String get settlingStatus => 'Settling';

  @override
  String get shareUnit => 'share';

  @override
  String get sharesLabel => 'Shares';

  @override
  String get sharesMustBePositiveIntegers => 'Shares must be positive whole numbers.';

  @override
  String sharesWithValue(Object value) {
    return 'Shares: $value';
  }

  @override
  String get showActiveTrips => 'Show active trips';

  @override
  String get signUpButton => 'Sign up';

  @override
  String get splitBreakdownSubtitle => 'How the expense is split';

  @override
  String get splitBreakdownTitle => 'Split breakdown';

  @override
  String get splitHintEqual => 'Split equally between selected participants.';

  @override
  String get splitHintExact => 'Enter exact amount for each participant. Sum must match total.';

  @override
  String get splitHintPercent => 'Enter percentage for each participant. Sum must be 100%.';

  @override
  String get splitHintShares => 'Enter share units (1, 2, 3...). Cost is split proportionally.';

  @override
  String get splitLabel => 'Split';

  @override
  String splitLabelValue(Object value) {
    return 'Split: $value';
  }

  @override
  String splitModeEqual(Object target) {
    return 'Equal split ($target)';
  }

  @override
  String splitModeExact(Object target) {
    return 'Exact amounts ($target)';
  }

  @override
  String get splitModeLabel => 'Split mode';

  @override
  String splitModePercent(Object target) {
    return 'Percentages ($target)';
  }

  @override
  String splitModeShares(Object target) {
    return 'Shares ($target)';
  }

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusSuggested => 'Suggested';

  @override
  String statusWithValue(Object status) {
    return 'Status: $status';
  }

  @override
  String get suggestedTransferDirections => 'Suggested transfer directions';

  @override
  String get suggestedTransferFromExpense => 'Suggested transfer from expense';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggested transfer rows',
      one: '$count suggested transfer row',
    );
    return '$_temp0';
  }

  @override
  String get suggestedTransfersSubtitle => 'Expected payer -> receiver rows.';

  @override
  String get suggestedTransfersTitle => 'Suggested transfers';

  @override
  String get summarySettledUp => 'Settled up';

  @override
  String get summaryYouAreOwed => 'They owe you';

  @override
  String get summaryYouOwe => 'You owe';

  @override
  String get syncAction => 'Sync';

  @override
  String get syncNowAction => 'Sync now';

  @override
  String get syncingStatus => 'Syncing';

  @override
  String get tapToViewDetails => 'Tap to view details';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get themeModeDarkSubtitle => 'Soft dark (not pure black)';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'Use device appearance';

  @override
  String toDirection(Object name) {
    return 'To $name';
  }

  @override
  String get totalLabel => 'Total';

  @override
  String get travelerFallbackName => 'Traveler';

  @override
  String get tripAlreadyClosed => 'Trip already closed.';

  @override
  String get tripArchivedReadOnly => 'Trip is archived. Read-only mode.';

  @override
  String get tripClosedExpenseEditingDisabled => 'Trip is closed. Expense editing is disabled.';

  @override
  String get tripClosedExpensesReadOnly => 'Trip is closed. Expenses are read-only.';

  @override
  String get tripClosedRandomDisabled => 'Trip is closed. Random draw is disabled.';

  @override
  String tripCreated(Object name) {
    return 'Trip \"$name\" created.';
  }

  @override
  String get tripFinished => 'Trip finished.';

  @override
  String get tripFinishedCompleteSettlements => 'Trip is finished. Complete settlements.';

  @override
  String get tripFinishedSettlementStarted => 'Trip finished. Settlement started.';

  @override
  String get tripFullySettledArchived => 'Trip fully settled and archived.';

  @override
  String get tripNameHint => 'Austria ski trip';

  @override
  String get tripNameLabel => 'Trip name';

  @override
  String get tripNameLengthValidation => 'Trip name must be at least 2 characters.';

  @override
  String get tripSnapshotTitle => 'Trip snapshot';

  @override
  String get tripTitleShort => 'Trip';

  @override
  String tripStatusWithValue(Object status) {
    return 'Trip status: $status';
  }

  @override
  String tripWithId(Object id) {
    return 'Trip #$id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Unexpected error loading profile';

  @override
  String get unexpectedErrorLoadingTripData => 'Unexpected error loading trip data';

  @override
  String get unexpectedErrorLoadingTrips => 'Unexpected error loading trips';

  @override
  String get unexpectedErrorSavingChanges => 'Unexpected error saving changes';

  @override
  String get unexpectedErrorSavingCredentials => 'Unexpected error saving credentials';

  @override
  String get unexpectedErrorUpdatingProfile => 'Unexpected error updating profile';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get unknownLabel => 'Unknown';

  @override
  String get unreadLabel => 'Unread';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread updates',
      one: '$count unread update',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Missing trip route argument.';

  @override
  String userIdLabel(Object id) {
    return 'User ID: $id';
  }

  @override
  String userPaidOwesNetLine(Object net, Object owes, Object paid) {
    return 'Paid $paid  -  Owes $owes  -  Net $net';
  }

  @override
  String userWithId(Object id) {
    return 'User $id';
  }

  @override
  String get valueLabel => 'Value';

  @override
  String get viewAllTrips => 'View all trips';

  @override
  String get viewByPersonTitle => 'View by person';

  @override
  String get whoOwesWhatSubtitle => 'Who paid and who owes.';

  @override
  String get whoOwesWhatTitle => 'Who owes what';

  @override
  String whoOwesWhatWithFilter(Object name) {
    return 'Who owes what: $name';
  }

  @override
  String get whyPaymentExistsSubtitle => 'Expense rows contributing to this transfer.';

  @override
  String get whyPaymentExistsTitle => 'Why this payment exists';

  @override
  String get youLabel => 'You';

  @override
  String get youSettledForExpense => 'You settled for this expense.';

  @override
  String youShouldPay(Object amount) {
    return 'You should pay $amount';
  }

  @override
  String youShouldReceive(Object amount) {
    return 'You should receive $amount';
  }

  @override
  String get yourShare => 'Your share';

  @override
  String get yourTrips => 'Your trips';

  @override
  String get homeYourActiveTrips => 'Your active trips';

  @override
  String get quickSplitsTitle => 'Quick splits';

  @override
  String get homeYourQuickSplits => 'Your quick splits';

  @override
  String get quickSplitLabel => 'Quick split';

  @override
  String get quickSplitTargetHint => 'Not part of a trip';

  @override
  String get expenseTargetTitle => 'Add to';

  @override
  String get expenseTargetChange => 'change';

  @override
  String get quickSplitSplitAction => 'Split';

  @override
  String get quickSplitAddPerson => 'Add';

  @override
  String get quickSplitAddPersonTitle => 'Add someone';

  @override
  String get quickSplitNameHint => 'Name (no app needed)';

  @override
  String get quickSplitFriendsFailed => 'Couldn\'t load friends. You can still add a name.';

  @override
  String get quickSplitNeedTwoPeople => 'Add at least one more person.';

  @override
  String get quickSplitShareResult => 'Share result';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Total $amount, paid by $name';
  }

  @override
  String get quickSplitShareFailed => 'Couldn\'t share.';

  @override
  String get quickSplitShareLinkTitle => 'Share a link';

  @override
  String get quickSplitShareLinkBody => 'Anyone with the link can see this bill: who paid and each person\'s part. They don\'t need the app. The link works for 90 days.';

  @override
  String get quickSplitShareIncludeReceipt => 'Include the receipt photo';

  @override
  String get quickSplitShareLinkAction => 'Share link';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Shared by link until $date';
  }

  @override
  String get quickSplitStopSharing => 'Stop sharing';

  @override
  String get quickSplitStopSharingDone => 'The link no longer works.';

  @override
  String get quickSplitStopSharingFailed => 'Couldn\'t stop sharing.';

  @override
  String quickSplitPaidBy(String name) {
    return 'paid by $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'of $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'your part $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Add to a trip';

  @override
  String get quickSplitAddToTripHint => 'Becomes a trip expense';

  @override
  String get quickSplitAddToTripOnlyPayer => 'Only the person who paid can add it to a trip.';

  @override
  String get quickSplitNoActiveTrip => 'You have no active trip.';

  @override
  String get quickSplitStillListed => 'Added to the trip, but it\'s still in Quick splits.';

  @override
  String get quickSplitDeleteTitle => 'Delete quick split?';

  @override
  String get quickSplitDeleteMessage => 'It disappears for everyone in it.';

  @override
  String get quickSplitDeleted => 'Quick split deleted';

  @override
  String get quickSplitsEmpty => 'Quick splits you\'re in show up here.';

  @override
  String get quickSplitsLoadFailed => 'Couldn\'t load quick splits.';

  @override
  String get quickSplitsOffline => 'Quick splits need internet.';

  @override
  String get quickSplitsShowMore => 'Show more';

  @override
  String get receiptButtonTooltip => 'Scan or pick a receipt';

  @override
  String get scanReceiptAction => 'Scan receipt';

  @override
  String get homeYourArchivedTrips => 'Your archived trips';

  @override
  String get authIntroSplitSmarter => 'Split smarter.';

  @override
  String get authIntroTravelFree => 'Travel free.';

  @override
  String get authIntroTrackSharedCostsAcrossCurrenciesSettleInstantlyNo => 'Track shared costs across currencies and settle up instantly - no awkward IOUs.';

  @override
  String get authIntroPlanTogether => 'Plan together.';

  @override
  String get authIntroPayClearly => 'Pay clearly.';

  @override
  String get authIntroCreateTripsSecondsAddFriendsKeepEveryExpense => 'Create trips in seconds, add friends, and keep every expense transparent for everyone.';

  @override
  String get authIntroSettleFast => 'Settle fast.';

  @override
  String get authIntroStayFriends => 'Stay friends.';

  @override
  String get authIntroFromSharedDinnersFullTripsSplytoKeepsBalances => 'From shared dinners to full trips, Splyto keeps balances fair and stress-free.';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Apple sign-in failed. Please try again.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Google sign-in failed. Please try again.';

  @override
  String get authIntroCreateAccount => 'Create your account.';

  @override
  String get authIntroChooseSign => 'Choose how you want to sign up.';

  @override
  String get authIntroContinueGoogle => 'Continue with Google';

  @override
  String get authIntroContinueApple => 'Continue with Apple';

  @override
  String get authIntroBack => 'Back';

  @override
  String get authIntroSplitSettled => 'Split settled';

  @override
  String get authIntroParis3Friends => 'Paris · 3 friends';

  @override
  String get authIntroGetStarted => 'Get started';

  @override
  String get authIntroAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get authIntroSignIn => 'Sign in';

  @override
  String get authIntroSignUpWithEmail => 'Sign up with email';

  @override
  String get authIntroOr => 'OR';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'Google sign-in did not return an id token.';

  @override
  String get authAppleSignAvailableIosDevices => 'Apple sign-in is available on iOS devices.';

  @override
  String get authAppleSignNotAvailableDevice => 'Apple sign-in is not available on this device.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'Apple sign-in did not return an identity token.';

  @override
  String get authCancel => 'Cancel';

  @override
  String get authSendLink => 'Send link';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'Email is not verified. Enter your email to request verification link.';

  @override
  String get authEmailNotVerified => 'Email not verified';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Send verification link to $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Verification link sent. Check your email.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'Could not send verification link. Please try again.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Verification email sent. Please verify your email before logging in.';

  @override
  String get authVerifyEmail => 'Verify your email';

  @override
  String get authEmailLabel => 'Email:';

  @override
  String get authClose => 'Close';

  @override
  String get authResendLink => 'Resend link';

  @override
  String get profileAppSettingsSectionTitle => 'APP SETTINGS';

  @override
  String get profileEmailVerified => 'Verified';

  @override
  String get profileEmailNotVerified => 'Not verified';

  @override
  String get profileEmailSendVerification => 'Send link';

  @override
  String get profileEmailVerificationSent => 'Verification email sent. Check your inbox.';

  @override
  String get profileAccountSectionTitle => 'ACCOUNT';

  @override
  String get profileAccountSettings => 'Account settings';

  @override
  String get profileChangePhoto => 'Change profile photo';

  @override
  String get profileAppearance => 'Appearance';

  @override
  String get profileThemeDisplayMode => 'Theme & display mode';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileDisplayLanguage => 'Display language';

  @override
  String get profileNotificationsSectionHeading => 'NOTIFICATIONS';

  @override
  String get profileAppBanners => 'In-app banners';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Show new notification banners inside app';

  @override
  String get profilePushNotificationsTitle => 'Push notifications';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Phone notifications for expenses, friends, trips and settlements';

  @override
  String get profileSupportSectionHeading => 'SUPPORT';

  @override
  String get profileContactUs => 'Contact us';

  @override
  String get profileReportBugSuggestion => 'Report bug / Suggestion';

  @override
  String get profileRateSplyto => 'Rate Splyto';

  @override
  String get profileLeaveStoreRating => 'Leave a store rating';

  @override
  String get profileSecuritySectionHeading => 'SECURITY';

  @override
  String get profileAccountAndSecurity => 'Account and security';

  @override
  String get profileHelpTitle => 'Help';

  @override
  String get profileChangePassword => 'Change password';

  @override
  String get profileUpdateAccountPassword => 'Update account password';

  @override
  String get profileDangerZoneSectionHeading => 'DANGER ZONE';

  @override
  String get profileManageAccountAccess => 'Manage account access';

  @override
  String get profileMadeWithLabel => 'Made with';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'Store rating action will be connected in the next step.';

  @override
  String get profileFailedSaveNotificationSettings => 'Failed to save notification settings.';

  @override
  String get profilePushNotificationsSectionTitle => 'PUSH NOTIFICATIONS';

  @override
  String get profileInAppBannersSectionTitle => 'IN-APP BANNERS';

  @override
  String get profileInAppTripMemberAddedTitle => 'Member added to trip';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Automatic settlement reminder';

  @override
  String get profileExpenseUpdates => 'Expense updates';

  @override
  String get profileExpenseAddedBannersInsideApp => 'Expense added banners inside app';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Expense added notifications to phone';

  @override
  String get profileFriendInvites => 'Friend invites';

  @override
  String get profileFriendInvitesBannersInsideApp => 'Friend request and response banners inside app';

  @override
  String get profileFriendRequestResponseNotifications => 'Friend request and response notifications';

  @override
  String get profileTripUpdates => 'Trip updates';

  @override
  String get profileTripUpdatesBannersInsideApp => 'Trip lifecycle and member status banners inside app';

  @override
  String get profileTripLifecycleMemberStatusChanges => 'Trip lifecycle and member status changes';

  @override
  String get profileSettlementUpdates => 'Settlement updates';

  @override
  String get profileSettlementUpdatesBannersInsideApp => 'Marked sent and confirmed payment banners inside app';

  @override
  String get profileMarkedSentConfirmedPaymentUpdates => 'Marked sent and confirmed payment updates';

  @override
  String get profileRemoveImage => 'Remove image';

  @override
  String get profileAddDetailsAttachScreenshotBeforeSending => 'Add details or attach screenshot before sending';

  @override
  String get profileCouldNotOpenWebsite => 'Could not open website.';

  @override
  String get profileOpenWebsiteQuestion => 'Open website?';

  @override
  String get profileOpenPortfolioAction => 'Open portfolio.egm.lv';

  @override
  String get profileImageFormatNotSupportedDevicePleaseChooseJpg => 'This image format is not supported on this device. Please choose JPG or PNG.';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'A valid account email is required to change your password. Contact support if your email is missing or incorrect.';

  @override
  String get profileEditDeletionLinkSentEmail => 'Deletion link sent to your email.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'Could not send deletion link. Please try again.';

  @override
  String get profileEditEnterCurrentPasswordChangeEmail => 'Enter current password to change email.';

  @override
  String get profileEditVerificationWasSentNewEmailSecurityNoticeWas => 'Verification was sent to the new email. Security notice was sent to your current email.';

  @override
  String get profileEditOverviewCurrency => 'Your currency';

  @override
  String get profileEditPaymentMethod => 'Payment method';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Bank transfer, Revolut, PayPal.me';

  @override
  String get profileEditEnterPasswordOptionalGoogleApple => 'Enter your password (optional for Google/Apple)';

  @override
  String get profileEditSendDeletionLinkEmail => 'Send deletion link to email';

  @override
  String get profileEditBackProfile => 'Back to profile';

  @override
  String get profileEditSetValidEmailProfileChangingPassword => 'Set a valid email in profile before changing password.';

  @override
  String get profileEditPasswordUpdated => 'Password updated.';

  @override
  String get profileEditFailedUpdatePassword => 'Failed to update password.';

  @override
  String profileEditEmail(Object email) {
    return 'Account: $email';
  }

  @override
  String get profileEditPrimary => 'Primary';

  @override
  String get profileEditSearchCurrency => 'Search currency';

  @override
  String get profileEditNoCurrenciesFound => 'No currencies found';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Your share on Home is also totalled in this currency, and new trips start in it.';

  @override
  String get profileEditPaymentInfoUpdated => 'Payment info updated.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Could not save payment info. Please try again.';

  @override
  String get profileEditCurrentPassword => 'Current password';

  @override
  String get profileEditBankTransferIbanSwift => 'Bank transfer (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'paypal.me link';

  @override
  String get profileEditChoosePaymentMethod => 'Choose payment method';

  @override
  String get profileEditTapChange => 'Tap to change';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'For UK transfers, sort code must be 6 digits and account number 8 digits.';

  @override
  String get profileEditPaymentInfo => 'Payment info';

  @override
  String get profileEditSaveDetails => 'Save details';

  @override
  String get profileEditBankRegion => 'Bank region';

  @override
  String get profileEditEurope => 'Europe';

  @override
  String get profileEditSortCode => 'Sort code';

  @override
  String get profileEditExample112233 => 'Example: 112233';

  @override
  String get profileEditNumber => 'Account number';

  @override
  String get profileEdit8Digits => '8 digits';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'For UK domestic transfers use sort code + account number.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Example: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 or 11 chars';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'Account holder name is taken from profile full name.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/username or username';

  @override
  String get profileEditRevolut => 'Revolut';

  @override
  String get profileEditPaypalMe => 'PayPal.me';

  @override
  String get profileEditWise => 'Wise';

  @override
  String get profileEditWisePayUsername => 'wise.com/pay/me/username';

  @override
  String get profileEditUk => 'UK';

  @override
  String get profileEditIbanLabel => 'IBAN';

  @override
  String get profileEditBicSwiftLabel => 'BIC / SWIFT';

  @override
  String get profileEditRevolutMe => 'Revolut.me';

  @override
  String get imageCropperAdjustAvatar => 'Adjust avatar';

  @override
  String get imageCropperAdjustTripImage => 'Adjust trip image';

  @override
  String get receiptCropHint => 'Drag the edges to frame the whole receipt.';

  @override
  String get imageCropRotate => 'Rotate photo';

  @override
  String get imageCropReset => 'Reset crop';

  @override
  String get imageCropEditAction => 'Edit crop';

  @override
  String get imageCropZoomIn => 'Zoom in';

  @override
  String get imageCropZoomOut => 'Zoom out';

  @override
  String get imageCropZoomOnly => 'Only the cropped version of this photo was saved, so you can only zoom in.';

  @override
  String get imageCropLoadFailed => 'Couldn\'t open this photo.';

  @override
  String get imageCropSaveFailed => 'Couldn\'t save the new crop. Try again.';

  @override
  String get imageCropChanged => 'This photo changed in the meantime. Close this screen and open it again.';

  @override
  String get copyAction => 'Copy';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'British Pound';

  @override
  String get currencyNameChf => 'Swiss Franc';

  @override
  String get currencyNameNok => 'Norwegian Krone';

  @override
  String get currencyNameSek => 'Swedish Krona';

  @override
  String get currencyNameDkk => 'Danish Krone';

  @override
  String get currencyNamePln => 'Polish Zloty';

  @override
  String get currencyNameCzk => 'Czech Koruna';

  @override
  String get currencyNameHuf => 'Hungarian Forint';

  @override
  String get currencyNameRon => 'Romanian Leu';

  @override
  String get currencyNameBgn => 'Bulgarian Lev';

  @override
  String get currencyNameIsk => 'Icelandic Krona';

  @override
  String get currencyNameAll => 'Albanian Lek';

  @override
  String get currencyNameBam => 'Bosnia and Herzegovina Mark';

  @override
  String get currencyNameByn => 'Belarusian Ruble';

  @override
  String get currencyNameMdl => 'Moldovan Leu';

  @override
  String get currencyNameMkd => 'Macedonian Denar';

  @override
  String get currencyNameRsd => 'Serbian Dinar';

  @override
  String get currencyNameUah => 'Ukrainian Hryvnia';

  @override
  String get currencyNameGel => 'Georgian Lari';

  @override
  String get currencyNameTry => 'Turkish Lira';

  @override
  String get currencyNameUsd => 'US Dollar';

  @override
  String get currencyNameJpy => 'Japanese Yen';

  @override
  String get currencyNameCny => 'Chinese Yuan';

  @override
  String get currencyNameCad => 'Canadian Dollar';

  @override
  String get currencyNameAud => 'Australian Dollar';

  @override
  String get currencyNameRub => 'Russian Ruble';

  @override
  String get currencyNameMxn => 'Mexican Peso';

  @override
  String get currencyNameBrl => 'Brazilian Real';

  @override
  String get currencyNameArs => 'Argentine Peso';

  @override
  String get currencyNameClp => 'Chilean Peso';

  @override
  String get currencyNameCop => 'Colombian Peso';

  @override
  String get currencyNamePen => 'Peruvian Sol';

  @override
  String get currencyNameUyu => 'Uruguayan Peso';

  @override
  String get currencyNameBob => 'Bolivian Boliviano';

  @override
  String get currencyNamePyg => 'Paraguayan Guarani';

  @override
  String get currencyNameCrc => 'Costa Rican Colón';

  @override
  String get currencyNameDop => 'Dominican Peso';

  @override
  String get currencyNameGtq => 'Guatemalan Quetzal';

  @override
  String get currencyNamePab => 'Panamanian Balboa';

  @override
  String get currencyNameHnl => 'Honduran Lempira';

  @override
  String get currencyNameNio => 'Nicaraguan Córdoba';

  @override
  String get currencyNameJmd => 'Jamaican Dollar';

  @override
  String get currencyNameBbd => 'Barbadian Dollar';

  @override
  String get currencyNameBsd => 'Bahamian Dollar';

  @override
  String get currencyNameTtd => 'Trinidad & Tobago Dollar';

  @override
  String get currencyNameXcd => 'East Caribbean Dollar';

  @override
  String get currencyNameBzd => 'Belize Dollar';

  @override
  String get currencyNameAwg => 'Aruban Florin';

  @override
  String get currencyNameBmd => 'Bermudan Dollar';

  @override
  String get currencyNameKyd => 'Cayman Islands Dollar';

  @override
  String get currencyNameKrw => 'South Korean Won';

  @override
  String get currencyNameInr => 'Indian Rupee';

  @override
  String get currencyNameThb => 'Thai Baht';

  @override
  String get currencyNameVnd => 'Vietnamese Dong';

  @override
  String get currencyNameIdr => 'Indonesian Rupiah';

  @override
  String get currencyNameMyr => 'Malaysian Ringgit';

  @override
  String get currencyNameSgd => 'Singapore Dollar';

  @override
  String get currencyNamePhp => 'Philippine Peso';

  @override
  String get currencyNameHkd => 'Hong Kong Dollar';

  @override
  String get currencyNameTwd => 'New Taiwan Dollar';

  @override
  String get currencyNameLkr => 'Sri Lankan Rupee';

  @override
  String get currencyNameNpr => 'Nepalese Rupee';

  @override
  String get currencyNameBdt => 'Bangladeshi Taka';

  @override
  String get currencyNamePkr => 'Pakistani Rupee';

  @override
  String get currencyNameKhr => 'Cambodian Riel';

  @override
  String get currencyNameLak => 'Laotian Kip';

  @override
  String get currencyNameMmk => 'Myanmar Kyat';

  @override
  String get currencyNameMnt => 'Mongolian Tugrik';

  @override
  String get currencyNameMop => 'Macanese Pataca';

  @override
  String get currencyNameBnd => 'Brunei Dollar';

  @override
  String get currencyNameMvr => 'Maldivian Rufiyaa';

  @override
  String get currencyNameBtn => 'Bhutanese Ngultrum';

  @override
  String get currencyNameKzt => 'Kazakhstani Tenge';

  @override
  String get currencyNameUzs => 'Uzbekistani Som';

  @override
  String get currencyNameKgs => 'Kyrgystani Som';

  @override
  String get currencyNameTjs => 'Tajikistani Somoni';

  @override
  String get currencyNameAzn => 'Azerbaijani Manat';

  @override
  String get currencyNameAmd => 'Armenian Dram';

  @override
  String get currencyNameAed => 'United Arab Emirates Dirham';

  @override
  String get currencyNameSar => 'Saudi Riyal';

  @override
  String get currencyNameQar => 'Qatari Riyal';

  @override
  String get currencyNameOmr => 'Omani Rial';

  @override
  String get currencyNameKwd => 'Kuwaiti Dinar';

  @override
  String get currencyNameBhd => 'Bahraini Dinar';

  @override
  String get currencyNameJod => 'Jordanian Dinar';

  @override
  String get currencyNameIls => 'Israeli New Shekel';

  @override
  String get currencyNameLbp => 'Lebanese Pound';

  @override
  String get currencyNameIqd => 'Iraqi Dinar';

  @override
  String get currencyNameZar => 'South African Rand';

  @override
  String get currencyNameEgp => 'Egyptian Pound';

  @override
  String get currencyNameMad => 'Moroccan Dirham';

  @override
  String get currencyNameTnd => 'Tunisian Dinar';

  @override
  String get currencyNameDzd => 'Algerian Dinar';

  @override
  String get currencyNameKes => 'Kenyan Shilling';

  @override
  String get currencyNameTzs => 'Tanzanian Shilling';

  @override
  String get currencyNameUgx => 'Ugandan Shilling';

  @override
  String get currencyNameRwf => 'Rwandan Franc';

  @override
  String get currencyNameEtb => 'Ethiopian Birr';

  @override
  String get currencyNameGhs => 'Ghanaian Cedi';

  @override
  String get currencyNameNgn => 'Nigerian Naira';

  @override
  String get currencyNameXof => 'West African CFA Franc';

  @override
  String get currencyNameXaf => 'Central African CFA Franc';

  @override
  String get currencyNameMur => 'Mauritian Rupee';

  @override
  String get currencyNameScr => 'Seychellois Rupee';

  @override
  String get currencyNameNad => 'Namibian Dollar';

  @override
  String get currencyNameBwp => 'Botswanan Pula';

  @override
  String get currencyNameZmw => 'Zambian Kwacha';

  @override
  String get currencyNameMzn => 'Mozambican Metical';

  @override
  String get currencyNameAoa => 'Angolan Kwanza';

  @override
  String get currencyNameMga => 'Malagasy Ariary';

  @override
  String get currencyNameCve => 'Cape Verdean Escudo';

  @override
  String get currencyNameGmd => 'Gambian Dalasi';

  @override
  String get currencyNameNzd => 'New Zealand Dollar';

  @override
  String get currencyNameFjd => 'Fijian Dollar';

  @override
  String get currencyNameXpf => 'CFP Franc';

  @override
  String get currencyNameWst => 'Samoan Tala';

  @override
  String get currencyNameVuv => 'Vanuatu Vatu';

  @override
  String get currencyNameTop => 'Tongan Paʻanga';

  @override
  String get currencyNamePgk => 'Papua New Guinean Kina';

  @override
  String get expenseCategoryFood => 'Food';

  @override
  String get expenseCategoryGroceries => 'Groceries';

  @override
  String get expenseCategoryFuel => 'Fuel';

  @override
  String get expenseCategoryTransport => 'Transport';

  @override
  String get expenseCategoryAccommodation => 'Accommodation';

  @override
  String get expenseCategoryActivities => 'Activities';

  @override
  String get expenseCategoryTickets => 'Tickets';

  @override
  String get expenseCategoryShopping => 'Shopping';

  @override
  String get expenseCategoryParty => 'Party';

  @override
  String get expenseCategoryParking => 'Parking';

  @override
  String get expenseCategoryOther => 'Other';

  @override
  String get shellTripAlreadyInListOpened => 'Trip already in your list. Opened it for you.';

  @override
  String get shellJoinedTripFromInviteLink => 'Joined trip from invite link.';

  @override
  String get shellFailedToOpenInviteLink => 'Failed to open invite link.';

  @override
  String get shellFailedToOpenFriendLink => 'Failed to open friend link.';

  @override
  String get shellTripInviteTitle => 'Trip invite';

  @override
  String get shellNoAction => 'No';

  @override
  String get shellYesAction => 'Yes';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Only trip creator can delete this trip.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Only active trips can be deleted.';

  @override
  String shellDeleteTriplabelAllowedOnlyBeforeAnyExpensesAdded(Object tripLabel) {
    return 'Delete \"$tripLabel\"? This is allowed only before any expenses are added.';
  }

  @override
  String get shellTripDeleted => 'Trip deleted.';

  @override
  String get shellFailedToDeleteTrip => 'Failed to delete trip.';

  @override
  String get shellFailedToLoadNotifications => 'Failed to load notifications.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'New notification: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Failed to update notifications.';

  @override
  String get shellMarkAllAsReadAction => 'Mark all as read';

  @override
  String get shellNewSection => 'New';

  @override
  String get shellEarlierSection => 'Earlier';

  @override
  String get shellShowMoreEarlierAction => 'Show more earlier';

  @override
  String get shellLoadingMore => 'Loading more...';

  @override
  String get shellLoadMoreNotificationsAction => 'Load more notifications';

  @override
  String get shellTripNoLongerAvailable => 'This trip is no longer available.';

  @override
  String get shellFailedToOpenTrip => 'Failed to open trip.';

  @override
  String get pushExpenseNotFound => 'This expense is no longer in the trip.';

  @override
  String get shellYesterday => 'Yesterday';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'You are already a member of \"$tripName\". Open this trip now?\n\nInvited by: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Do you want to join trip \"$tripName\"?\n\nInvited by: $inviterName';
  }

  @override
  String tripsSelectedImage(Object arg1) {
    return 'Selected image: $arg1';
  }

  @override
  String get tripsTripImageAlreadySet => 'Trip image already set.';

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Trip created, but image upload failed.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Trip created, but image upload failed: $arg1';
  }

  @override
  String get tripsJoinTripViaInvite => 'Join trip via invite';

  @override
  String get tripsTotalTrips => 'Total trips';

  @override
  String get tripsTotalSpent => 'Total spent';

  @override
  String get tripsMixedCurrencies => 'Mixed currencies';

  @override
  String get tripsShowActive => 'Show active';

  @override
  String get tripsSeeAll => 'See all';

  @override
  String get tripsGridView => 'Grid view';

  @override
  String get tripsListView => 'List view';

  @override
  String get tripsAddNewTrip => 'Add new trip';

  @override
  String get tripsLoadMore => 'Load more';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return 'Delete \"$arg1\"? This is allowed only before any expenses are added.';
  }

  @override
  String get tripsTripDates => 'Trip dates';

  @override
  String get tripsFrom => 'From';

  @override
  String get tripsSelectDate => 'Select date';

  @override
  String get tripsTo => 'To';

  @override
  String get tripsMainCurrency => 'Main currency';

  @override
  String get tripsSelectStartDate => 'Choose when the trip starts.';

  @override
  String get tripsEndDateOptional => 'Optional';

  @override
  String get tripsClearEndDate => 'Remove end date';

  @override
  String get tripsTripEndDateMustBeOnOrAfterStartDate => 'Trip end date must be on or after start date.';

  @override
  String get tripsTripPeriodFormatIsInvalidPleasePickDatesAgain => 'Trip period format is invalid. Please pick dates again.';

  @override
  String get tripsYouAreAlreadyAMemberOfThisTrip => 'You are already a member of this trip.';

  @override
  String get tripsJoinedTripSuccessfully => 'Joined trip successfully.';

  @override
  String get tripsFailedToJoinTripFromInvite => 'Failed to join trip from invite.';

  @override
  String get tripsJoinTrip => 'Join trip';

  @override
  String get tripsPasteInviteLinkOrInviteToken => 'Paste invite link or invite token.';

  @override
  String get tripsHttpsInviteNorthSeaAbc123def4 => 'https://.../?invite=north-sea-abc123def4';

  @override
  String get tripsEnterAValidInviteLinkOrToken => 'Enter a valid invite link or token.';

  @override
  String get tripsClipboardIsEmpty => 'Clipboard is empty.';

  @override
  String get tripsPaste => 'Paste';

  @override
  String get tripsJoin => 'Join';

  @override
  String get workspaceTripMembers => 'Trip members';

  @override
  String get workspaceFailedToLoadFriends => 'Failed to load friends.';

  @override
  String get workspaceFailedToGenerateInviteLink => 'Failed to generate invite link.';

  @override
  String get workspaceInviteLink => 'Invite link';

  @override
  String get workspaceGeneratingInviteLink => 'Generating invite link...';

  @override
  String get workspaceInviteLinkUnavailable => 'Invite link unavailable.';

  @override
  String get workspaceCopyInviteLink => 'Copy invite link';

  @override
  String get workspaceInviteLinkCopied => 'Invite link copied.';

  @override
  String workspaceExpiresUtc(Object arg1) {
    return 'Expires: $arg1 UTC';
  }

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'No friends available. Add friends first.';

  @override
  String get workspaceSettle => 'Settle';

  @override
  String get workspaceOwesToTheGroup => 'Owes to the group';

  @override
  String get workspaceGetsBackFromGroup => 'Gets back from group';

  @override
  String get workspaceShowingTop4ByBalanceDifference => 'Showing top 4 by balance difference.';

  @override
  String get workspaceOpenFlow => 'Details';

  @override
  String get workspaceFriend => 'Friend';

  @override
  String get workspaceSettlementTransfer => 'Settlement transfer';

  @override
  String get workspaceCompleted => 'Completed';

  @override
  String get workspaceWaitingForConfirmation => 'Waiting for confirmation';

  @override
  String get workspaceWaitingForPayment => 'Waiting for payment';

  @override
  String get workspaceActionNeeded => 'Action needed';

  @override
  String workspacePaymentSToMarkAsSentToConfirmAsReceived(Object arg1, Object arg2) {
    return '$arg1 payment(s) to mark as sent, $arg2 to confirm as received.';
  }

  @override
  String get workspaceReadyToSettle => 'Ready to settle';

  @override
  String get workspaceAllMembersAreReadyYouCanStartSettlements => 'All members are ready. You can start settlements.';

  @override
  String get workspaceWaitingForEveryoneToMarkReady => 'Waiting for everyone to mark ready.';

  @override
  String get workspaceIMReady => 'I\'m ready';

  @override
  String get workspaceConfirmThatYouAddedAllYourExpenses => 'Confirm that you added all your expenses.';

  @override
  String get workspaceFinishButtonUnlocksOnceEveryoneMarksReady => 'Finish button unlocks once everyone marks ready.';

  @override
  String get workspaceGetsBackFromTheGroup => 'Gets back from the group';

  @override
  String get workspaceSettledWithTheGroup => 'Settled with the group';

  @override
  String get workspaceTotalPaid => 'Total Paid';

  @override
  String get workspaceTotalOwes => 'Total Owes';

  @override
  String get workspaceTransactionHistory => 'Transaction history';

  @override
  String get workspaceNoTransactionsYetForThisMember => 'No transactions yet for this member.';

  @override
  String workspaceSettlements(Object arg1) {
    return 'Settlements: $arg1';
  }

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'All members must mark ready before starting settlements.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'You marked yourself ready to settle.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Ready-to-settle mark removed.';

  @override
  String get workspaceReminderSent => 'Reminder sent.';

  @override
  String get workspaceInviteLinkOrAddFromFriends => 'Invite link or add from friends';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Only trip creator can edit this trip.';

  @override
  String get workspaceTripUpdated => 'Trip updated.';

  @override
  String get workspaceFailedToUpdateTrip => 'Failed to update trip.';

  @override
  String get workspaceNoMembersSelectedYet => 'No members selected yet.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'No internet. Expense will be saved without receipt image.';

  @override
  String get workspaceRandomPicker => 'Random picker';

  @override
  String get workspaceCurrency => 'Currency';

  @override
  String get workspaceCategory => 'Category';

  @override
  String get workspaceCustomCategory => 'Custom category';

  @override
  String get workspaceCategoryName => 'Category name';

  @override
  String get workspaceApartmentRentParkingEtc => 'Apartment rent, parking, etc.';

  @override
  String get workspaceEnterACustomCategory => 'Enter a custom category.';

  @override
  String get workspacePickAnExpenseCategory => 'Pick an expense category.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'Category must be at least 2 characters.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'Category must be up to 64 characters.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'Percentage split must total 100%.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Shares must be greater than 0 for all participants.';

  @override
  String get workspaceTotalAmount => 'Total amount';

  @override
  String get workspaceOriginal => 'Original';

  @override
  String get workspaceTotalCost => 'Total cost';

  @override
  String workspaceStarted(Object arg1) {
    return 'Started $arg1';
  }

  @override
  String workspaceEnded(Object arg1) {
    return 'Ended $arg1';
  }

  @override
  String get workspaceArchivedTrip => 'Archived trip';

  @override
  String get workspaceActiveTrip => 'Active trip';

  @override
  String get workspaceMemberProfile => 'Member profile';

  @override
  String get workspaceTripOwner => 'Trip owner';

  @override
  String get workspaceMember => 'Member';

  @override
  String get workspaceReadyForSettlement => 'Ready for settlement';

  @override
  String get workspaceNotReadyForSettlement => 'Not ready for settlement';

  @override
  String get workspaceBankDetails => 'Bank details';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'IBAN and payout details will be added here in a next update.';

  @override
  String get workspacePaymentDetails => 'Payment details';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'This member has not added payout details yet.';

  @override
  String get workspaceBankTransfer => 'Bank transfer';

  @override
  String get workspaceHolder => 'Holder';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'Could not open payment link.';

  @override
  String get workspaceTripActivity => 'Trip activity';

  @override
  String get workspacePaidExpenses => 'Paid expenses';

  @override
  String get workspacePaidTotal => 'Paid total';

  @override
  String get workspaceInvolvedIn => 'Involved in';

  @override
  String get workspaceCurrentTrip => 'Current trip';

  @override
  String get workspaceCommonTrips => 'Common trips';

  @override
  String get workspaceLoadingCommonTrips => 'Loading common trips...';

  @override
  String get workspaceNoCommonTripsFoundYet => 'No common trips found yet.';

  @override
  String get workspaceCouldNotLoadAllCommonTripsShowingCurrentOne => 'Could not load all common trips. Showing current one.';

  @override
  String get workspaceMembers => 'members';

  @override
  String get workspaceExpense => 'Expense';

  @override
  String get workspacePaid => 'paid';

  @override
  String get workspaceLoadingMoreExpenses => 'Loading more expenses...';

  @override
  String get workspaceScrollDownToLoadMore => 'Scroll down to load more';

  @override
  String get workspaceTripFinished => 'Trip finished';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'Settlements are unlocked for this trip.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Finish trip to start settlements.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 marked transfer as sent.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Waiting for $arg1 to mark as paid.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 confirmed receiving the payment.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Waiting for $arg1 to confirm.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'All trip settlements are fully completed.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Final state after all transfers are confirmed.';

  @override
  String get workspaceSettlementFlow => 'Settlement flow';

  @override
  String get workspaceActions => 'Actions';

  @override
  String get workspaceQuickPay => 'Quick pay';

  @override
  String get workspacePayWithRevolut => 'Pay with Revolut';

  @override
  String get workspacePayWithPaypal => 'Pay with PayPal';

  @override
  String get workspacePayWithWise => 'Pay with Wise';

  @override
  String get workspaceTransferIsConfirmed => 'Transfer is confirmed.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Waiting for the other member to complete the next step.';

  @override
  String get workspaceSendReminder => 'Send reminder';

  @override
  String get workspaceInProgress => 'In progress';

  @override
  String get workspaceTimeUnknown => 'Time unknown';

  @override
  String get workspaceRemind => 'Remind';

  @override
  String get workspaceYourPosition => 'Your position';

  @override
  String get workspaceRecentActivity => 'Recent activity';

  @override
  String get workspaceNoRecentActivityYet => 'No recent activity yet.';

  @override
  String get workspaceAddAtLeastOneMemberToStartSplittingExpenses => 'Add at least one member to start splitting expenses.';

  @override
  String get workspaceMarkYourselfReadyToSettleAfterAddingAllYourExpenses => 'Mark yourself ready to settle after adding all your expenses.';

  @override
  String workspaceWaitingForMemberSToMarkReady(Object arg1) {
    return 'Waiting for $arg1 member(s) to mark ready.';
  }

  @override
  String get workspaceAllMembersAreReadyYouCanFinishTheTripAnd => 'All members are ready. You can finish the trip and start settlements.';

  @override
  String get workspaceAllMembersAreReadyWaitingForTheTripOwnerTo => 'All members are ready. Waiting for the trip owner to start settlements.';

  @override
  String workspaceSettlementInProgressConfirmed(Object arg1, Object arg2) {
    return 'Settlement in progress: $arg1/$arg2 confirmed.';
  }

  @override
  String get workspaceNoActionsPendingThisTripIsSettled => 'No actions pending. This trip is settled.';

  @override
  String get workspaceNoActionsNeededRightNow => 'No actions needed right now.';

  @override
  String workspaceYouShouldReceive(Object arg1) {
    return 'You should receive $arg1.';
  }

  @override
  String workspaceYouShouldPay(Object arg1) {
    return 'You should pay $arg1.';
  }

  @override
  String get workspaceYouAreCurrentlySettledInThisTrip => 'You are currently settled in this trip.';

  @override
  String get workspaceUnknownTime => 'Unknown time';

  @override
  String get workspaceJustNow => 'Just now';

  @override
  String workspaceMinAgo(Object arg1) {
    return '$arg1 min ago';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return '$arg1 h ago';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return '$arg1 d ago';
  }

  @override
  String get friendsRemoveFriend => 'Remove friend';

  @override
  String get friendsRemoveThisFriend => 'Remove this friend?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 will be removed from your friends list. You can add them again later.';
  }

  @override
  String get friendsContinue => 'Continue';

  @override
  String get friendsFriendRemoved => 'Friend removed.';

  @override
  String get friendsCouldNotRemoveFriend => 'Could not remove friend.';

  @override
  String get friendsFriendProfile => 'Friend profile';

  @override
  String get friendsMoreActions => 'More actions';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'This friend has not added payout details yet.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'Could not load common trips right now.';

  @override
  String get friendsFinished => 'Finished';

  @override
  String friendsTrip(Object arg1) {
    return 'Trip #$arg1';
  }

  @override
  String friendsMembers(Object arg1) {
    return '$arg1 members';
  }

  @override
  String get friendsNoDate => 'No date';

  @override
  String get friendsIncomingRequests => 'INCOMING REQUESTS';

  @override
  String get friendsSentInvites => 'SENT INVITES';

  @override
  String get friendsMyFriends => 'MY FRIENDS';

  @override
  String get friendsRequests => 'Requests';

  @override
  String get friendsIncoming => 'Incoming';

  @override
  String get friendsIncomingRequestSubtitle => 'wants to be friends';

  @override
  String get friendsOutgoingInviteSubtitle => 'Invite sent';

  @override
  String get friendsNoPendingActivity => 'No friend requests';

  @override
  String friendsInviteSentTo(Object arg1) {
    return 'Invite sent to $arg1.';
  }

  @override
  String get friendsNoIncomingRequests => 'No incoming requests';

  @override
  String get friendsDecline => 'Decline';

  @override
  String get friendsAccept => 'Accept';

  @override
  String get friendsNoSentInvites => 'No sent invites';

  @override
  String get friendsNoFriendsYet => 'No friends yet';

  @override
  String get friendsScrollDownToLoadMoreFriends => 'Scroll down to load more friends.';

  @override
  String get friendsUser => 'User';

  @override
  String get friendsSearchUsers => 'Search users';

  @override
  String get friendsFindByNameOrEmailAndSendInvite => 'Find by name or email and send invite';

  @override
  String get friendsScanQr => 'Scan QR';

  @override
  String get friendsScanAnotherUserToAddFriend => 'Scan another user to add friend';

  @override
  String get friendsMyQr => 'My QR';

  @override
  String get friendsShowOrShareYourQrCode => 'Show or share your QR code';

  @override
  String get friendsScanFriendQrTitle => 'Scan Friend QR';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Place friend QR code inside the frame';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Hold QR inside the frame';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return 'Add $arg1 as friend?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 will receive your friend request.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return 'Accept $arg1\'s friend request?';
  }

  @override
  String get friendsMyFriendQrTitle => 'My Friend QR';

  @override
  String get friendsOpenFriendsScanQrOnAnotherPhoneAndScanThisCode => 'Scan this QR or share the link to add me on Splyto.';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Add me on Splyto.';

  @override
  String get friendsTripSplitFriendCode => 'Splyto friend link';

  @override
  String get shareAction => 'Share';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'QR code is not a valid friend code.';

  @override
  String get friendsYouCannotAddYourself => 'You cannot add yourself.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'This user is already in your friends list.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'Invite to this user is already sent.';

  @override
  String get friendsFriendRequestProcessed => 'Friend request processed.';

  @override
  String get friendsFailedToProcessFriendQr => 'Failed to process friend QR.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Could not load your user profile.';

  @override
  String get friendsMyProfile => 'My profile';

  @override
  String get friendsUnexpectedErrorLoadingFriends => 'Unexpected error loading friends.';

  @override
  String get friendsFriendAdded => 'Friend added.';

  @override
  String get friendsRequestDeclined => 'Request declined.';

  @override
  String get friendsFailedToUpdateRequest => 'Failed to update request.';

  @override
  String get friendsCancelInvite => 'Cancel invite';

  @override
  String friendsCancelInviteTo(Object arg1) {
    return 'Cancel invite to $arg1?';
  }

  @override
  String get friendsKeep => 'Keep';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Invite to $arg1 cancelled.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Failed to cancel invite.';

  @override
  String get analyticsOther => 'Other';

  @override
  String get analyticsSelectATripForAnalytics => 'Select a trip for analytics';

  @override
  String analyticsMembers(Object arg1, Object arg2, Object arg3, Object arg4) {
    return '$arg1 • $arg2 members • $arg3 • $arg4';
  }

  @override
  String get analyticsDailySpending => 'Daily spending';

  @override
  String get analyticsMyDaily => 'My daily';

  @override
  String get analyticsGroupDaily => 'Group daily';

  @override
  String get analyticsByMember => 'By Member';

  @override
  String get analyticsShowLess => 'Show less';

  @override
  String get analyticsByCategory => 'By Category';

  @override
  String get analyticsQuickInsights => 'Quick insights';

  @override
  String analyticsBiggestExpense(Object arg1, Object arg2) {
    return 'Biggest expense: $arg1 ($arg2)';
  }

  @override
  String analyticsTopSpender(Object arg1, Object arg2) {
    return 'Top spender: $arg1 ($arg2)';
  }

  @override
  String analyticsHighestGroupDay(Object arg1, Object arg2) {
    return 'Highest group day: $arg1 ($arg2)';
  }

  @override
  String get analyticsNoDates => 'No dates';

  @override
  String get friendsSearchFailedTryAgain => 'Search failed. Try again.';

  @override
  String get friendsFailedToSendInvite => 'Failed to send invite.';

  @override
  String get friendsAddFriend => 'Add friend';

  @override
  String get friendsSearchByNameOrEmail => 'Search by name or email';

  @override
  String get friendsTypeAtLeast2CharactersToSearch => 'Type at least 2 characters to search.';

  @override
  String get friendsNoUsersFound => 'No users found';

  @override
  String get friendsInviteAction => 'Invite';

  @override
  String get workspacePaidForGroup => 'Paid for group';

  @override
  String workspacePaidForGroupDate(Object arg1) {
    return 'Paid for group • $arg1';
  }

  @override
  String get workspaceShareOfExpense => 'Share of expense';

  @override
  String workspaceShareOfExpenseDate(Object arg1) {
    return 'Share of expense • $arg1';
  }

  @override
  String get paymentHolderNameCopied => 'Holder name copied.';

  @override
  String get paymentIbanCopied => 'IBAN copied.';

  @override
  String get paymentSwiftCopied => 'SWIFT copied.';

  @override
  String get paymentRevtagCopied => 'Revtag copied.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Could not copy to clipboard.';

  @override
  String get paymentCopied => 'Copied.';

  @override
  String get paymentRequestAction => 'Request payment';

  @override
  String get paymentRecordAction => 'Record payment';

  @override
  String get paymentRequestSheetTitle => 'Request payment';

  @override
  String get paymentRecordSheetTitle => 'Record payment';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Ask $arg1 to pay an amount they currently owe you.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Use this after you paid $arg1 outside Splyto. They will confirm receiving it.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Maximum $arg1';
  }

  @override
  String get paymentNoteHint => 'Bank transfer, Revolut, cash...';

  @override
  String get paymentAmountPositiveError => 'Amount must be greater than zero.';

  @override
  String get paymentAmountTooHighError => 'Amount cannot be higher than the outstanding balance.';

  @override
  String get paymentRequestCreated => 'Payment request sent.';

  @override
  String get paymentRecordedWaiting => 'Payment recorded. Waiting for confirmation.';

  @override
  String get paymentConfirmTitle => 'Confirm payment';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Confirm that you received $arg1 from $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Payment confirmed.';

  @override
  String get paymentCancelRecordTitle => 'Cancel payment record';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'Cancel the $arg1 payment mark to $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Payment record cancelled.';

  @override
  String get paymentNotReceivedTitle => 'Payment not received';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'Mark the $arg1 payment from $arg2 as not received?';
  }

  @override
  String get paymentMarkedNotReceived => 'Payment marked as not received.';

  @override
  String get paymentActivityTitle => 'Payment activity';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return '$arg1 open payment requests';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return '$arg1 payments awaiting confirmation';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Recorded payments';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 requested payment from $arg2';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 paid $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Payment requested';

  @override
  String get paymentAwaitingConfirmationStatus => 'Awaiting confirmation';

  @override
  String get paymentReviewRequestAction => 'Review request';

  @override
  String get paymentViewDetailsAction => 'Payment details';

  @override
  String get paymentMarkPaidAction => 'I have paid';

  @override
  String get paymentDeclineAction => 'Decline';

  @override
  String get paymentRequestReviewTitle => 'Payment request';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 requested $arg2 from you. Pay outside Splyto, then mark it as paid.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Mark request as paid?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Confirm only after you have paid $arg1 to $arg2 outside Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Marked as paid. Waiting for confirmation.';

  @override
  String get paymentRequestCancelTitle => 'Cancel payment request?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Cancel your $arg1 request to $arg2?';
  }

  @override
  String get paymentRequestCancelled => 'Payment request cancelled.';

  @override
  String get paymentRequestDeclineTitle => 'Decline payment request?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Decline the $arg1 request from $arg2? They will be notified.';
  }

  @override
  String get paymentRequestDeclined => 'Payment request declined.';

  @override
  String get paymentPendingBeforeFinish => 'Resolve open payment requests and unconfirmed payments before final settlement.';

  @override
  String get paymentFinishBlockedByPending => 'Finish unlocks after payment requests and unconfirmed payments are resolved.';

  @override
  String get notificationPaymentRequestedTitle => 'Payment requested';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 requested $arg2 from you.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'You received a payment request.';

  @override
  String get notificationPaymentRequestSentTitle => 'Requested payment sent';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 marked your $arg2 payment request as paid.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Your payment request was marked as paid.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Payment request cancelled';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 cancelled the $arg2 payment request.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'A payment request was cancelled.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Payment request declined';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 declined your $arg2 payment request.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Your payment request was declined.';

  @override
  String get notificationPaymentSentTitle => 'Payment marked as sent';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 marked $arg2 as paid to you.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'A payment was marked as sent to you.';

  @override
  String get notificationPaymentConfirmedTitle => 'Payment confirmed';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 confirmed receiving $arg2 from you.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Your payment was confirmed.';

  @override
  String get notificationPaymentCancelledTitle => 'Payment cancelled';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 cancelled the $arg2 payment mark.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'A payment mark was cancelled.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Payment not received';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 marked the $arg2 payment as not received.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'A payment was marked as not received.';

  @override
  String get quickStartTitle => 'Quick Start';

  @override
  String get quickStartCreateTitle => 'Solo or with friends';

  @override
  String get quickStartCreateBody => 'Create a trip for yourself or a group. Add friends with a link or QR code and invite them in.';

  @override
  String get quickStartInviteTitle => 'Travel together or solo';

  @override
  String get quickStartInviteBody => 'Invite friends to share your trip, or start a personal trip on your own.';

  @override
  String get quickStartExpenseTitle => 'Expenses in many currencies';

  @override
  String get quickStartExpenseBody => 'Choose who paid and how to split. Other currencies convert at the rate from the purchase date, even if you add them later.';

  @override
  String get quickStartSettleTitle => 'Settle up easily';

  @override
  String get quickStartSettleBody => 'See who owes whom, pay your own way and confirm it in the app.';

  @override
  String get quickStartAnalyticsTitle => 'Budget and spending';

  @override
  String get quickStartAnalyticsBody => 'Set a budget for your trip or group, then see spending by category, trip and day.';

  @override
  String get quickStartMapTitle => 'Keep your places';

  @override
  String get quickStartMapBody => 'Add the cities you’ve visited to your private travel map. Only you can see it.';

  @override
  String get quickStartLiveTitle => 'Find each other';

  @override
  String get quickStartLiveBody => 'On group trips, share your live location for the time you choose. Trip members can see it, and you can stop anytime.';

  @override
  String get quickStartNext => 'Next';

  @override
  String get quickStartBack => 'Back';

  @override
  String get quickStartSkip => 'Skip';

  @override
  String get quickStartCreateAction => 'Create trip';

  @override
  String get quickStartSignUpAction => 'Sign up';

  @override
  String get quickStartClose => 'Close Quick Start';

  @override
  String get quickStartSubtitle => 'See how trips and expenses work';

  @override
  String quickStartStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get workspaceTripTotal => 'Trip total';

  @override
  String get workspacePersonalTotal => 'Total spent';

  @override
  String get workspaceBalanceEven => 'Your balance is even';

  @override
  String workspaceBalanceOwe(String amount) {
    return 'You owe $amount';
  }

  @override
  String workspaceBalanceReceive(String amount) {
    return 'You get back $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return '$count members';
  }

  @override
  String get workspaceSearchExpenses => 'Search expenses';

  @override
  String get workspaceExpensesToday => 'Today';

  @override
  String get workspaceClearSearch => 'Clear search';

  @override
  String get workspaceSearchLoadedHint => 'Search covers loaded expenses. Load more to include older expenses.';

  @override
  String get workspaceNoExpenseMatches => 'No matching expenses';

  @override
  String get workspaceNoExpenseMatchesBody => 'Try another search or clear it to see all loaded expenses.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Add your first expense to start tracking your spending.';

  @override
  String get workspaceEmptyGroupExpenses => 'Add your first shared expense to see everyone’s share.';

  @override
  String get workspaceLoadMoreExpenses => 'Load more expenses';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Original amount: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return '$count comments';
  }

  @override
  String get workspaceExpenseActions => 'Expense actions';

  @override
  String get workspaceLoadErrorTitle => 'Could not load this trip';

  @override
  String get workspaceCachedWarning => 'Showing saved data. It may be out of date.';

  @override
  String get workspaceActivityTab => 'Activity';

  @override
  String get workspaceLoadingTrip => 'Loading trip';

  @override
  String get workspaceRefreshFailed => 'Refresh failed';

  @override
  String get expenseDetailsTitle => 'Expense details';

  @override
  String get expenseQuickCategories => 'Quick categories';

  @override
  String get expenseReceiptUploading => 'Uploading receipt…';

  @override
  String get expenseReceiptUploadOnSave => 'Receipt will upload when you save.';

  @override
  String get expenseCommentsLoadFailed => 'Could not load comments. Try again.';

  @override
  String get expenseReplyAction => 'Reply';

  @override
  String get expenseReplyHint => 'Write a reply…';

  @override
  String expenseReplyTo(String name) {
    return 'Reply to $name';
  }

  @override
  String get balanceEmptyBody => 'Balances appear after expenses are added.';

  @override
  String get balanceAfterPayments => 'Balances include confirmed payments.';

  @override
  String get balanceExpenseShare => 'Expense share';

  @override
  String get balanceHistoryScope => 'Loaded expenses and confirmed payments. This list may not include the entire trip history.';

  @override
  String balancePaymentTo(String name) {
    return 'Payment to $name';
  }

  @override
  String balancePaymentFrom(String name) {
    return 'Payment from $name';
  }

  @override
  String get settlementEmptyActive => 'Mark everyone ready before starting final settlements.';

  @override
  String get settlementEmptyClosed => 'No transfers are listed for this trip.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return '$count of $total transfers confirmed';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count of $total members ready';
  }

  @override
  String get settlementMemberReady => 'Ready';

  @override
  String get settlementMemberNotReady => 'Not ready';

  @override
  String get settlementSuggested => 'Suggested transfer';

  @override
  String get activityLoadFailed => 'Could not refresh activity. Any visible entries may be out of date.';

  @override
  String get activityMember => 'Trip member';

  @override
  String get friendsEmptyBody => 'Find a friend by name or email, or use a QR code.';

  @override
  String get friendsDeclineAction => 'Decline';

  @override
  String get friendsLoading => 'Loading friends';

  @override
  String friendsCommonTripsCount(int count) {
    return 'Shared trips: $count';
  }

  @override
  String get memberActivityScope => 'Based on loaded expenses; this may not cover the whole trip.';

  @override
  String get sharedTripsLoadedLimit => 'Showing up to 20 shared trips.';

  @override
  String get memberRemoveTitle => 'Remove member?';

  @override
  String memberRemoveBody(String name) {
    return 'Remove $name from this trip? This is only possible if they have no expenses, settlements or balances.';
  }

  @override
  String get memberRemoveAction => 'Remove from trip';

  @override
  String memberRemoved(String name) {
    return '$name removed from trip.';
  }

  @override
  String get profilePaymentNotAdded => 'Not added yet';

  @override
  String get friendRelationshipLabel => 'Friend';

  @override
  String get sharedTripsEmptyBody => 'Trips you both join will appear here.';

  @override
  String get analyticsAllTrips => 'All trips';

  @override
  String get analyticsByTrip => 'By trip';

  @override
  String get analyticsYourSpending => 'Your spending';

  @override
  String get analyticsActiveArchived => 'Active & archived trips';

  @override
  String get analyticsTrips => 'Trips';

  @override
  String get analyticsAveragePerTrip => 'Average per trip';

  @override
  String get analyticsPaidByMember => 'Paid by member';

  @override
  String get analyticsYouPaid => 'You paid';

  @override
  String get analyticsYouGetBack => 'You get back';

  @override
  String get analyticsYouOwe => 'You owe';

  @override
  String get analyticsPaidForOthers => 'Paid for others';

  @override
  String get analyticsOthersPaidForYou => 'Others paid for you';

  @override
  String get analyticsParticipants => 'Participants';

  @override
  String get analyticsYourCategories => 'Your spending by category';

  @override
  String get analyticsTripTotalByCategory => 'Trip total by category';

  @override
  String get analyticsLargestShares => 'Your largest shares';

  @override
  String get analyticsLargestExpenses => 'Largest expenses';

  @override
  String get analyticsSpendingByTrip => 'Your spending by trip';

  @override
  String get analyticsEmptyTitle => 'No spending yet';

  @override
  String get analyticsEmptyBody => 'Your spending will appear here when you add expenses to a trip.';

  @override
  String get analyticsPeriodEmptyBody => 'There are no expenses for this view. Try another trip or period.';

  @override
  String get analyticsLoadFailed => 'Could not load the complete spending report. Please try again.';

  @override
  String get analyticsLastLoaded => 'Showing the last successfully loaded report.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '$count expense',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Trip options';

  @override
  String get editTripAction => 'Edit trip';

  @override
  String get deleteTripAction => 'Delete trip';

  @override
  String get inviteTripMembersAction => 'Invite members';

  @override
  String get tripCoverPhoto => 'Cover photo';

  @override
  String get tripInviteLaterHint => 'You can invite people after creating the trip.';

  @override
  String get inviteClipboardFailed => 'Could not access the clipboard. Try again.';

  @override
  String get friendInviteToTrip => 'Invite to trip';

  @override
  String get friendChooseTrip => 'Choose a trip';

  @override
  String get friendNoInvitableTrips => 'No available trips. You can invite friends to active group trips you manage, unless they are already members or have a pending invitation.';

  @override
  String get friendTripInviteSent => 'Invitation sent.';

  @override
  String get friendTripUnavailable => 'This trip is no longer available for this action. Refresh and try again.';

  @override
  String get friendTripActionFailed => 'Could not complete this action. Try again.';

  @override
  String get profileContactDescription => 'Have a problem, a suggestion or a question about Splyto? Email us — we’d be happy to help.';

  @override
  String get profileContactEmailAction => 'Write an email';

  @override
  String get profileContactEmailUnavailable => 'Could not open an email app. Copy the address and write to us from your email app.';

  @override
  String get profilePrivacyPolicy => 'Privacy policy';

  @override
  String get privacyLoadFailed => 'Could not load the privacy policy. Please try again.';

  @override
  String get addReceiptAction => 'Add receipt';

  @override
  String get receiptPickFailed => 'Could not load the receipt. Please try again.';

  @override
  String get receiptPdfUnreadable => 'Could not open this PDF. It may be damaged or protected with a password.';

  @override
  String get receiptPdfTooLarge => 'This PDF is too large. Choose a file under 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'Pages added from the PDF: $added of $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Update Splyto';

  @override
  String get appUpdateRequiredBody => 'This version of Splyto is no longer supported. Update the app to keep using it. Your trips and expenses are safe.';

  @override
  String get appUpdateRecommendedBody => 'A new version of Splyto is available.';

  @override
  String get appUpdateRecommendedTitle => 'Update available';

  @override
  String get appUpdateAction => 'Update';

  @override
  String get appUpdateLaterAction => 'Later';

  @override
  String get receiptPhotoAccessDenied => 'Allow camera or photo library access for Splyto in Settings, then try again.';

  @override
  String get receiptPhotoLabel => 'Receipt photo';

  @override
  String get replaceReceiptAction => 'Replace receipt';

  @override
  String get removeReceiptAction => 'Remove receipt';

  @override
  String get restoreReceiptAction => 'Restore previous receipt';

  @override
  String get expenseSplitBetween => 'Split between';

  @override
  String get expenseEditParticipants => 'Choose participants';

  @override
  String get expenseCustomSplit => 'Custom split';

  @override
  String get expenseAdjustmentsLabel => 'Adjustments';

  @override
  String get expenseAdjustmentFieldLabel => '+ or −';

  @override
  String get expenseAdjustmentsHint => 'Add or subtract for each person. The rest is split equally.';

  @override
  String get expenseAdjustmentsMustFit => 'Adjustments can\'t exceed the total, and nobody can owe less than zero.';

  @override
  String get expenseItemsLabel => 'Items';

  @override
  String get expenseAddItem => 'Add item';

  @override
  String get expenseRemoveItem => 'Remove item';

  @override
  String get expenseItemName => 'Item';

  @override
  String get expenseItemExtra => 'Tax or tip';

  @override
  String get expenseItemExtraHint => 'Shared in proportion to each person\'s items.';

  @override
  String get expenseItemsPeople => 'People';

  @override
  String get expenseItemsEntered => 'Entered from the receipt';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered of $total';
  }

  @override
  String get expenseItemList => 'Item list';

  @override
  String expenseItemEach(String price) {
    return '$price each';
  }

  @override
  String get expenseItemPriceEach => 'Price each';

  @override
  String get expenseItemQty => 'Qty';

  @override
  String get expenseNextItem => 'Next item';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Items $items + tax or tip $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return '$amount is missing from the receipt total';
  }

  @override
  String expenseItemsOver(String amount) {
    return '$amount more than the receipt total';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count left',
      one: '$count left',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count of $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Shared with $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Not assigned yet';

  @override
  String get expenseItemsNextPerson => 'Next person';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'All items assigned · $total';
  }

  @override
  String get expenseItemsExtraShort => 'In proportion to items';

  @override
  String get expenseItemShared => 'Shared';

  @override
  String get expenseItemsInvalid => 'Each item needs a name, an amount and at least one person.';

  @override
  String expenseItemsTotal(String total) {
    return 'Total from items: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Items must add up to $total.';
  }

  @override
  String get tripGuestAddAction => 'Add person without the app';

  @override
  String get tripGuestNameLabel => 'Name';

  @override
  String get tripGuestAddHint => 'They don\'t need the app. You enter what they paid and mark their payments.';

  @override
  String get tripGuestBadge => 'Without the app';

  @override
  String get tripGuestRenameAction => 'Change name';

  @override
  String tripGuestAdded(String name) {
    return '$name added';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'All $amount allocated';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return '$amount left to split';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount over the total';
  }

  @override
  String get profilePaymentSharingTitle => 'Share payment methods with my trips';

  @override
  String get profilePaymentSharingDescription => 'Allow accepted members of trips I create or join to see my payment methods. This applies to current and future trips. Turn it off at any time to stop new access.';

  @override
  String get memberPaymentDetailsNotShared => 'Payment methods are not shared or are currently unavailable.';

  @override
  String get homeTripInvitations => 'Trip invitations';

  @override
  String get homeNoTripInvitations => 'No pending trip invitations';

  @override
  String get homeInvitationsLoadFailed => 'Could not load invitations. Please try again.';

  @override
  String get homeInvitationResponseFailed => 'Could not respond to the invitation. Please try again.';

  @override
  String get homeTripShareFailed => 'Could not share the trip. Please try again.';

  @override
  String get settleStillToReceive => 'Still to receive';

  @override
  String get settleStillToPay => 'Still to pay';

  @override
  String get settleEstimateCaption => 'Estimate based on current expenses. Amounts may change until the trip ends.';

  @override
  String get settleOutstandingCaption => 'Awaiting payment or confirmation.';

  @override
  String get settleWaitingForYou => 'Waiting for you to mark ready.';

  @override
  String get settleWhoPaysWhom => 'Who pays whom';

  @override
  String get settlePreviewCaption => 'Preview · finalised when the trip ends';

  @override
  String get settleOpenPaymentCaption => 'Open a payment to view details and available actions.';

  @override
  String get settleStepReady => 'Ready';

  @override
  String get settleStepTripEnds => 'Trip ends';

  @override
  String get settleStepPay => 'Pay';

  @override
  String get settleEstimateBadge => 'estimate';

  @override
  String get settleAddedAllMyExpenses => 'I added all my expenses';

  @override
  String get settleToYou => 'To you';

  @override
  String get settleYouPaySection => 'You pay';

  @override
  String get settleBetweenOthers => 'Between others';

  @override
  String get settlePaysYou => 'pays you';

  @override
  String get settleYouPayRow => 'you pay';

  @override
  String get settleRequestShort => 'Request';

  @override
  String get settleRecordShort => 'I paid';

  @override
  String get memberHistoryPayment => 'Payment';

  @override
  String get memberHistoryShare => 'share';

  @override
  String get memberHistorySent => 'sent';

  @override
  String get memberHistoryReceived => 'received';

  @override
  String get memberPaymentsSent => 'Sent';

  @override
  String get memberPaymentsReceived => 'Received';

  @override
  String get expenseReceiptChip => 'Receipt';

  @override
  String get expenseTypeRestaurant => 'Restaurant';

  @override
  String get expenseTypeCafe => 'Café';

  @override
  String get expenseTypeBar => 'Bar';

  @override
  String get expenseTypeFastFood => 'Fast food';

  @override
  String get expenseTypeSnacks => 'Snacks';

  @override
  String get expenseTypeTaxi => 'Taxi';

  @override
  String get expenseTypeFlight => 'Flight';

  @override
  String get expenseTypeTrain => 'Train';

  @override
  String get expenseTypeBus => 'Bus';

  @override
  String get expenseTypeCarRental => 'Car rental';

  @override
  String get expenseTypeFerry => 'Ferry';

  @override
  String get expenseTypePublicTransport => 'Public transport';

  @override
  String get expenseTypeButton => 'Type';

  @override
  String get expenseTypeTitleFood => 'Type of food';

  @override
  String get expenseTypeTitleTransport => 'Type of transport';

  @override
  String get expenseTypeOptional => 'optional';

  @override
  String get expenseTypeNoneFood => 'Just food';

  @override
  String get expenseTypeNoneTransport => 'Just transport';

  @override
  String get expenseTypeCustom => 'Custom type…';

  @override
  String get expenseTypeCustomHint => 'Your type';

  @override
  String get expenseTypeHotel => 'Hotel';

  @override
  String get expenseTypeHostel => 'Hostel';

  @override
  String get expenseTypeApartment => 'Apartment';

  @override
  String get expenseTypeCamping => 'Camping';

  @override
  String get expenseTypeTitleAccommodation => 'Type of stay';

  @override
  String get expenseTypeTitleActivities => 'Type of activity';

  @override
  String get expenseTypeTitleShopping => 'Type of shopping';

  @override
  String get expenseTypeNoneAccommodation => 'Just accommodation';

  @override
  String get expenseTypeNoneActivities => 'Just activity';

  @override
  String get expenseTypeNoneShopping => 'Just shopping';

  @override
  String memberHistoryPaid(String amount) {
    return 'paid $amount';
  }

  @override
  String get tripBudgetEnable => 'Set a budget';

  @override
  String get tripBudgetSoloHint => 'Optional spending target for this trip.';

  @override
  String get tripBudgetGroupHint => 'One shared budget for the whole group.';

  @override
  String get tripBudgetAmount => 'Budget amount';

  @override
  String get tripBudgetInvalid => 'Enter an amount from 0.01 to 999999999.99, with up to two decimal places.';

  @override
  String get tripBudgetTitle => 'Trip budget';

  @override
  String get tripBudgetGroupTitle => 'Group budget';

  @override
  String get tripBudgetRemaining => 'Remaining';

  @override
  String get tripBudgetOver => 'Over budget';

  @override
  String get tripBudgetSpent => 'Spent';

  @override
  String get tripBudgetLimit => 'Budget';

  @override
  String get travelMapTitle => 'My travel map';

  @override
  String get travelMapSubtitle => 'Visited places, just for you.';

  @override
  String get travelMapHere => 'I’ve been here';

  @override
  String get travelMapAdd => 'Add place';

  @override
  String get travelMapSearch => 'Search city and country';

  @override
  String get travelMapSearchAction => 'Search';

  @override
  String get travelMapSearchHint => 'For example, Lisbon, Portugal';

  @override
  String get travelMapEmpty => 'Your next memory starts here';

  @override
  String get travelMapEmptyBody => 'Add a city you have visited, or check in where you are now.';

  @override
  String get travelMapConfirm => 'Save this visit?';

  @override
  String get travelMapConfirmBody => 'Check the city and date before saving it to your private map.';

  @override
  String get travelMapDate => 'Visit date';

  @override
  String get travelMapSave => 'Save to my map';

  @override
  String get travelMapCancel => 'Cancel';

  @override
  String get travelMapClose => 'Close';

  @override
  String get travelMapNoResults => 'No city found. Try adding the country to your search.';

  @override
  String get travelMapLookupError => 'Could not find the city. Check your connection or add a place manually.';

  @override
  String get travelMapDenied => 'Location access is off. You can still add a city manually.';

  @override
  String get travelMapDisabled => 'Turn on location services, or add a city manually.';

  @override
  String get travelMapError => 'Could not load your travel map. Please try again.';

  @override
  String get travelMapSaveError => 'Could not save the visit. Please try again.';

  @override
  String get travelMapUnavailable => 'Travel map needs a server update.';

  @override
  String get travelMapOffline => 'Offline · showing saved places';

  @override
  String get travelMapRetry => 'Retry';

  @override
  String get travelMapDelete => 'Remove visit';

  @override
  String get travelMapDeleteConfirm => 'Remove this visit from your private map?';

  @override
  String get travelMapFit => 'Show all places';

  @override
  String get travelMapSaved => 'Visit saved';

  @override
  String get travelMapVisited => 'Visited';

  @override
  String get travelMapLimit => 'Your map has reached 1,000 visits. Remove an old visit before adding another.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries countries',
      one: '1 country',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities cities',
      one: '1 city',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visits',
      one: '1 visit',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Destinations (optional)';

  @override
  String get travelAddDestination => 'Add destination';

  @override
  String get travelRemoveDestination => 'Remove destination';

  @override
  String get travelFromTrip => 'From a trip';

  @override
  String get travelChooseTrip => 'Choose a trip';

  @override
  String get travelNoTrips => 'No trips available yet. You can add a place manually.';

  @override
  String get travelAddToMap => 'Add to my map';

  @override
  String get travelTripConfirm => 'Save only places you actually visited. This adds a private memory to your map.';

  @override
  String get travelVisitTitle => 'Title (optional)';

  @override
  String get travelAddPhoto => 'Add a photo';

  @override
  String get travelChangePhoto => 'Change photo';

  @override
  String get travelRemovePhoto => 'Remove photo';

  @override
  String get travelPhotoError => 'Could not prepare this photo. Please choose another.';

  @override
  String get travelEditVisit => 'Edit visit';

  @override
  String get travelOpenTrip => 'Open trip';

  @override
  String get travelPreviousVisit => 'Previous visit';

  @override
  String get travelNextVisit => 'Next visit';

  @override
  String get travelDuplicate => 'This visit is already on your map.';

  @override
  String get liveMapTitle => 'Live map';

  @override
  String get liveShareTitle => 'Share my location';

  @override
  String get liveShareShort => 'Your trip members see where you are. Stop anytime.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visible to $count members of $trip',
      one: 'Visible to 1 member of $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'For how long';

  @override
  String liveSharingUntil(String time) {
    return 'Sharing until $time, then it stops on its own.';
  }

  @override
  String get liveStart => 'Start sharing';

  @override
  String get liveStop => 'Stop sharing';

  @override
  String get liveNotification => 'Your location is being shared with your trip. Open Splyto to stop sharing.';

  @override
  String get livePermissionError => 'Enable location access in your phone settings to share your location.';

  @override
  String get liveStartError => 'Could not start sharing. Check location access, internet and your phone’s date and time.';

  @override
  String get liveStopPending => 'Updates stopped. Waiting for internet to remove your last location; it disappears from the map within 2 minutes without updates.';

  @override
  String get liveSharing => 'sharing';

  @override
  String get liveUnavailable => 'This live map is unavailable. Return to the trip and refresh.';

  @override
  String get liveMapLoadError => 'The map could not load. Check your connection and reopen the map.';

  @override
  String get liveLoadError => 'Could not refresh locations. Only recent updates are shown.';

  @override
  String get liveFit => 'Show everyone';

  @override
  String get liveEmpty => 'Nobody is sharing a recent location yet.';

  @override
  String get liveRecent => 'Just updated';

  @override
  String get liveLastKnown => 'Last updated';

  @override
  String get liveAccuracy => 'Accuracy';

  @override
  String get liveUntil => 'Sharing until';

  @override
  String get liveOtherSession => 'Started in another session. You can stop it here.';

  @override
  String get liveUpdatesPaused => 'Updates paused. Check location access and internet.';

  @override
  String get livePrivateUntilShared => 'Your location stays private until you choose to share it.';

  @override
  String get activityEventExpenseCreated => 'added an expense';

  @override
  String get activityEventExpenseUpdated => 'updated an expense';

  @override
  String get activityEventExpenseDeleted => 'deleted an expense';

  @override
  String get activityEventExpenseCommentAdded => 'commented on an expense';

  @override
  String get activityEventTripCreated => 'created the trip';

  @override
  String get activityEventTripUpdated => 'updated trip details';

  @override
  String get activityEventTripRenamed => 'renamed the trip';

  @override
  String get activityEventTripCurrencyChanged => 'changed the trip currency';

  @override
  String get activityEventTripPhotoChanged => 'changed the trip photo';

  @override
  String get activityEventTripBudgetChanged => 'changed the trip budget';

  @override
  String get activityEventTripDestinationsChanged => 'changed the trip destinations';

  @override
  String get activityEventTripMembersAdded => 'added members';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'sent invitations: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'joined the trip';

  @override
  String get activityEventTripInvitationDeclined => 'declined the trip invitation';

  @override
  String get activityEventTripInvitationRevoked => 'cancelled a trip invitation';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'removed $name from the trip';
  }

  @override
  String get activityEventTripMemberLeft => 'left the trip';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'changed the role of $name to $role';
  }

  @override
  String get activityEventTripMemberReady => 'marked ready to settle';

  @override
  String get activityEventTripMemberNotReady => 'marked not ready';

  @override
  String get activityEventTripAllMembersReady => 'All members are ready to settle';

  @override
  String get activityEventTripFinished => 'finished the trip';

  @override
  String get activityEventTripSettled => 'All transfers are confirmed, the trip is settled';

  @override
  String get activityEventSettlementMarkedSent => 'marked a transfer as sent';

  @override
  String get activityEventSettlementConfirmed => 'confirmed a transfer';

  @override
  String get activityEventSettlementSentCancelled => 'cancelled sent status';

  @override
  String get activityEventSettlementNotReceived => 'marked a transfer as not received';

  @override
  String get activityEventSettlementReminderSent => 'sent a settlement reminder';

  @override
  String get activityEventPaymentMarkedSent => 'recorded a payment';

  @override
  String get activityEventPaymentRequested => 'requested a payment';

  @override
  String get activityEventPaymentRequestMarkedSent => 'marked a requested payment as sent';

  @override
  String get activityEventPaymentRequestCancelled => 'cancelled a payment request';

  @override
  String get activityEventPaymentRequestDeclined => 'declined a payment request';

  @override
  String get activityEventPaymentConfirmed => 'confirmed a payment';

  @override
  String get activityEventPaymentCancelled => 'cancelled a payment record';

  @override
  String get activityEventPaymentNotReceived => 'marked a payment as not received';

  @override
  String get activityEventUnknown => 'made a change';

  @override
  String get privacyEnglishFallback => 'The privacy policy is currently available in English.';

  @override
  String get activityRoleAdmin => 'Admin';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String get accountDeleteIntro => 'Confirm deletion by email. Once confirmed, it cannot be undone.';

  @override
  String get accountDeleteConsequences => 'Deletion is permanent. Your profile is anonymised and account access is removed. Shared trip and expense records are kept for other members.';

  @override
  String get accountDeleteReasonsTitle => 'What could we have done better?';

  @override
  String get accountDeleteReasonsHint => 'Reason (optional)';

  @override
  String get accountDeleteReasonNotUsing => 'I no longer need Splyto for my trips';

  @override
  String get accountDeleteReasonAnotherWay => 'I manage shared expenses another way';

  @override
  String get accountDeleteReasonComplicated => 'It takes too much effort to get things done';

  @override
  String get accountDeleteReasonTechnical => 'I’ve run into bugs or technical problems';

  @override
  String get accountDeleteReasonPrivacy => 'I’d prefer to remove my account details';

  @override
  String get accountDeleteReasonOther => 'I’m leaving for a different reason';

  @override
  String get accountDeleteEmailStep => 'The next step is confirmation by email.';

  @override
  String get accountDeletePasswordHint => 'Enter your current Splyto password to request the confirmation email. Your account is still active.';

  @override
  String get accountDeleteInboxTitle => 'One last step in your inbox';

  @override
  String accountDeleteSentBody(String email) {
    return 'Confirmation link sent to $email.';
  }

  @override
  String get accountDeleteSentHint => 'Your account stays active until you confirm deletion.';

  @override
  String get accountDeleteSending => 'Sending confirmation email';

  @override
  String get friendsShowMore => 'Show more';

  @override
  String get tripReportTitle => 'Trip report';

  @override
  String get tripReportDetailedTitle => 'Detailed trip report';

  @override
  String get tripReportDates => 'Dates';

  @override
  String get tripReportDestinations => 'Destinations';

  @override
  String get tripReportTotalSpent => 'Total spent';

  @override
  String get tripReportExpenses => 'Expenses';

  @override
  String get tripReportYouPaid => 'You paid';

  @override
  String get tripReportYourShare => 'Your share';

  @override
  String get tripReportYourBalance => 'Your balance';

  @override
  String get tripReportYourSettlements => 'Your settlements';

  @override
  String tripReportYouPay(Object arg1) {
    return 'You pay $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 pays you';
  }

  @override
  String get tripReportStatus => 'Status';

  @override
  String get tripReportStatusPending => 'Pending';

  @override
  String get tripReportStatusSent => 'Sent';

  @override
  String get tripReportStatusConfirmed => 'Confirmed';

  @override
  String get tripReportNoSettlements => 'Nothing for you to settle.';

  @override
  String get tripReportByCategory => 'Spending by category';

  @override
  String get tripReportCategory => 'Category';

  @override
  String get tripReportAmount => 'Amount';

  @override
  String get tripReportMembers => 'Members';

  @override
  String get tripReportMember => 'Member';

  @override
  String get tripReportPaid => 'Paid';

  @override
  String get tripReportShare => 'Share';

  @override
  String get tripReportBalance => 'Balance';

  @override
  String get tripReportAllExpenses => 'All expenses';

  @override
  String get tripReportDate => 'Date';

  @override
  String get tripReportDescription => 'Description';

  @override
  String get tripReportPaidBy => 'Paid by';

  @override
  String get tripReportOriginalAmount => 'Original amount';

  @override
  String get tripReportCurrency => 'Currency';

  @override
  String get tripReportRate => 'Rate';

  @override
  String get tripReportPayments => 'Payments';

  @override
  String get tripReportFrom => 'From';

  @override
  String get tripReportTo => 'To';

  @override
  String get tripReportFooter => 'Created with Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Your trip report: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Your trip report is ready';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Hi $arg1,';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return '$arg1 has finished. Your report is attached as a PDF.';
  }

  @override
  String get tripReportEmailOptOut => 'You can turn these emails off in Profile, under Notifications.';

  @override
  String get tripReportEmailSetting => 'Trip report by email';

  @override
  String get tripReportEmailSettingSubtitle => 'Get a PDF summary when a trip finishes.';

  @override
  String get tripExportAction => 'Export trip details';

  @override
  String get tripExportPdf => 'Detailed PDF';

  @override
  String get tripExportCsv => 'Spreadsheet (CSV)';

  @override
  String get tripExportFailed => 'Couldn\'t create the export. Try again.';

  @override
  String get yearSummaryTitle => 'Your year in travel';

  @override
  String get yearSummarySubtitle => 'Your trips, places and spending for the year.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'No finished trips in $arg1.';
  }

  @override
  String get yearSummaryLoadFailed => 'Couldn\'t load your year in travel.';

  @override
  String get yearSummarySpending => 'Your spending';

  @override
  String get yearSummaryBiggestTrip => 'Biggest trip';

  @override
  String get yearSummaryTopCategory => 'Top category';

  @override
  String get yearSummaryTopCompanion => 'Most trips with';

  @override
  String get yearSummaryPartial => 'Some amounts are missing because no exchange rate was available.';

  @override
  String get yearSummaryShareFailed => 'Couldn\'t share the image.';

  @override
  String get yearSummaryRetry => 'Try again';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Your $year in travel';
  }

  @override
  String get yearSummaryBannerBody => 'See your year and share it';

  @override
  String get yearSummaryBannerNew => 'NEW';

  @override
  String get yearSummaryExpensesAdded => 'Expenses added';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'trips',
      one: 'trip',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'countries',
      one: 'country',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'cities',
      one: 'city',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Happy New Year $year';
  }

  @override
  String get yearSummaryShareAction => 'Share my year';

  @override
  String get notificationCommentAddedTitle => 'New comment on your expense';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name commented on \"$note\".';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name commented on your expense.';
  }

  @override
  String get profilePushCommentsTitle => 'Comments and mentions';

  @override
  String get profilePushCommentsSubtitle => 'New comments on your expenses and mentions of you';

  @override
  String get profilePushTripInvitesTitle => 'Trip invites and members';

  @override
  String get profilePushTripInvitesSubtitle => 'Invitations and people joining or leaving a trip';

  @override
  String get profilePushTripStatusTitle => 'Trip status';

  @override
  String get profilePushTripStatusSubtitle => 'Trip finished and ready to settle';

  @override
  String get profilePushPaymentRequestsTitle => 'Payment requests';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Requests sent to you, declined or cancelled';

  @override
  String get profilePushPaymentsTitle => 'Payments';

  @override
  String get profilePushPaymentsSubtitle => 'Payments marked sent, confirmed or not received';

  @override
  String get profilePushRemindersTitle => 'Reminders';

  @override
  String get profilePushRemindersSubtitle => 'Reminders about unsettled payments';

  @override
  String get notificationLiveLocationTitle => 'Live location shared';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name started sharing their live location in \"$trip\".';
  }

  @override
  String get profilePushLocationTitle => 'Live location';

  @override
  String get profilePushLocationSubtitle => 'When someone in your trip starts sharing their location';

  @override
  String get expenseSplitMethodTitle => 'Split method';

  @override
  String get expenseSplitExactHint => 'Enter what each person pays';

  @override
  String get expenseSplitPercentHint => 'Each person pays a percentage';

  @override
  String get expenseSplitSharesHint => 'Split into parts, like 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'Equal split with a plus or minus per person';

  @override
  String get expenseSplitItemsHint => 'Each person pays for their own items';

  @override
  String get tripsSearchFriends => 'Search friends';

  @override
  String get expenseSplitEvenly => 'Split evenly';

  @override
  String expensePaidByName(Object name) {
    return '$name paid';
  }

  @override
  String get workspaceChooseCategory => 'Choose category';

  @override
  String get workspaceExpenseFilters => 'Expense filters';

  @override
  String get workspaceClearFilters => 'Clear filters';

  @override
  String get workspaceFiltersLoadedHint => 'Filters cover loaded expenses. Load more to include older expenses.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Change the filters or clear them to see all loaded expenses.';

  @override
  String get receiptAiFillAction => 'Fill from receipt';

  @override
  String get receiptAiReading => 'Reading the receipt…';

  @override
  String get receiptAiFailed => 'Could not read the receipt. You can add the items by hand.';

  @override
  String get receiptAiNotReceipt => 'This photo doesn\'t look like a receipt.';

  @override
  String get receiptAiNoItems => 'No items found on the receipt.';

  @override
  String get receiptAiTotalsMismatch => 'Totals don\'t match, check the items.';

  @override
  String get receiptAiCheckItems => 'Some lines were hard to read, check them.';

  @override
  String get receiptAiNoticeTitle => 'Read the receipt with AI?';

  @override
  String get receiptAiNoticeBody => 'The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy.';

  @override
  String get receiptAiNoticeContinue => 'Continue';

  @override
  String get expenseItemsAddFirst => 'Add items first, then pick who had what.';

  @override
  String get quickSplitFromAction => 'From a quick split';

  @override
  String get quickSplitFromTitle => 'Add a quick split';

  @override
  String get quickSplitNoneLoaded => 'Couldn\'t load your quick splits. Try again.';

  @override
  String get quickSplitUnfitOnlyYou => 'Only you are in it';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return '$name has no SPLYTO account';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name isn\'t in this trip';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name and $count more aren\'t in this trip',
      one: '$name and 1 more aren\'t in this trip',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Can\'t be added to this trip';

  @override
  String get expenseSplitAmountFirst => 'Enter the amount first, or choose By item.';

  @override
  String get tripExportPdfAfterFinish => 'PDF export is available after you finish the trip.';

  @override
  String get yearSummarySeasonNotice => 'Your previous year’s summary is available from 1 January to 31 March.';

  @override
  String get expenseItemsClearAll => 'Clear all items';

  @override
  String get receiptRetakePhoto => 'Retake';

  @override
  String get receiptUsePhoto => 'Use photo';

  @override
  String get expenseSplitPersonal => 'Personal';

  @override
  String get expenseSplitPersonalHint => 'Only for the payer. Not in the trip total or debts.';

  @override
  String get expenseFilterOnlyPersonal => 'Only personal';

  @override
  String get expensePersonalLabel => 'Personal expense';

  @override
  String get expenseLockedPersonal => 'Personal expense';

  @override
  String get expensePersonalNoDebts => 'Does not affect debts';

  @override
  String get expenseLockedExplain => 'Only the person who added it can open this.';

  @override
  String get expensePersonalDetailsNote => 'Personal: not in the trip total or debts. Others see only the amount.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Personal $personal · Total spent $total';
  }

  @override
  String analyticsPersonalLine(String amount) {
    return 'Personal expenses $amount';
  }

  @override
  String get analyticsNoType => 'No type';

  @override
  String get memberStillToSettle => 'Still to settle';

  @override
  String get memberSettlePaysYou => 'Pays you';

  @override
  String memberSettlePaysName(String name) {
    return 'Pays $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Receives from you';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Receives from $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'added $name (without the app)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'added a person without the app';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'renamed $previous to $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'renamed a person without the app';

  @override
  String activityChangedParts(String parts) {
    return 'changed: $parts';
  }

  @override
  String get activityChangePayer => 'payer';

  @override
  String get activityChangeCategory => 'category';

  @override
  String get activityChangeNote => 'note';

  @override
  String get activityChangeDate => 'date';

  @override
  String get activityChangeSplit => 'split';

  @override
  String get activityChangeReceipt => 'receipt';
}
