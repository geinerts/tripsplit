import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('it'),
    Locale('lv'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('sv'),
    Locale('uk')
  ];

  /// No description provided for @homeFirstTrip.
  ///
  /// In en, this message translates to:
  /// **'Your first trip'**
  String get homeFirstTrip;

  /// No description provided for @homeYourShareAllTrips.
  ///
  /// In en, this message translates to:
  /// **'Your share across all trips'**
  String get homeYourShareAllTrips;

  /// No description provided for @homeAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get homeAllTime;

  /// No description provided for @homeShareByCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your share by currency'**
  String get homeShareByCurrencyTitle;

  /// No description provided for @homeShareByCurrencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Converted to {currency} at each expense\'s rate'**
  String homeShareByCurrencySubtitle(String currency);

  /// No description provided for @homeShareByCurrencyTrips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip} other{{count} trips}}'**
  String homeShareByCurrencyTrips(int count);

  /// No description provided for @homeShareByCurrencyTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get homeShareByCurrencyTotal;

  /// No description provided for @homeSolo.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get homeSolo;

  /// No description provided for @homePeople.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String homePeople(int count);

  /// No description provided for @homeTripActions.
  ///
  /// In en, this message translates to:
  /// **'Trip actions: {name}'**
  String homeTripActions(String name);

  /// No description provided for @homeNoActiveTrips.
  ///
  /// In en, this message translates to:
  /// **'No active trips'**
  String get homeNoActiveTrips;

  /// No description provided for @homeNoArchivedTrips.
  ///
  /// In en, this message translates to:
  /// **'No archived trips'**
  String get homeNoArchivedTrips;

  /// No description provided for @homeLoadingTrips.
  ///
  /// In en, this message translates to:
  /// **'Loading your trips'**
  String get homeLoadingTrips;

  /// No description provided for @homeLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load your trips'**
  String get homeLoadErrorTitle;

  /// No description provided for @homeLoadErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Please try again in a moment.'**
  String get homeLoadErrorBody;

  /// No description provided for @homeOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get homeOfflineTitle;

  /// No description provided for @homeOfflineNoData.
  ///
  /// In en, this message translates to:
  /// **'Your trips aren\'t available on this device yet.'**
  String get homeOfflineNoData;

  /// No description provided for @homeOfflineCached.
  ///
  /// In en, this message translates to:
  /// **'Offline. Showing saved trips.'**
  String get homeOfflineCached;

  /// No description provided for @homeRefreshError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh. Showing previously loaded trips.'**
  String get homeRefreshError;

  /// No description provided for @paymentShareDetailsConsent.
  ///
  /// In en, this message translates to:
  /// **'Share my saved payment details with {arg1}'**
  String paymentShareDetailsConsent(Object arg1);

  /// No description provided for @paymentShareDetailsScope.
  ///
  /// In en, this message translates to:
  /// **'Only while this request is awaiting payment. Cancelling the request ends access.'**
  String get paymentShareDetailsScope;

  /// No description provided for @paymentDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payment details are unavailable. Connect to the internet and check that the request is still open.'**
  String get paymentDetailsUnavailable;

  /// No description provided for @paymentDetailsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paymentDetailsRetry;

  /// No description provided for @tripModeSolo.
  ///
  /// In en, this message translates to:
  /// **'Just me'**
  String get tripModeSolo;

  /// No description provided for @tripModeGroup.
  ///
  /// In en, this message translates to:
  /// **'With others'**
  String get tripModeGroup;

  /// No description provided for @premiumFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get premiumFree;

  /// No description provided for @premiumStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Plan status unavailable'**
  String get premiumStatusUnavailable;

  /// No description provided for @premiumGrantedUntil.
  ///
  /// In en, this message translates to:
  /// **'Premium granted until {date}'**
  String premiumGrantedUntil(String date);

  /// No description provided for @premiumBillingNotActive.
  ///
  /// In en, this message translates to:
  /// **'No active subscription'**
  String get premiumBillingNotActive;

  /// No description provided for @premiumRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh plan status'**
  String get premiumRefreshStatus;

  /// No description provided for @accountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSectionTitle;

  /// No description provided for @activeStatus.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatus;

  /// No description provided for @activeTripPlural.
  ///
  /// In en, this message translates to:
  /// **'active trips'**
  String get activeTripPlural;

  /// No description provided for @activeTripSingle.
  ///
  /// In en, this message translates to:
  /// **'active trip'**
  String get activeTripSingle;

  /// No description provided for @activeTrips.
  ///
  /// In en, this message translates to:
  /// **'Active trips'**
  String get activeTrips;

  /// No description provided for @activitiesComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Activities section coming soon.'**
  String get activitiesComingSoon;

  /// No description provided for @addAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addAction;

  /// No description provided for @addExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpenseTitle;

  /// No description provided for @addExpensesAction.
  ///
  /// In en, this message translates to:
  /// **'Add expenses'**
  String get addExpensesAction;

  /// No description provided for @addMembersAction.
  ///
  /// In en, this message translates to:
  /// **'Add members'**
  String get addMembersAction;

  /// No description provided for @addTripMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite trip members'**
  String get addTripMembersTitle;

  /// No description provided for @addedMembersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} invitation sent.} other{{count} invitations sent.}}'**
  String addedMembersCount(num count);

  /// No description provided for @tripInvitationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Trip invitation declined.'**
  String get tripInvitationDeclined;

  /// No description provided for @tripInviteAction.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get tripInviteAction;

  /// No description provided for @tripInvitationsPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting response'**
  String get tripInvitationsPending;

  /// No description provided for @tripInvitationsRetry.
  ///
  /// In en, this message translates to:
  /// **'Invitations unavailable. Retry'**
  String get tripInvitationsRetry;

  /// No description provided for @tripInvitationRevoke.
  ///
  /// In en, this message translates to:
  /// **'Cancel invitation'**
  String get tripInvitationRevoke;

  /// No description provided for @tripInvitationRevokeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel invitation. Try again.'**
  String get tripInvitationRevokeFailed;

  /// No description provided for @tripInvitationBody.
  ///
  /// In en, this message translates to:
  /// **'You have been invited to a trip. Open the invitation to respond.'**
  String get tripInvitationBody;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get allCaughtUp;

  /// No description provided for @allFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// No description provided for @allMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'All members'**
  String get allMembersLabel;

  /// No description provided for @allPaymentsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'All payments are confirmed.'**
  String get allPaymentsConfirmed;

  /// No description provided for @allTrips.
  ///
  /// In en, this message translates to:
  /// **'All trips'**
  String get allTrips;

  /// No description provided for @amountHint.
  ///
  /// In en, this message translates to:
  /// **'12.50'**
  String get amountHint;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @amountMustBeGreaterThanZero.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than 0.'**
  String get amountMustBeGreaterThanZero;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @archivedStatus.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedStatus;

  /// No description provided for @authSubtitleLogin.
  ///
  /// In en, this message translates to:
  /// **'Split travel expenses with friends'**
  String get authSubtitleLogin;

  /// No description provided for @authSubtitleRegister.
  ///
  /// In en, this message translates to:
  /// **'Create account and start splitting trips'**
  String get authSubtitleRegister;

  /// No description provided for @breakdownConfirmedCount.
  ///
  /// In en, this message translates to:
  /// **'confirmed: {count}'**
  String breakdownConfirmedCount(Object count);

  /// No description provided for @breakdownPendingCount.
  ///
  /// In en, this message translates to:
  /// **'pending: {count}'**
  String breakdownPendingCount(Object count);

  /// No description provided for @breakdownSentCount.
  ///
  /// In en, this message translates to:
  /// **'sent: {count}'**
  String breakdownSentCount(Object count);

  /// No description provided for @breakdownSuggestedCount.
  ///
  /// In en, this message translates to:
  /// **'suggested: {count}'**
  String breakdownSuggestedCount(Object count);

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @changeEmailWithPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to change email.'**
  String get changeEmailWithPasswordHelper;

  /// No description provided for @chooseReceiptFile.
  ///
  /// In en, this message translates to:
  /// **'Choose receipt file'**
  String get chooseReceiptFile;

  /// No description provided for @completeAccountSetupDescription.
  ///
  /// In en, this message translates to:
  /// **'Set your email and password to complete your account.'**
  String get completeAccountSetupDescription;

  /// No description provided for @completeAccountSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete account setup'**
  String get completeAccountSetupTitle;

  /// No description provided for @confirmReceivedAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm received'**
  String get confirmReceivedAction;

  /// No description provided for @confirmedAllSettlementsArchived.
  ///
  /// In en, this message translates to:
  /// **'All settlements confirmed. Trip archived.'**
  String get confirmedAllSettlementsArchived;

  /// No description provided for @confirmedAsReceived.
  ///
  /// In en, this message translates to:
  /// **'Confirmed as received.'**
  String get confirmedAsReceived;

  /// No description provided for @confirmedLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmedLabel;

  /// No description provided for @couldNotOpenReceiptLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open receipt link.'**
  String get couldNotOpenReceiptLink;

  /// No description provided for @createAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createAction;

  /// No description provided for @createFirstTripHint.
  ///
  /// In en, this message translates to:
  /// **'Create your first trip to get started.'**
  String get createFirstTripHint;

  /// No description provided for @createNewTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Create new trip'**
  String get createNewTripTitle;

  /// No description provided for @createTripAction.
  ///
  /// In en, this message translates to:
  /// **'Create trip'**
  String get createTripAction;

  /// No description provided for @createTripFirst.
  ///
  /// In en, this message translates to:
  /// **'Create a trip first.'**
  String get createTripFirst;

  /// No description provided for @createdByLine.
  ///
  /// In en, this message translates to:
  /// **'{date}  -  Created by {creator}'**
  String createdByLine(Object creator, Object date);

  /// No description provided for @creatorMustFinishTripFirst.
  ///
  /// In en, this message translates to:
  /// **'Trip creator must finish the trip to start settlement confirmation.'**
  String get creatorMustFinishTripFirst;

  /// No description provided for @currentEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Current email: {email}'**
  String currentEmailLabel(Object email);

  /// No description provided for @currentReceiptAttached.
  ///
  /// In en, this message translates to:
  /// **'Current receipt is attached.'**
  String get currentReceiptAttached;

  /// No description provided for @dateFormatHint.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get dateFormatHint;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @dateMustMatchFormat.
  ///
  /// In en, this message translates to:
  /// **'Date must match YYYY-MM-DD.'**
  String get dateMustMatchFormat;

  /// No description provided for @dateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Date unknown'**
  String get dateUnknown;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @deleteExpenseConfirmQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this expense?'**
  String get deleteExpenseConfirmQuestion;

  /// No description provided for @deleteExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete expense'**
  String get deleteExpenseTitle;

  /// No description provided for @editExpenseConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Save expense changes?'**
  String get editExpenseConfirmTitle;

  /// No description provided for @editExpenseConfirmText.
  ///
  /// In en, this message translates to:
  /// **'This will update balances for everyone in the trip.'**
  String get editExpenseConfirmText;

  /// No description provided for @directlyExplainedByExpenses.
  ///
  /// In en, this message translates to:
  /// **'Directly explained by expenses: {amount}'**
  String directlyExplainedByExpenses(Object amount);

  /// No description provided for @doneStatus.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneStatus;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @editExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get editExpenseTitle;

  /// No description provided for @emailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddressLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required.'**
  String get emailRequired;

  /// No description provided for @enterValidExactAmounts.
  ///
  /// In en, this message translates to:
  /// **'Enter valid exact amounts for all participants.'**
  String get enterValidExactAmounts;

  /// No description provided for @enterValidPercentages.
  ///
  /// In en, this message translates to:
  /// **'Enter valid percentages for all participants.'**
  String get enterValidPercentages;

  /// No description provided for @equalSplitLabel.
  ///
  /// In en, this message translates to:
  /// **'Equal split'**
  String get equalSplitLabel;

  /// No description provided for @exactAmountWithValue.
  ///
  /// In en, this message translates to:
  /// **'Exact: {value}'**
  String exactAmountWithValue(Object value);

  /// No description provided for @exactAmountsLabel.
  ///
  /// In en, this message translates to:
  /// **'Exact amounts'**
  String get exactAmountsLabel;

  /// No description provided for @exactSplitMustMatchTotal.
  ///
  /// In en, this message translates to:
  /// **'Exact split must sum to {amount}.'**
  String exactSplitMustMatchTotal(Object amount);

  /// No description provided for @expenseAdded.
  ///
  /// In en, this message translates to:
  /// **'Expense added.'**
  String get expenseAdded;

  /// No description provided for @expenseBreakdownSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How this member is affected by each expense.'**
  String get expenseBreakdownSubtitle;

  /// No description provided for @expenseBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense breakdown'**
  String get expenseBreakdownTitle;

  /// No description provided for @expenseDeleted.
  ///
  /// In en, this message translates to:
  /// **'Expense deleted.'**
  String get expenseDeleted;

  /// No description provided for @expenseIdDate.
  ///
  /// In en, this message translates to:
  /// **'Expense #{id}  -  {date}'**
  String expenseIdDate(Object date, Object id);

  /// No description provided for @expenseImpactLine.
  ///
  /// In en, this message translates to:
  /// **'{date}  -  Paid {paid}  -  Owes {owes}'**
  String expenseImpactLine(Object date, Object owes, Object paid);

  /// No description provided for @expenseReactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reactions'**
  String get expenseReactionsTitle;

  /// No description provided for @expenseCommentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get expenseCommentsTitle;

  /// No description provided for @expenseNoComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get expenseNoComments;

  /// No description provided for @expenseAddCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get expenseAddCommentHint;

  /// No description provided for @expenseCommentSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get expenseCommentSend;

  /// No description provided for @expenseMentionNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching members'**
  String get expenseMentionNoMatches;

  /// No description provided for @expenseMentionMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip members to mention'**
  String get expenseMentionMembersLabel;

  /// No description provided for @expenseDeleteCommentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete comment?'**
  String get expenseDeleteCommentTitle;

  /// No description provided for @expenseUpdated.
  ///
  /// In en, this message translates to:
  /// **'Expense updated.'**
  String get expenseUpdated;

  /// No description provided for @expenseWithId.
  ///
  /// In en, this message translates to:
  /// **'Expense #{id}'**
  String expenseWithId(Object id);

  /// No description provided for @expensesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} expense} other{{count} expenses}}'**
  String expensesCount(num count);

  /// No description provided for @expensesLabel.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expensesLabel;

  /// No description provided for @failedToCreateTrip.
  ///
  /// In en, this message translates to:
  /// **'Failed to create trip.'**
  String get failedToCreateTrip;

  /// No description provided for @failedToLoadUsersDirectory.
  ///
  /// In en, this message translates to:
  /// **'Failed to load users directory.'**
  String get failedToLoadUsersDirectory;

  /// No description provided for @filterSettlementByMemberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Filter settlements by member'**
  String get filterSettlementByMemberSubtitle;

  /// No description provided for @finishSoloTripConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Finish this trip and move it to your archive? Your expenses will remain available to view.'**
  String get finishSoloTripConfirmationText;

  /// No description provided for @soloTripArchived.
  ///
  /// In en, this message translates to:
  /// **'Trip finished and archived.'**
  String get soloTripArchived;

  /// No description provided for @finishTripSyncPending.
  ///
  /// In en, this message translates to:
  /// **'Sync your pending changes before finishing this trip.'**
  String get finishTripSyncPending;

  /// No description provided for @finishTripAction.
  ///
  /// In en, this message translates to:
  /// **'Finish trip'**
  String get finishTripAction;

  /// No description provided for @finishTripConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Finish this trip and start settlements?'**
  String get finishTripConfirmationText;

  /// No description provided for @finishTripStartSettlementsAction.
  ///
  /// In en, this message translates to:
  /// **'Finish and start settlements'**
  String get finishTripStartSettlementsAction;

  /// No description provided for @finishTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish trip'**
  String get finishTripTitle;

  /// No description provided for @forParticipants.
  ///
  /// In en, this message translates to:
  /// **'For: {participants}'**
  String forParticipants(Object participants);

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @profileSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get profileSetPassword;

  /// No description provided for @profileManagePassword.
  ///
  /// In en, this message translates to:
  /// **'Set or change password'**
  String get profileManagePassword;

  /// No description provided for @profilePasswordByEmail.
  ///
  /// In en, this message translates to:
  /// **'Set password by email'**
  String get profilePasswordByEmail;

  /// No description provided for @passwordEmailBackToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to profile'**
  String get passwordEmailBackToProfile;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we will send a password reset link.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @forgotPasswordSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'If an account with this email exists, we have sent a password reset link.'**
  String get forgotPasswordSuccessMessage;

  /// No description provided for @passwordResetSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox'**
  String get passwordResetSentTitle;

  /// No description provided for @passwordResetSentHint.
  ///
  /// In en, this message translates to:
  /// **'The link is valid for 1 hour. If you don\'t see the email, check your spam folder.'**
  String get passwordResetSentHint;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgotPasswordTitle;

  /// No description provided for @friendsProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each member and their confirmation state.'**
  String get friendsProgressSubtitle;

  /// No description provided for @friendsProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends progress'**
  String get friendsProgressTitle;

  /// No description provided for @friendsSectionComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Friends section coming soon.'**
  String get friendsSectionComingSoon;

  /// No description provided for @fromDirection.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fromDirection(Object name);

  /// No description provided for @fromToLine.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String fromToLine(Object from, Object to);

  /// No description provided for @generateTurnAction.
  ///
  /// In en, this message translates to:
  /// **'Generate turn'**
  String get generateTurnAction;

  /// No description provided for @hasAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get hasAccountQuestion;

  /// No description provided for @helloUser.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}!'**
  String helloUser(Object name);

  /// No description provided for @iSentAction.
  ///
  /// In en, this message translates to:
  /// **'I sent'**
  String get iSentAction;

  /// No description provided for @invalidEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format.'**
  String get invalidEmailFormat;

  /// No description provided for @languageAction.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageAction;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageLatvian.
  ///
  /// In en, this message translates to:
  /// **'Latvian'**
  String get languageLatvian;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageSpanish;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get languageSystemSubtitle;

  /// No description provided for @leaveEmptyKeepPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to keep current password.'**
  String get leaveEmptyKeepPasswordHelper;

  /// No description provided for @logInButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logInButton;

  /// No description provided for @logOutButton.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOutButton;

  /// No description provided for @logoutFromDeviceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Log out from this device?'**
  String get logoutFromDeviceQuestion;

  /// No description provided for @logoutRevocationUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Signed out on this device. Server session revocation could not be confirmed.'**
  String get logoutRevocationUnconfirmed;

  /// No description provided for @markedAsSent.
  ///
  /// In en, this message translates to:
  /// **'Marked as sent.'**
  String get markedAsSent;

  /// No description provided for @markSettlementSentConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark transfer as sent?'**
  String get markSettlementSentConfirmTitle;

  /// No description provided for @markSettlementSentConfirmText.
  ///
  /// In en, this message translates to:
  /// **'Use this only after you have actually sent the payment. The receiver will be asked to confirm.'**
  String get markSettlementSentConfirmText;

  /// No description provided for @settlementCancelSentAction.
  ///
  /// In en, this message translates to:
  /// **'Mark as not sent'**
  String get settlementCancelSentAction;

  /// No description provided for @settlementCancelSentConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel sent status?'**
  String get settlementCancelSentConfirmTitle;

  /// No description provided for @settlementCancelSentConfirmText.
  ///
  /// In en, this message translates to:
  /// **'This will move the transfer back to pending and notify the receiver.'**
  String get settlementCancelSentConfirmText;

  /// No description provided for @settlementSentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Transfer moved back to pending.'**
  String get settlementSentCancelled;

  /// No description provided for @settlementNotReceivedAction.
  ///
  /// In en, this message translates to:
  /// **'I didn’t receive this'**
  String get settlementNotReceivedAction;

  /// No description provided for @settlementNotReceivedConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Report not received?'**
  String get settlementNotReceivedConfirmTitle;

  /// No description provided for @settlementNotReceivedConfirmText.
  ///
  /// In en, this message translates to:
  /// **'This will move the transfer back to pending and notify the payer.'**
  String get settlementNotReceivedConfirmText;

  /// No description provided for @settlementMarkedNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Marked as not received.'**
  String get settlementMarkedNotReceived;

  /// No description provided for @confirmSettlementReceivedConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm received?'**
  String get confirmSettlementReceivedConfirmTitle;

  /// No description provided for @confirmSettlementReceivedConfirmText.
  ///
  /// In en, this message translates to:
  /// **'Confirm only after the money is visible in your account. This action may complete the settlement.'**
  String get confirmSettlementReceivedConfirmText;

  /// No description provided for @memberSummariesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Current balance state for both sides.'**
  String get memberSummariesSubtitle;

  /// No description provided for @memberSummariesTitle.
  ///
  /// In en, this message translates to:
  /// **'Member summaries'**
  String get memberSummariesTitle;

  /// No description provided for @memberToPaySummary.
  ///
  /// In en, this message translates to:
  /// **'To pay {total}  -  confirmed {confirmed}  -  waiting {waiting}'**
  String memberToPaySummary(Object confirmed, Object total, Object waiting);

  /// No description provided for @membersImpactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated payment impact per member.'**
  String get membersImpactSubtitle;

  /// No description provided for @membersImpactTitle.
  ///
  /// In en, this message translates to:
  /// **'Members impact'**
  String get membersImpactTitle;

  /// No description provided for @membersIncludedInExpense.
  ///
  /// In en, this message translates to:
  /// **'Members included'**
  String get membersIncludedInExpense;

  /// No description provided for @membersLabel.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get membersLabel;

  /// No description provided for @moreCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String moreCount(Object count);

  /// No description provided for @myFilter.
  ///
  /// In en, this message translates to:
  /// **'My'**
  String get myFilter;

  /// No description provided for @myImpactTitle.
  ///
  /// In en, this message translates to:
  /// **'My impact'**
  String get myImpactTitle;

  /// No description provided for @firstNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get firstNameHint;

  /// No description provided for @firstNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstNameLabel;

  /// No description provided for @firstNameLengthValidation.
  ///
  /// In en, this message translates to:
  /// **'First name must be 2-64 characters.'**
  String get firstNameLengthValidation;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'John Smith'**
  String get fullNameHint;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @fullNameValidation.
  ///
  /// In en, this message translates to:
  /// **'Enter first and last name (at least 2 characters each).'**
  String get fullNameValidation;

  /// No description provided for @lastNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your last name'**
  String get lastNameHint;

  /// No description provided for @lastNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastNameLabel;

  /// No description provided for @lastNameLengthValidation.
  ///
  /// In en, this message translates to:
  /// **'Last name must be 2-64 characters.'**
  String get lastNameLengthValidation;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get nameHint;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @nameLengthValidation.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters.'**
  String get nameLengthValidation;

  /// No description provided for @navActivities.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navActivities;

  /// No description provided for @navAddTrip.
  ///
  /// In en, this message translates to:
  /// **'Add trip'**
  String get navAddTrip;

  /// No description provided for @navBalances.
  ///
  /// In en, this message translates to:
  /// **'Balances'**
  String get navBalances;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navExpenses;

  /// No description provided for @navFriends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get navFriends;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navRandom.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get navRandom;

  /// No description provided for @netLabel.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get netLabel;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @nicknameHint.
  ///
  /// In en, this message translates to:
  /// **'How friends will see you'**
  String get nicknameHint;

  /// No description provided for @nicknameLabel.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nicknameLabel;

  /// No description provided for @nicknameLengthValidation.
  ///
  /// In en, this message translates to:
  /// **'Nickname must be at least 2 characters.'**
  String get nicknameLengthValidation;

  /// No description provided for @noAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountQuestion;

  /// No description provided for @noBalancesYet.
  ///
  /// In en, this message translates to:
  /// **'No balances yet.'**
  String get noBalancesYet;

  /// No description provided for @noChangesToSave.
  ///
  /// In en, this message translates to:
  /// **'No changes to save.'**
  String get noChangesToSave;

  /// No description provided for @noDirectExpenseLink.
  ///
  /// In en, this message translates to:
  /// **'No direct single-expense link found. This settlement is calculated from full trip balance.'**
  String get noDirectExpenseLink;

  /// No description provided for @noExpenseImpactForMember.
  ///
  /// In en, this message translates to:
  /// **'No expense impact for this member.'**
  String get noExpenseImpactForMember;

  /// No description provided for @noExpensesByUserYet.
  ///
  /// In en, this message translates to:
  /// **'No expenses for {name} yet.'**
  String noExpensesByUserYet(Object name);

  /// No description provided for @noExpensesYet.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet.'**
  String get noExpensesYet;

  /// No description provided for @noExtraUsersToAdd.
  ///
  /// In en, this message translates to:
  /// **'No extra users to add.'**
  String get noExtraUsersToAdd;

  /// No description provided for @noInternetDeleteQueued.
  ///
  /// In en, this message translates to:
  /// **'No internet. Delete queued.'**
  String get noInternetDeleteQueued;

  /// No description provided for @noInternetExpenseQueued.
  ///
  /// In en, this message translates to:
  /// **'No internet. Expense queued.'**
  String get noInternetExpenseQueued;

  /// No description provided for @noInternetUpdateQueued.
  ///
  /// In en, this message translates to:
  /// **'No internet. Update queued.'**
  String get noInternetUpdateQueued;

  /// No description provided for @noMatchingRows.
  ///
  /// In en, this message translates to:
  /// **'No matching rows.'**
  String get noMatchingRows;

  /// No description provided for @noMembersFound.
  ///
  /// In en, this message translates to:
  /// **'No members found.'**
  String get noMembersFound;

  /// No description provided for @noNewMembersAdded.
  ///
  /// In en, this message translates to:
  /// **'These people are already members or have pending invitations.'**
  String get noNewMembersAdded;

  /// No description provided for @noNotePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No note'**
  String get noNotePlaceholder;

  /// No description provided for @notificationsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notificationsToday;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Updates about trips, expenses and friends will appear here.'**
  String get notificationsEmptyBody;

  /// No description provided for @notificationsCached.
  ///
  /// In en, this message translates to:
  /// **'Offline — showing saved notifications.'**
  String get notificationsCached;

  /// No description provided for @notificationsRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh. Previously loaded notifications are shown.'**
  String get notificationsRefreshFailed;

  /// No description provided for @notificationsJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get notificationsJustNow;

  /// No description provided for @notificationsMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String notificationsMinutesAgo(int count);

  /// No description provided for @notificationsHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String notificationsHoursAgo(int count);

  /// No description provided for @notificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsUnread;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotificationsYet;

  /// No description provided for @noParticipantData.
  ///
  /// In en, this message translates to:
  /// **'No participant data.'**
  String get noParticipantData;

  /// No description provided for @noParticipantsSelected.
  ///
  /// In en, this message translates to:
  /// **'No participants selected.'**
  String get noParticipantsSelected;

  /// No description provided for @noPaymentRowsInTrip.
  ///
  /// In en, this message translates to:
  /// **'No payment rows in this trip.'**
  String get noPaymentRowsInTrip;

  /// No description provided for @noPaymentsNeeded.
  ///
  /// In en, this message translates to:
  /// **'No payments needed.'**
  String get noPaymentsNeeded;

  /// No description provided for @noPicksYet.
  ///
  /// In en, this message translates to:
  /// **'No picks yet.'**
  String get noPicksYet;

  /// No description provided for @noSettlementActivityForMember.
  ///
  /// In en, this message translates to:
  /// **'No settlement activity for this member.'**
  String get noSettlementActivityForMember;

  /// No description provided for @noSettlementRowsYet.
  ///
  /// In en, this message translates to:
  /// **'No settlement rows yet.'**
  String get noSettlementRowsYet;

  /// No description provided for @noSettlements.
  ///
  /// In en, this message translates to:
  /// **'No settlements'**
  String get noSettlements;

  /// No description provided for @noTransferNeededForFilter.
  ///
  /// In en, this message translates to:
  /// **'No transfer needed for selected filter.'**
  String get noTransferNeededForFilter;

  /// No description provided for @noTransferRowsToShow.
  ///
  /// In en, this message translates to:
  /// **'No transfer rows to show.'**
  String get noTransferRowsToShow;

  /// No description provided for @noTripDataLoaded.
  ///
  /// In en, this message translates to:
  /// **'No trip data loaded.'**
  String get noTripDataLoaded;

  /// No description provided for @noTripsYet.
  ///
  /// In en, this message translates to:
  /// **'No trips yet.'**
  String get noTripsYet;

  /// No description provided for @noUsersFoundYet.
  ///
  /// In en, this message translates to:
  /// **'No users found yet.'**
  String get noUsersFoundYet;

  /// No description provided for @notSetValue.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSetValue;

  /// No description provided for @notYetConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not yet confirmed'**
  String get notYetConfirmedTitle;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Dinner, taxi, tickets...'**
  String get noteHint;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @noteMustBeMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Note must be at most {max} chars.'**
  String noteMustBeMaxChars(Object max);

  /// No description provided for @notificationFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notificationFallbackTitle;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationHeadlineExpense.
  ///
  /// In en, this message translates to:
  /// **'{name} added an expense'**
  String notificationHeadlineExpense(String name);

  /// No description provided for @notificationHeadlineSentYou.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you {amount}'**
  String notificationHeadlineSentYou(String name, String amount);

  /// No description provided for @notificationHeadlineFriendRequest.
  ///
  /// In en, this message translates to:
  /// **'{name} wants to be friends'**
  String notificationHeadlineFriendRequest(String name);

  /// No description provided for @notificationHeadlineFriendAccepted.
  ///
  /// In en, this message translates to:
  /// **'{name} is now your friend'**
  String notificationHeadlineFriendAccepted(String name);

  /// No description provided for @notificationHeadlineMentioned.
  ///
  /// In en, this message translates to:
  /// **'{name} mentioned you'**
  String notificationHeadlineMentioned(String name);

  /// No description provided for @notificationHeadlineCommented.
  ///
  /// In en, this message translates to:
  /// **'{name} commented'**
  String notificationHeadlineCommented(String name);

  /// No description provided for @notificationHeadlineInvited.
  ///
  /// In en, this message translates to:
  /// **'Invitation to {trip}'**
  String notificationHeadlineInvited(String trip);

  /// No description provided for @notificationAnswerReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get notificationAnswerReceived;

  /// No description provided for @notificationAnswerNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Not received'**
  String get notificationAnswerNotReceived;

  /// No description provided for @notificationAnswerAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get notificationAnswerAccepted;

  /// No description provided for @notificationAnswerDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get notificationAnswerDeclined;

  /// No description provided for @notificationFriendInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Friend invite'**
  String get notificationFriendInviteTitle;

  /// No description provided for @notificationFriendInviteBody.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a friend invite.'**
  String notificationFriendInviteBody(Object name);

  /// No description provided for @notificationFriendInviteBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'You received a friend invite.'**
  String get notificationFriendInviteBodyGeneric;

  /// No description provided for @notificationFriendInviteAcceptedTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite accepted'**
  String get notificationFriendInviteAcceptedTitle;

  /// No description provided for @notificationFriendInviteAcceptedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} accepted your friend invite.'**
  String notificationFriendInviteAcceptedBody(Object name);

  /// No description provided for @notificationFriendInviteAcceptedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your friend invite was accepted.'**
  String get notificationFriendInviteAcceptedBodyGeneric;

  /// No description provided for @notificationFriendInviteRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite declined'**
  String get notificationFriendInviteRejectedTitle;

  /// No description provided for @notificationFriendInviteRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} declined your friend invite.'**
  String notificationFriendInviteRejectedBody(Object name);

  /// No description provided for @notificationFriendInviteRejectedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your friend invite was declined.'**
  String get notificationFriendInviteRejectedBodyGeneric;

  /// No description provided for @notificationTripAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Added to trip'**
  String get notificationTripAddedTitle;

  /// No description provided for @notificationTripAddedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} added you to trip \"{trip}\".'**
  String notificationTripAddedBody(Object name, Object trip);

  /// No description provided for @notificationTripAddedBodyNoActor.
  ///
  /// In en, this message translates to:
  /// **'You were added to trip \"{trip}\".'**
  String notificationTripAddedBodyNoActor(Object trip);

  /// No description provided for @notificationTripAddedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'You were added to a trip.'**
  String get notificationTripAddedBodyGeneric;

  /// No description provided for @notificationExpenseAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'New expense added'**
  String get notificationExpenseAddedTitle;

  /// No description provided for @notificationExpenseAddedBodyWithTrip.
  ///
  /// In en, this message translates to:
  /// **'{name} added an expense of {amount} in \"{trip}\".'**
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip);

  /// No description provided for @notificationExpenseAddedBodyWithNote.
  ///
  /// In en, this message translates to:
  /// **'{name} added an expense of {amount}: {note}'**
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note);

  /// No description provided for @notificationExpenseAddedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A new expense was added.'**
  String get notificationExpenseAddedBodyGeneric;

  /// No description provided for @notificationCommentMentionTitle.
  ///
  /// In en, this message translates to:
  /// **'You were mentioned in a comment'**
  String get notificationCommentMentionTitle;

  /// No description provided for @notificationCommentMentionBody.
  ///
  /// In en, this message translates to:
  /// **'{name} mentioned you in a comment on \"{note}\".'**
  String notificationCommentMentionBody(Object name, Object note);

  /// No description provided for @notificationCommentMentionBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'{name} mentioned you in a comment.'**
  String notificationCommentMentionBodyGeneric(Object name);

  /// No description provided for @notificationTripFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip finished'**
  String get notificationTripFinishedTitle;

  /// No description provided for @notificationTripFinishedBodySettlementsReady.
  ///
  /// In en, this message translates to:
  /// **'{name} finished \"{trip}\". Settlements are ready.'**
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip);

  /// No description provided for @notificationTripFinishedBodyArchived.
  ///
  /// In en, this message translates to:
  /// **'{name} finished \"{trip}\". Trip is archived.'**
  String notificationTripFinishedBodyArchived(Object name, Object trip);

  /// No description provided for @notificationTripFinishedBodyNoActor.
  ///
  /// In en, this message translates to:
  /// **'\"{trip}\" was finished.'**
  String notificationTripFinishedBodyNoActor(Object trip);

  /// No description provided for @notificationTripFinishedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Trip status was updated.'**
  String get notificationTripFinishedBodyGeneric;

  /// No description provided for @notificationMemberReadyToSettleTitle.
  ///
  /// In en, this message translates to:
  /// **'Member marked ready'**
  String get notificationMemberReadyToSettleTitle;

  /// No description provided for @notificationMemberReadyToSettleBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is ready to settle in \"{trip}\".'**
  String notificationMemberReadyToSettleBody(Object name, Object trip);

  /// No description provided for @notificationMemberReadyToSettleBodyNoActor.
  ///
  /// In en, this message translates to:
  /// **'A member is ready to settle in \"{trip}\".'**
  String notificationMemberReadyToSettleBodyNoActor(Object trip);

  /// No description provided for @notificationMemberReadyToSettleBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A member is ready to settle.'**
  String get notificationMemberReadyToSettleBodyGeneric;

  /// No description provided for @notificationTripReadyToSettleTitle.
  ///
  /// In en, this message translates to:
  /// **'All members are ready'**
  String get notificationTripReadyToSettleTitle;

  /// No description provided for @notificationTripReadyToSettleBody.
  ///
  /// In en, this message translates to:
  /// **'All members marked ready in \"{trip}\". You can start settlements.'**
  String notificationTripReadyToSettleBody(Object trip);

  /// No description provided for @notificationTripReadyToSettleBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'All members are ready. You can start settlements.'**
  String get notificationTripReadyToSettleBodyGeneric;

  /// No description provided for @notificationSettlementReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement reminder'**
  String get notificationSettlementReminderTitle;

  /// No description provided for @notificationSettlementReminderBodyMarkSent.
  ///
  /// In en, this message translates to:
  /// **'{actor} reminded {target} to mark {amount} as sent.'**
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target);

  /// No description provided for @notificationSettlementReminderBodyConfirm.
  ///
  /// In en, this message translates to:
  /// **'{actor} reminded {target} to confirm receiving {amount}.'**
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target);

  /// No description provided for @notificationSettlementReminderBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'You received a settlement reminder.'**
  String get notificationSettlementReminderBodyGeneric;

  /// No description provided for @notificationPaymentReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment reminder'**
  String get notificationPaymentReminderTitle;

  /// No description provided for @notificationPaymentReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Reminder: please mark {amount} as sent to {target} in \"{trip}\".'**
  String notificationPaymentReminderBody(Object amount, Object target, Object trip);

  /// No description provided for @notificationPaymentReminderBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Reminder: please mark the payment as sent.'**
  String get notificationPaymentReminderBodyGeneric;

  /// No description provided for @notificationConfirmationReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirmation reminder'**
  String get notificationConfirmationReminderTitle;

  /// No description provided for @notificationConfirmationReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Reminder: please confirm receiving {amount} from {payer} in \"{trip}\".'**
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip);

  /// No description provided for @notificationConfirmationReminderBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Reminder: please confirm receiving the payment.'**
  String get notificationConfirmationReminderBodyGeneric;

  /// No description provided for @notificationTripStartsTomorrowTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip starts tomorrow'**
  String get notificationTripStartsTomorrowTitle;

  /// No description provided for @notificationTripStartsTomorrowBody.
  ///
  /// In en, this message translates to:
  /// **'\"{trip}\" starts tomorrow.'**
  String notificationTripStartsTomorrowBody(String trip);

  /// No description provided for @notificationTripStartsTomorrowBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your trip starts tomorrow.'**
  String get notificationTripStartsTomorrowBodyGeneric;

  /// No description provided for @notificationQuickSplitAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick split'**
  String get notificationQuickSplitAddedTitle;

  /// No description provided for @notificationQuickSplitAddedBodyWithNote.
  ///
  /// In en, this message translates to:
  /// **'{name} added you to a quick split: {note}'**
  String notificationQuickSplitAddedBodyWithNote(String name, String note);

  /// No description provided for @notificationQuickSplitAddedBodyWithAmount.
  ///
  /// In en, this message translates to:
  /// **'{name} added you to a quick split of {amount}'**
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount);

  /// No description provided for @notificationQuickSplitAddedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'You were added to a quick split.'**
  String get notificationQuickSplitAddedBodyGeneric;

  /// No description provided for @notificationSettlementSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer marked as sent'**
  String get notificationSettlementSentTitle;

  /// No description provided for @notificationSettlementSentBody.
  ///
  /// In en, this message translates to:
  /// **'{name} marked {amount} as sent to you.'**
  String notificationSettlementSentBody(Object amount, Object name);

  /// No description provided for @notificationSettlementSentBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A transfer was marked as sent.'**
  String get notificationSettlementSentBodyGeneric;

  /// No description provided for @notificationSettlementConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer confirmed'**
  String get notificationSettlementConfirmedTitle;

  /// No description provided for @notificationSettlementConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} confirmed receiving {amount} from you.'**
  String notificationSettlementConfirmedBody(Object amount, Object name);

  /// No description provided for @notificationSettlementConfirmedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A transfer was confirmed.'**
  String get notificationSettlementConfirmedBodyGeneric;

  /// No description provided for @offlineQueuePendingChanges.
  ///
  /// In en, this message translates to:
  /// **'Offline queue: {count, plural, one{{count} pending change} other{{count} pending changes}}'**
  String offlineQueuePendingChanges(num count);

  /// No description provided for @syncAllSynced.
  ///
  /// In en, this message translates to:
  /// **'All synced'**
  String get syncAllSynced;

  /// No description provided for @syncChangesWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting to sync'**
  String syncChangesWaiting(Object count);

  /// No description provided for @syncFailedTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Sync failed, tap to retry'**
  String get syncFailedTapToRetry;

  /// No description provided for @offlineQueueStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline queue'**
  String get offlineQueueStatus;

  /// No description provided for @offlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineStatus;

  /// No description provided for @onlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get onlineStatus;

  /// No description provided for @onlyCreatorCanFinishTrip.
  ///
  /// In en, this message translates to:
  /// **'Only trip creator can finish the trip.'**
  String get onlyCreatorCanFinishTrip;

  /// No description provided for @openLabel.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openLabel;

  /// No description provided for @openReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Open receipt'**
  String get openReceiptAction;

  /// No description provided for @openSettlements.
  ///
  /// In en, this message translates to:
  /// **'Open settlements'**
  String get openSettlements;

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTitle;

  /// No description provided for @owesLabel.
  ///
  /// In en, this message translates to:
  /// **'Owes'**
  String get owesLabel;

  /// No description provided for @paidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get paidByLabel;

  /// No description provided for @paidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidLabel;

  /// No description provided for @paidOwesLine.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid}  -  Owes {owes}'**
  String paidOwesLine(Object owes, Object paid);

  /// No description provided for @participantsEmptyMeansAll.
  ///
  /// In en, this message translates to:
  /// **'Participants (empty = all members)'**
  String get participantsEmptyMeansAll;

  /// No description provided for @participantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participantsTitle;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordComplexityHelper.
  ///
  /// In en, this message translates to:
  /// **'Use at least 1 uppercase letter, 1 number and 1 symbol.'**
  String get passwordComplexityHelper;

  /// No description provided for @passwordComplexityValidation.
  ///
  /// In en, this message translates to:
  /// **'Password must include 1 uppercase letter, 1 number and 1 symbol.'**
  String get passwordComplexityValidation;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get passwordMinLength;

  /// No description provided for @passwordMinLengthShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordMinLengthShort;

  /// No description provided for @passwordResetComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Password reset coming soon.'**
  String get passwordResetComingSoon;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @payerName.
  ///
  /// In en, this message translates to:
  /// **'{name} (payer)'**
  String payerName(Object name);

  /// No description provided for @pendingLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingLabel;

  /// No description provided for @pendingPaymentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Payments still waiting for full confirmation.'**
  String get pendingPaymentsSubtitle;

  /// No description provided for @percentLabel.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get percentLabel;

  /// No description provided for @percentSplitMustBe100.
  ///
  /// In en, this message translates to:
  /// **'Percent split must sum to exactly 100%.'**
  String get percentSplitMustBe100;

  /// No description provided for @percentWithValue.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String percentWithValue(Object value);

  /// No description provided for @percentagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Percentages'**
  String get percentagesLabel;

  /// No description provided for @pickAtLeastOneParticipant.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one participant.'**
  String get pickAtLeastOneParticipant;

  /// No description provided for @pickMembersGenerateTurn.
  ///
  /// In en, this message translates to:
  /// **'Pick members and generate a turn.'**
  String get pickMembersGenerateTurn;

  /// No description provided for @pickedCycleCompleted.
  ///
  /// In en, this message translates to:
  /// **'{name} picked. Cycle completed.'**
  String pickedCycleCompleted(Object name);

  /// No description provided for @pickedUser.
  ///
  /// In en, this message translates to:
  /// **'{name} picked.'**
  String pickedUser(Object name);

  /// No description provided for @profileRefreshCachedData.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh profile. Showing cached data.'**
  String get profileRefreshCachedData;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileUpdated;

  /// No description provided for @uploadAvatarAction.
  ///
  /// In en, this message translates to:
  /// **'Upload avatar'**
  String get uploadAvatarAction;

  /// No description provided for @takePhotoAction.
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get takePhotoAction;

  /// No description provided for @chooseFromLibraryAction.
  ///
  /// In en, this message translates to:
  /// **'Choose from Library'**
  String get chooseFromLibraryAction;

  /// No description provided for @removeAvatarAction.
  ///
  /// In en, this message translates to:
  /// **'Remove avatar'**
  String get removeAvatarAction;

  /// No description provided for @avatarUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Avatar updated.'**
  String get avatarUpdatedMessage;

  /// No description provided for @avatarRemovedMessage.
  ///
  /// In en, this message translates to:
  /// **'Avatar removed.'**
  String get avatarRemovedMessage;

  /// No description provided for @avatarFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Avatar file is too large (max 5 MB).'**
  String get avatarFileTooLarge;

  /// No description provided for @avatarPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load avatar image.'**
  String get avatarPickFailed;

  /// No description provided for @queueAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get queueAddExpense;

  /// No description provided for @queueAddExpenseAmount.
  ///
  /// In en, this message translates to:
  /// **'Queued: add expense {amount}'**
  String queueAddExpenseAmount(Object amount);

  /// No description provided for @queueDeleteExpense.
  ///
  /// In en, this message translates to:
  /// **'Delete expense'**
  String get queueDeleteExpense;

  /// No description provided for @queueDeleteExpenseWithId.
  ///
  /// In en, this message translates to:
  /// **'Queued: delete expense #{id}'**
  String queueDeleteExpenseWithId(Object id);

  /// No description provided for @queuePendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Queue pending'**
  String get queuePendingStatus;

  /// No description provided for @queueUpdateExpense.
  ///
  /// In en, this message translates to:
  /// **'Update expense'**
  String get queueUpdateExpense;

  /// No description provided for @queueUpdateExpenseWithId.
  ///
  /// In en, this message translates to:
  /// **'Queued: update expense #{id}'**
  String queueUpdateExpenseWithId(Object id);

  /// No description provided for @queuedChange.
  ///
  /// In en, this message translates to:
  /// **'Queued change'**
  String get queuedChange;

  /// No description provided for @queuedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Queued changes ({count})'**
  String queuedChangesTitle(Object count);

  /// No description provided for @queuedCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Queued ({count})'**
  String queuedCountLabel(Object count);

  /// No description provided for @randomCycleDrawLeft.
  ///
  /// In en, this message translates to:
  /// **'Cycle {cycleNo}, draw {drawNo} - {remaining} left'**
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining);

  /// No description provided for @receiptFallbackName.
  ///
  /// In en, this message translates to:
  /// **'receipt'**
  String get receiptFallbackName;

  /// No description provided for @receiptLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Receipt link is invalid.'**
  String get receiptLinkInvalid;

  /// No description provided for @receiptOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt (optional)'**
  String get receiptOptionalLabel;

  /// No description provided for @recentPicksTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent picks'**
  String get recentPicksTitle;

  /// No description provided for @reloadProfile.
  ///
  /// In en, this message translates to:
  /// **'Reload profile'**
  String get reloadProfile;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @removeCurrentReceipt.
  ///
  /// In en, this message translates to:
  /// **'Remove current receipt'**
  String get removeCurrentReceipt;

  /// No description provided for @repeatNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat new password'**
  String get repeatNewPasswordLabel;

  /// No description provided for @repeatPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPasswordLabel;

  /// No description provided for @requestFailedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Request failed. Try again.'**
  String get requestFailedTryAgain;

  /// No description provided for @retryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryAction;

  /// No description provided for @rowsLabel.
  ///
  /// In en, this message translates to:
  /// **'Rows'**
  String get rowsLabel;

  /// No description provided for @backToLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLoginAction;

  /// No description provided for @saveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveAction;

  /// No description provided for @saveCredentialsButton.
  ///
  /// In en, this message translates to:
  /// **'Save credentials'**
  String get saveCredentialsButton;

  /// No description provided for @saveProfileButton.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get saveProfileButton;

  /// No description provided for @sendResetLinkButton.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLinkButton;

  /// No description provided for @searchUsersHint.
  ///
  /// In en, this message translates to:
  /// **'Search people by name or email'**
  String get searchUsersHint;

  /// No description provided for @selectedPeopleLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected people'**
  String get selectedPeopleLabel;

  /// No description provided for @noSearchMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching users found.'**
  String get noSearchMatches;

  /// No description provided for @savingButton.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get savingButton;

  /// No description provided for @selectAtLeastTwoMembers.
  ///
  /// In en, this message translates to:
  /// **'Select at least two members.'**
  String get selectAtLeastTwoMembers;

  /// No description provided for @selectMembersHint.
  ///
  /// In en, this message translates to:
  /// **'Select members'**
  String get selectMembersHint;

  /// No description provided for @selectedFileLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected: {name}'**
  String selectedFileLabel(Object name);

  /// No description provided for @selectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedLabel;

  /// No description provided for @selectedUserFallback.
  ///
  /// In en, this message translates to:
  /// **'Selected user'**
  String get selectedUserFallback;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settleUpAction.
  ///
  /// In en, this message translates to:
  /// **'Settle up'**
  String get settleUpAction;

  /// No description provided for @settledLabel.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settledLabel;

  /// No description provided for @settledStatus.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settledStatus;

  /// No description provided for @settlementActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Transfers linked to this member.'**
  String get settlementActivitySubtitle;

  /// No description provided for @settlementActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement activity'**
  String get settlementActivityTitle;

  /// No description provided for @settlementCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement completed'**
  String get settlementCompletedTitle;

  /// No description provided for @settlementConfirmedProgress.
  ///
  /// In en, this message translates to:
  /// **'{confirmed}/{total} confirmed'**
  String settlementConfirmedProgress(Object confirmed, Object total);

  /// No description provided for @settlementCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} settlements'**
  String settlementCountLabel(Object count);

  /// No description provided for @settlementImpactTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement impact'**
  String get settlementImpactTitle;

  /// No description provided for @settlementImpactWithFilter.
  ///
  /// In en, this message translates to:
  /// **'Settlement impact: {name}'**
  String settlementImpactWithFilter(Object name);

  /// No description provided for @settlementInProgress.
  ///
  /// In en, this message translates to:
  /// **'Settlement in progress'**
  String get settlementInProgress;

  /// No description provided for @settlementInProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement in progress'**
  String get settlementInProgressTitle;

  /// No description provided for @settlementLabel.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get settlementLabel;

  /// No description provided for @settlementOverviewArchivedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip archived. All settlements completed.'**
  String get settlementOverviewArchivedSubtitle;

  /// No description provided for @settlementOverviewInProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track settlement confirmations.'**
  String get settlementOverviewInProgressSubtitle;

  /// No description provided for @settlementOverviewPreviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Preview transfers for when trip finishes.'**
  String get settlementOverviewPreviewSubtitle;

  /// No description provided for @settlementPreview.
  ///
  /// In en, this message translates to:
  /// **'Settlement preview'**
  String get settlementPreview;

  /// No description provided for @settlementPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement preview'**
  String get settlementPreviewTitle;

  /// No description provided for @settlementProgressTripArchived.
  ///
  /// In en, this message translates to:
  /// **'Trip archived'**
  String get settlementProgressTripArchived;

  /// No description provided for @settlementWithId.
  ///
  /// In en, this message translates to:
  /// **'Settlement #{id}'**
  String settlementWithId(Object id);

  /// No description provided for @settlements.
  ///
  /// In en, this message translates to:
  /// **'Settlements'**
  String get settlements;

  /// No description provided for @settlementsAlreadyCompletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Settlements already completed.'**
  String get settlementsAlreadyCompletedSubtitle;

  /// No description provided for @settlementsDone.
  ///
  /// In en, this message translates to:
  /// **'Settlements done'**
  String get settlementsDone;

  /// No description provided for @settlingStatus.
  ///
  /// In en, this message translates to:
  /// **'Settling'**
  String get settlingStatus;

  /// No description provided for @shareUnit.
  ///
  /// In en, this message translates to:
  /// **'share'**
  String get shareUnit;

  /// No description provided for @sharesLabel.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get sharesLabel;

  /// No description provided for @sharesMustBePositiveIntegers.
  ///
  /// In en, this message translates to:
  /// **'Shares must be positive whole numbers.'**
  String get sharesMustBePositiveIntegers;

  /// No description provided for @sharesWithValue.
  ///
  /// In en, this message translates to:
  /// **'Shares: {value}'**
  String sharesWithValue(Object value);

  /// No description provided for @showActiveTrips.
  ///
  /// In en, this message translates to:
  /// **'Show active trips'**
  String get showActiveTrips;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUpButton;

  /// No description provided for @splitBreakdownSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the expense is split'**
  String get splitBreakdownSubtitle;

  /// No description provided for @splitBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Split breakdown'**
  String get splitBreakdownTitle;

  /// No description provided for @splitHintEqual.
  ///
  /// In en, this message translates to:
  /// **'Split equally between selected participants.'**
  String get splitHintEqual;

  /// No description provided for @splitHintExact.
  ///
  /// In en, this message translates to:
  /// **'Enter exact amount for each participant. Sum must match total.'**
  String get splitHintExact;

  /// No description provided for @splitHintPercent.
  ///
  /// In en, this message translates to:
  /// **'Enter percentage for each participant. Sum must be 100%.'**
  String get splitHintPercent;

  /// No description provided for @splitHintShares.
  ///
  /// In en, this message translates to:
  /// **'Enter share units (1, 2, 3...). Cost is split proportionally.'**
  String get splitHintShares;

  /// No description provided for @splitLabel.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get splitLabel;

  /// No description provided for @splitLabelValue.
  ///
  /// In en, this message translates to:
  /// **'Split: {value}'**
  String splitLabelValue(Object value);

  /// No description provided for @splitModeEqual.
  ///
  /// In en, this message translates to:
  /// **'Equal split ({target})'**
  String splitModeEqual(Object target);

  /// No description provided for @splitModeExact.
  ///
  /// In en, this message translates to:
  /// **'Exact amounts ({target})'**
  String splitModeExact(Object target);

  /// No description provided for @splitModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Split mode'**
  String get splitModeLabel;

  /// No description provided for @splitModePercent.
  ///
  /// In en, this message translates to:
  /// **'Percentages ({target})'**
  String splitModePercent(Object target);

  /// No description provided for @splitModeShares.
  ///
  /// In en, this message translates to:
  /// **'Shares ({target})'**
  String splitModeShares(Object target);

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get statusSent;

  /// No description provided for @statusSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get statusSuggested;

  /// No description provided for @statusWithValue.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String statusWithValue(Object status);

  /// No description provided for @suggestedTransferDirections.
  ///
  /// In en, this message translates to:
  /// **'Suggested transfer directions'**
  String get suggestedTransferDirections;

  /// No description provided for @suggestedTransferFromExpense.
  ///
  /// In en, this message translates to:
  /// **'Suggested transfer from expense'**
  String get suggestedTransferFromExpense;

  /// No description provided for @suggestedTransferRows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} suggested transfer row} other{{count} suggested transfer rows}}'**
  String suggestedTransferRows(num count);

  /// No description provided for @suggestedTransfersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expected payer -> receiver rows.'**
  String get suggestedTransfersSubtitle;

  /// No description provided for @suggestedTransfersTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested transfers'**
  String get suggestedTransfersTitle;

  /// No description provided for @summarySettledUp.
  ///
  /// In en, this message translates to:
  /// **'Settled up'**
  String get summarySettledUp;

  /// No description provided for @summaryYouAreOwed.
  ///
  /// In en, this message translates to:
  /// **'They owe you'**
  String get summaryYouAreOwed;

  /// No description provided for @summaryYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get summaryYouOwe;

  /// No description provided for @syncAction.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get syncAction;

  /// No description provided for @syncNowAction.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNowAction;

  /// No description provided for @syncingStatus.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get syncingStatus;

  /// No description provided for @tapToViewDetails.
  ///
  /// In en, this message translates to:
  /// **'Tap to view details'**
  String get tapToViewDetails;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @themeModeDarkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Soft dark (not pure black)'**
  String get themeModeDarkSubtitle;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeModeSystem;

  /// No description provided for @themeModeSystemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use device appearance'**
  String get themeModeSystemSubtitle;

  /// No description provided for @toDirection.
  ///
  /// In en, this message translates to:
  /// **'To {name}'**
  String toDirection(Object name);

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalLabel;

  /// No description provided for @travelerFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Traveler'**
  String get travelerFallbackName;

  /// No description provided for @tripAlreadyClosed.
  ///
  /// In en, this message translates to:
  /// **'Trip already closed.'**
  String get tripAlreadyClosed;

  /// No description provided for @tripArchivedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Trip is archived. Read-only mode.'**
  String get tripArchivedReadOnly;

  /// No description provided for @tripClosedExpenseEditingDisabled.
  ///
  /// In en, this message translates to:
  /// **'Trip is closed. Expense editing is disabled.'**
  String get tripClosedExpenseEditingDisabled;

  /// No description provided for @tripClosedExpensesReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Trip is closed. Expenses are read-only.'**
  String get tripClosedExpensesReadOnly;

  /// No description provided for @tripClosedRandomDisabled.
  ///
  /// In en, this message translates to:
  /// **'Trip is closed. Random draw is disabled.'**
  String get tripClosedRandomDisabled;

  /// No description provided for @tripCreated.
  ///
  /// In en, this message translates to:
  /// **'Trip \"{name}\" created.'**
  String tripCreated(Object name);

  /// No description provided for @tripFinished.
  ///
  /// In en, this message translates to:
  /// **'Trip finished.'**
  String get tripFinished;

  /// No description provided for @tripFinishedCompleteSettlements.
  ///
  /// In en, this message translates to:
  /// **'Trip is finished. Complete settlements.'**
  String get tripFinishedCompleteSettlements;

  /// No description provided for @tripFinishedSettlementStarted.
  ///
  /// In en, this message translates to:
  /// **'Trip finished. Settlement started.'**
  String get tripFinishedSettlementStarted;

  /// No description provided for @tripFullySettledArchived.
  ///
  /// In en, this message translates to:
  /// **'Trip fully settled and archived.'**
  String get tripFullySettledArchived;

  /// No description provided for @tripNameHint.
  ///
  /// In en, this message translates to:
  /// **'Austria ski trip'**
  String get tripNameHint;

  /// No description provided for @tripNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get tripNameLabel;

  /// No description provided for @tripNameLengthValidation.
  ///
  /// In en, this message translates to:
  /// **'Trip name must be at least 2 characters.'**
  String get tripNameLengthValidation;

  /// No description provided for @tripSnapshotTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip snapshot'**
  String get tripSnapshotTitle;

  /// No description provided for @tripTitleShort.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get tripTitleShort;

  /// No description provided for @tripStatusWithValue.
  ///
  /// In en, this message translates to:
  /// **'Trip status: {status}'**
  String tripStatusWithValue(Object status);

  /// No description provided for @tripWithId.
  ///
  /// In en, this message translates to:
  /// **'Trip #{id}'**
  String tripWithId(Object id);

  /// No description provided for @unexpectedErrorLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error loading profile'**
  String get unexpectedErrorLoadingProfile;

  /// No description provided for @unexpectedErrorLoadingTripData.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error loading trip data'**
  String get unexpectedErrorLoadingTripData;

  /// No description provided for @unexpectedErrorLoadingTrips.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error loading trips'**
  String get unexpectedErrorLoadingTrips;

  /// No description provided for @unexpectedErrorSavingChanges.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error saving changes'**
  String get unexpectedErrorSavingChanges;

  /// No description provided for @unexpectedErrorSavingCredentials.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error saving credentials'**
  String get unexpectedErrorSavingCredentials;

  /// No description provided for @unexpectedErrorUpdatingProfile.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error updating profile'**
  String get unexpectedErrorUpdatingProfile;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @unknownLabel.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownLabel;

  /// No description provided for @unreadLabel.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unreadLabel;

  /// No description provided for @unreadUpdates.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} unread update} other{{count} unread updates}}'**
  String unreadUpdates(num count);

  /// No description provided for @missingTripRouteArgument.
  ///
  /// In en, this message translates to:
  /// **'Missing trip route argument.'**
  String get missingTripRouteArgument;

  /// No description provided for @userIdLabel.
  ///
  /// In en, this message translates to:
  /// **'User ID: {id}'**
  String userIdLabel(Object id);

  /// No description provided for @userPaidOwesNetLine.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid}  -  Owes {owes}  -  Net {net}'**
  String userPaidOwesNetLine(Object net, Object owes, Object paid);

  /// No description provided for @userWithId.
  ///
  /// In en, this message translates to:
  /// **'User {id}'**
  String userWithId(Object id);

  /// No description provided for @valueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get valueLabel;

  /// No description provided for @viewAllTrips.
  ///
  /// In en, this message translates to:
  /// **'View all trips'**
  String get viewAllTrips;

  /// No description provided for @viewByPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'View by person'**
  String get viewByPersonTitle;

  /// No description provided for @whoOwesWhatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who paid and who owes.'**
  String get whoOwesWhatSubtitle;

  /// No description provided for @whoOwesWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'Who owes what'**
  String get whoOwesWhatTitle;

  /// No description provided for @whoOwesWhatWithFilter.
  ///
  /// In en, this message translates to:
  /// **'Who owes what: {name}'**
  String whoOwesWhatWithFilter(Object name);

  /// No description provided for @whyPaymentExistsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expense rows contributing to this transfer.'**
  String get whyPaymentExistsSubtitle;

  /// No description provided for @whyPaymentExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Why this payment exists'**
  String get whyPaymentExistsTitle;

  /// No description provided for @youLabel.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youLabel;

  /// No description provided for @youSettledForExpense.
  ///
  /// In en, this message translates to:
  /// **'You settled for this expense.'**
  String get youSettledForExpense;

  /// No description provided for @youShouldPay.
  ///
  /// In en, this message translates to:
  /// **'You should pay {amount}'**
  String youShouldPay(Object amount);

  /// No description provided for @youShouldReceive.
  ///
  /// In en, this message translates to:
  /// **'You should receive {amount}'**
  String youShouldReceive(Object amount);

  /// Label for the user's own share of the spending. A noun phrase, not a sentence.
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get yourShare;

  /// No description provided for @yourTrips.
  ///
  /// In en, this message translates to:
  /// **'Your trips'**
  String get yourTrips;

  /// No description provided for @homeYourActiveTrips.
  ///
  /// In en, this message translates to:
  /// **'Your active trips'**
  String get homeYourActiveTrips;

  /// No description provided for @quickSplitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick splits'**
  String get quickSplitsTitle;

  /// No description provided for @homeYourQuickSplits.
  ///
  /// In en, this message translates to:
  /// **'Your quick splits'**
  String get homeYourQuickSplits;

  /// No description provided for @quickSplitLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick split'**
  String get quickSplitLabel;

  /// No description provided for @quickSplitTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Not part of a trip'**
  String get quickSplitTargetHint;

  /// No description provided for @expenseTargetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to'**
  String get expenseTargetTitle;

  /// No description provided for @expenseTargetChange.
  ///
  /// In en, this message translates to:
  /// **'change'**
  String get expenseTargetChange;

  /// No description provided for @quickSplitSplitAction.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get quickSplitSplitAction;

  /// No description provided for @quickSplitAddPerson.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get quickSplitAddPerson;

  /// No description provided for @quickSplitAddPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Add someone'**
  String get quickSplitAddPersonTitle;

  /// No description provided for @quickSplitNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name (no app needed)'**
  String get quickSplitNameHint;

  /// No description provided for @quickSplitFriendsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load friends. You can still add a name.'**
  String get quickSplitFriendsFailed;

  /// No description provided for @quickSplitNeedTwoPeople.
  ///
  /// In en, this message translates to:
  /// **'Add at least one more person.'**
  String get quickSplitNeedTwoPeople;

  /// No description provided for @quickSplitShareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get quickSplitShareResult;

  /// No description provided for @quickSplitShareTotal.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}, paid by {name}'**
  String quickSplitShareTotal(String amount, String name);

  /// No description provided for @quickSplitShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share.'**
  String get quickSplitShareFailed;

  /// No description provided for @quickSplitShareLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Share a link'**
  String get quickSplitShareLinkTitle;

  /// No description provided for @quickSplitShareLinkBody.
  ///
  /// In en, this message translates to:
  /// **'Anyone with the link can see this bill: who paid and each person\'s part. They don\'t need the app. The link works for 90 days.'**
  String get quickSplitShareLinkBody;

  /// No description provided for @quickSplitShareIncludeReceipt.
  ///
  /// In en, this message translates to:
  /// **'Include the receipt photo'**
  String get quickSplitShareIncludeReceipt;

  /// No description provided for @quickSplitShareLinkAction.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get quickSplitShareLinkAction;

  /// No description provided for @quickSplitSharedUntil.
  ///
  /// In en, this message translates to:
  /// **'Shared by link until {date}'**
  String quickSplitSharedUntil(String date);

  /// No description provided for @quickSplitStopSharing.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get quickSplitStopSharing;

  /// No description provided for @quickSplitStopSharingDone.
  ///
  /// In en, this message translates to:
  /// **'The link no longer works.'**
  String get quickSplitStopSharingDone;

  /// No description provided for @quickSplitStopSharingFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t stop sharing.'**
  String get quickSplitStopSharingFailed;

  /// No description provided for @quickSplitPaidBy.
  ///
  /// In en, this message translates to:
  /// **'paid by {name}'**
  String quickSplitPaidBy(String name);

  /// No description provided for @quickSplitOfTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String quickSplitOfTotal(String total);

  /// No description provided for @quickSplitYourPart.
  ///
  /// In en, this message translates to:
  /// **'your part {amount}'**
  String quickSplitYourPart(String amount);

  /// No description provided for @quickSplitAddToTrip.
  ///
  /// In en, this message translates to:
  /// **'Add to a trip'**
  String get quickSplitAddToTrip;

  /// No description provided for @quickSplitAddToTripHint.
  ///
  /// In en, this message translates to:
  /// **'Becomes a trip expense'**
  String get quickSplitAddToTripHint;

  /// No description provided for @quickSplitAddToTripOnlyPayer.
  ///
  /// In en, this message translates to:
  /// **'Only the person who paid can add it to a trip.'**
  String get quickSplitAddToTripOnlyPayer;

  /// No description provided for @quickSplitNoActiveTrip.
  ///
  /// In en, this message translates to:
  /// **'You have no active trip.'**
  String get quickSplitNoActiveTrip;

  /// No description provided for @quickSplitStillListed.
  ///
  /// In en, this message translates to:
  /// **'Added to the trip, but it\'s still in Quick splits.'**
  String get quickSplitStillListed;

  /// No description provided for @quickSplitDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete quick split?'**
  String get quickSplitDeleteTitle;

  /// No description provided for @quickSplitDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'It disappears for everyone in it.'**
  String get quickSplitDeleteMessage;

  /// No description provided for @quickSplitDeleted.
  ///
  /// In en, this message translates to:
  /// **'Quick split deleted'**
  String get quickSplitDeleted;

  /// No description provided for @quickSplitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Quick splits you\'re in show up here.'**
  String get quickSplitsEmpty;

  /// No description provided for @quickSplitsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load quick splits.'**
  String get quickSplitsLoadFailed;

  /// No description provided for @quickSplitsOffline.
  ///
  /// In en, this message translates to:
  /// **'Quick splits need internet.'**
  String get quickSplitsOffline;

  /// No description provided for @quickSplitsShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get quickSplitsShowMore;

  /// No description provided for @receiptButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Scan or pick a receipt'**
  String get receiptButtonTooltip;

  /// No description provided for @scanReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Scan receipt'**
  String get scanReceiptAction;

  /// No description provided for @homeYourArchivedTrips.
  ///
  /// In en, this message translates to:
  /// **'Your archived trips'**
  String get homeYourArchivedTrips;

  /// No description provided for @authIntroSplitSmarter.
  ///
  /// In en, this message translates to:
  /// **'Split smarter.'**
  String get authIntroSplitSmarter;

  /// No description provided for @authIntroTravelFree.
  ///
  /// In en, this message translates to:
  /// **'Travel free.'**
  String get authIntroTravelFree;

  /// No description provided for @authIntroTrackSharedCostsAcrossCurrenciesSettleInstantlyNo.
  ///
  /// In en, this message translates to:
  /// **'Track shared costs across currencies and settle up instantly - no awkward IOUs.'**
  String get authIntroTrackSharedCostsAcrossCurrenciesSettleInstantlyNo;

  /// No description provided for @authIntroPlanTogether.
  ///
  /// In en, this message translates to:
  /// **'Plan together.'**
  String get authIntroPlanTogether;

  /// No description provided for @authIntroPayClearly.
  ///
  /// In en, this message translates to:
  /// **'Pay clearly.'**
  String get authIntroPayClearly;

  /// No description provided for @authIntroCreateTripsSecondsAddFriendsKeepEveryExpense.
  ///
  /// In en, this message translates to:
  /// **'Create trips in seconds, add friends, and keep every expense transparent for everyone.'**
  String get authIntroCreateTripsSecondsAddFriendsKeepEveryExpense;

  /// No description provided for @authIntroSettleFast.
  ///
  /// In en, this message translates to:
  /// **'Settle fast.'**
  String get authIntroSettleFast;

  /// No description provided for @authIntroStayFriends.
  ///
  /// In en, this message translates to:
  /// **'Stay friends.'**
  String get authIntroStayFriends;

  /// No description provided for @authIntroFromSharedDinnersFullTripsSplytoKeepsBalances.
  ///
  /// In en, this message translates to:
  /// **'From shared dinners to full trips, Splyto keeps balances fair and stress-free.'**
  String get authIntroFromSharedDinnersFullTripsSplytoKeepsBalances;

  /// No description provided for @authIntroAppleSignFailedPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in failed. Please try again.'**
  String get authIntroAppleSignFailedPleaseTryAgain;

  /// No description provided for @authIntroGoogleSignFailedPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get authIntroGoogleSignFailedPleaseTryAgain;

  /// No description provided for @authIntroCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account.'**
  String get authIntroCreateAccount;

  /// No description provided for @authIntroChooseSign.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to sign up.'**
  String get authIntroChooseSign;

  /// No description provided for @authIntroContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authIntroContinueGoogle;

  /// No description provided for @authIntroContinueApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authIntroContinueApple;

  /// No description provided for @authIntroBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get authIntroBack;

  /// No description provided for @authIntroSplitSettled.
  ///
  /// In en, this message translates to:
  /// **'Split settled'**
  String get authIntroSplitSettled;

  /// No description provided for @authIntroParis3Friends.
  ///
  /// In en, this message translates to:
  /// **'Paris · 3 friends'**
  String get authIntroParis3Friends;

  /// No description provided for @authIntroGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get authIntroGetStarted;

  /// No description provided for @authIntroAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get authIntroAlreadyHaveAccount;

  /// No description provided for @authIntroSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authIntroSignIn;

  /// No description provided for @authIntroSignUpWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign up with email'**
  String get authIntroSignUpWithEmail;

  /// No description provided for @authIntroOr.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get authIntroOr;

  /// No description provided for @authGoogleSignDidNotReturnIdToken.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in did not return an id token.'**
  String get authGoogleSignDidNotReturnIdToken;

  /// No description provided for @authAppleSignAvailableIosDevices.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is available on iOS devices.'**
  String get authAppleSignAvailableIosDevices;

  /// No description provided for @authAppleSignNotAvailableDevice.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is not available on this device.'**
  String get authAppleSignNotAvailableDevice;

  /// No description provided for @authAppleSignDidNotReturnIdentityToken.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in did not return an identity token.'**
  String get authAppleSignDidNotReturnIdentityToken;

  /// No description provided for @authCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get authCancel;

  /// No description provided for @authSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get authSendLink;

  /// No description provided for @authEmailNotVerifiedEnterEmailRequestVerificationLink.
  ///
  /// In en, this message translates to:
  /// **'Email is not verified. Enter your email to request verification link.'**
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink;

  /// No description provided for @authEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Email not verified'**
  String get authEmailNotVerified;

  /// No description provided for @authSendVerificationLinkEmail.
  ///
  /// In en, this message translates to:
  /// **'Send verification link to {email}?'**
  String authSendVerificationLinkEmail(Object email);

  /// No description provided for @authVerificationLinkSentCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Verification link sent. Check your email.'**
  String get authVerificationLinkSentCheckEmail;

  /// No description provided for @authCouldNotSendVerificationLinkPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not send verification link. Please try again.'**
  String get authCouldNotSendVerificationLinkPleaseTryAgain;

  /// No description provided for @authVerificationEmailSentPleaseVerifyEmailBeforeLogging.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent. Please verify your email before logging in.'**
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging;

  /// No description provided for @authVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get authVerifyEmail;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email:'**
  String get authEmailLabel;

  /// No description provided for @authClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get authClose;

  /// No description provided for @authResendLink.
  ///
  /// In en, this message translates to:
  /// **'Resend link'**
  String get authResendLink;

  /// No description provided for @profileAppSettingsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'APP SETTINGS'**
  String get profileAppSettingsSectionTitle;

  /// No description provided for @profileEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get profileEmailVerified;

  /// No description provided for @profileEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get profileEmailNotVerified;

  /// No description provided for @profileEmailSendVerification.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get profileEmailSendVerification;

  /// No description provided for @profileEmailVerificationSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent. Check your inbox.'**
  String get profileEmailVerificationSent;

  /// No description provided for @profileAccountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get profileAccountSectionTitle;

  /// No description provided for @profileAccountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get profileAccountSettings;

  /// No description provided for @profileChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change profile photo'**
  String get profileChangePhoto;

  /// No description provided for @profileAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profileAppearance;

  /// No description provided for @profileThemeDisplayMode.
  ///
  /// In en, this message translates to:
  /// **'Theme & display mode'**
  String get profileThemeDisplayMode;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileDisplayLanguage.
  ///
  /// In en, this message translates to:
  /// **'Display language'**
  String get profileDisplayLanguage;

  /// No description provided for @profileNotificationsSectionHeading.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS'**
  String get profileNotificationsSectionHeading;

  /// No description provided for @profileAppBanners.
  ///
  /// In en, this message translates to:
  /// **'In-app banners'**
  String get profileAppBanners;

  /// No description provided for @profileShowNewNotificationBannersInsideApp.
  ///
  /// In en, this message translates to:
  /// **'Show new notification banners inside app'**
  String get profileShowNewNotificationBannersInsideApp;

  /// No description provided for @profilePushNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get profilePushNotificationsTitle;

  /// No description provided for @profilePhoneNotificationsExpensesFriendsTripsSettlements.
  ///
  /// In en, this message translates to:
  /// **'Phone notifications for expenses, friends, trips and settlements'**
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements;

  /// No description provided for @profileSupportSectionHeading.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT'**
  String get profileSupportSectionHeading;

  /// No description provided for @profileContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get profileContactUs;

  /// No description provided for @profileReportBugSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Report bug / Suggestion'**
  String get profileReportBugSuggestion;

  /// No description provided for @profileRateSplyto.
  ///
  /// In en, this message translates to:
  /// **'Rate Splyto'**
  String get profileRateSplyto;

  /// No description provided for @profileLeaveStoreRating.
  ///
  /// In en, this message translates to:
  /// **'Leave a store rating'**
  String get profileLeaveStoreRating;

  /// No description provided for @profileSecuritySectionHeading.
  ///
  /// In en, this message translates to:
  /// **'SECURITY'**
  String get profileSecuritySectionHeading;

  /// No description provided for @profileAccountAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account and security'**
  String get profileAccountAndSecurity;

  /// No description provided for @profileHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get profileHelpTitle;

  /// No description provided for @profileChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get profileChangePassword;

  /// No description provided for @profileUpdateAccountPassword.
  ///
  /// In en, this message translates to:
  /// **'Update account password'**
  String get profileUpdateAccountPassword;

  /// No description provided for @profileDangerZoneSectionHeading.
  ///
  /// In en, this message translates to:
  /// **'DANGER ZONE'**
  String get profileDangerZoneSectionHeading;

  /// No description provided for @profileManageAccountAccess.
  ///
  /// In en, this message translates to:
  /// **'Manage account access'**
  String get profileManageAccountAccess;

  /// No description provided for @profileMadeWithLabel.
  ///
  /// In en, this message translates to:
  /// **'Made with'**
  String get profileMadeWithLabel;

  /// No description provided for @profileStoreRatingActionWillConnectedNextStep.
  ///
  /// In en, this message translates to:
  /// **'Store rating action will be connected in the next step.'**
  String get profileStoreRatingActionWillConnectedNextStep;

  /// No description provided for @profileFailedSaveNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Failed to save notification settings.'**
  String get profileFailedSaveNotificationSettings;

  /// No description provided for @profilePushNotificationsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'PUSH NOTIFICATIONS'**
  String get profilePushNotificationsSectionTitle;

  /// No description provided for @profileInAppBannersSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'IN-APP BANNERS'**
  String get profileInAppBannersSectionTitle;

  /// No description provided for @profileInAppTripMemberAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Member added to trip'**
  String get profileInAppTripMemberAddedTitle;

  /// No description provided for @profileInAppAutoSettlementReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic settlement reminder'**
  String get profileInAppAutoSettlementReminderTitle;

  /// No description provided for @profileExpenseUpdates.
  ///
  /// In en, this message translates to:
  /// **'Expense updates'**
  String get profileExpenseUpdates;

  /// No description provided for @profileExpenseAddedBannersInsideApp.
  ///
  /// In en, this message translates to:
  /// **'Expense added banners inside app'**
  String get profileExpenseAddedBannersInsideApp;

  /// No description provided for @profileExpenseAddedNotificationsPhone.
  ///
  /// In en, this message translates to:
  /// **'Expense added notifications to phone'**
  String get profileExpenseAddedNotificationsPhone;

  /// No description provided for @profileFriendInvites.
  ///
  /// In en, this message translates to:
  /// **'Friend invites'**
  String get profileFriendInvites;

  /// No description provided for @profileFriendInvitesBannersInsideApp.
  ///
  /// In en, this message translates to:
  /// **'Friend request and response banners inside app'**
  String get profileFriendInvitesBannersInsideApp;

  /// No description provided for @profileFriendRequestResponseNotifications.
  ///
  /// In en, this message translates to:
  /// **'Friend request and response notifications'**
  String get profileFriendRequestResponseNotifications;

  /// No description provided for @profileTripUpdates.
  ///
  /// In en, this message translates to:
  /// **'Trip updates'**
  String get profileTripUpdates;

  /// No description provided for @profileTripUpdatesBannersInsideApp.
  ///
  /// In en, this message translates to:
  /// **'Trip lifecycle and member status banners inside app'**
  String get profileTripUpdatesBannersInsideApp;

  /// No description provided for @profileTripLifecycleMemberStatusChanges.
  ///
  /// In en, this message translates to:
  /// **'Trip lifecycle and member status changes'**
  String get profileTripLifecycleMemberStatusChanges;

  /// No description provided for @profileSettlementUpdates.
  ///
  /// In en, this message translates to:
  /// **'Settlement updates'**
  String get profileSettlementUpdates;

  /// No description provided for @profileSettlementUpdatesBannersInsideApp.
  ///
  /// In en, this message translates to:
  /// **'Marked sent and confirmed payment banners inside app'**
  String get profileSettlementUpdatesBannersInsideApp;

  /// No description provided for @profileMarkedSentConfirmedPaymentUpdates.
  ///
  /// In en, this message translates to:
  /// **'Marked sent and confirmed payment updates'**
  String get profileMarkedSentConfirmedPaymentUpdates;

  /// No description provided for @profileRemoveImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get profileRemoveImage;

  /// No description provided for @profileAddDetailsAttachScreenshotBeforeSending.
  ///
  /// In en, this message translates to:
  /// **'Add details or attach screenshot before sending'**
  String get profileAddDetailsAttachScreenshotBeforeSending;

  /// No description provided for @profileCouldNotOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Could not open website.'**
  String get profileCouldNotOpenWebsite;

  /// No description provided for @profileOpenWebsiteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Open website?'**
  String get profileOpenWebsiteQuestion;

  /// No description provided for @profileOpenPortfolioAction.
  ///
  /// In en, this message translates to:
  /// **'Open portfolio.egm.lv'**
  String get profileOpenPortfolioAction;

  /// No description provided for @profileImageFormatNotSupportedDevicePleaseChooseJpg.
  ///
  /// In en, this message translates to:
  /// **'This image format is not supported on this device. Please choose JPG or PNG.'**
  String get profileImageFormatNotSupportedDevicePleaseChooseJpg;

  /// No description provided for @profileEditSetValidEmailEditProfileChangingPassword.
  ///
  /// In en, this message translates to:
  /// **'A valid account email is required to change your password. Contact support if your email is missing or incorrect.'**
  String get profileEditSetValidEmailEditProfileChangingPassword;

  /// No description provided for @profileEditDeletionLinkSentEmail.
  ///
  /// In en, this message translates to:
  /// **'Deletion link sent to your email.'**
  String get profileEditDeletionLinkSentEmail;

  /// No description provided for @profileEditCouldNotSendDeletionLinkTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not send deletion link. Please try again.'**
  String get profileEditCouldNotSendDeletionLinkTryAgain;

  /// No description provided for @profileEditEnterCurrentPasswordChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter current password to change email.'**
  String get profileEditEnterCurrentPasswordChangeEmail;

  /// No description provided for @profileEditVerificationWasSentNewEmailSecurityNoticeWas.
  ///
  /// In en, this message translates to:
  /// **'Verification was sent to the new email. Security notice was sent to your current email.'**
  String get profileEditVerificationWasSentNewEmailSecurityNoticeWas;

  /// No description provided for @profileEditOverviewCurrency.
  ///
  /// In en, this message translates to:
  /// **'Your currency'**
  String get profileEditOverviewCurrency;

  /// No description provided for @profileEditPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get profileEditPaymentMethod;

  /// No description provided for @profileEditBankTransferRevolutPaypalMe.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer, Revolut, PayPal.me'**
  String get profileEditBankTransferRevolutPaypalMe;

  /// No description provided for @profileEditEnterPasswordOptionalGoogleApple.
  ///
  /// In en, this message translates to:
  /// **'Enter your password (optional for Google/Apple)'**
  String get profileEditEnterPasswordOptionalGoogleApple;

  /// No description provided for @profileEditSendDeletionLinkEmail.
  ///
  /// In en, this message translates to:
  /// **'Send deletion link to email'**
  String get profileEditSendDeletionLinkEmail;

  /// No description provided for @profileEditBackProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to profile'**
  String get profileEditBackProfile;

  /// No description provided for @profileEditSetValidEmailProfileChangingPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a valid email in profile before changing password.'**
  String get profileEditSetValidEmailProfileChangingPassword;

  /// No description provided for @profileEditPasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get profileEditPasswordUpdated;

  /// No description provided for @profileEditFailedUpdatePassword.
  ///
  /// In en, this message translates to:
  /// **'Failed to update password.'**
  String get profileEditFailedUpdatePassword;

  /// No description provided for @profileEditEmail.
  ///
  /// In en, this message translates to:
  /// **'Account: {email}'**
  String profileEditEmail(Object email);

  /// No description provided for @profileEditPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get profileEditPrimary;

  /// No description provided for @profileEditSearchCurrency.
  ///
  /// In en, this message translates to:
  /// **'Search currency'**
  String get profileEditSearchCurrency;

  /// No description provided for @profileEditNoCurrenciesFound.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get profileEditNoCurrenciesFound;

  /// No description provided for @profileEditOverviewTotalsConvertedCurrency.
  ///
  /// In en, this message translates to:
  /// **'Your share on Home is also totalled in this currency, and new trips start in it.'**
  String get profileEditOverviewTotalsConvertedCurrency;

  /// No description provided for @profileEditPaymentInfoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Payment info updated.'**
  String get profileEditPaymentInfoUpdated;

  /// No description provided for @profileEditCouldNotSavePaymentInfoTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not save payment info. Please try again.'**
  String get profileEditCouldNotSavePaymentInfoTryAgain;

  /// No description provided for @profileEditCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profileEditCurrentPassword;

  /// No description provided for @profileEditBankTransferIbanSwift.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer (IBAN / SWIFT)'**
  String get profileEditBankTransferIbanSwift;

  /// No description provided for @profileEditIbanSwift.
  ///
  /// In en, this message translates to:
  /// **'IBAN + SWIFT'**
  String get profileEditIbanSwift;

  /// No description provided for @profileEditRevtagRevolutMe.
  ///
  /// In en, this message translates to:
  /// **'Revtag / revolut.me'**
  String get profileEditRevtagRevolutMe;

  /// No description provided for @profileEditPaypalMeLink.
  ///
  /// In en, this message translates to:
  /// **'paypal.me link'**
  String get profileEditPaypalMeLink;

  /// No description provided for @profileEditChoosePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get profileEditChoosePaymentMethod;

  /// No description provided for @profileEditTapChange.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get profileEditTapChange;

  /// No description provided for @profileEditUkTransfersSortCode6DigitsNumber8.
  ///
  /// In en, this message translates to:
  /// **'For UK transfers, sort code must be 6 digits and account number 8 digits.'**
  String get profileEditUkTransfersSortCode6DigitsNumber8;

  /// No description provided for @profileEditPaymentInfo.
  ///
  /// In en, this message translates to:
  /// **'Payment info'**
  String get profileEditPaymentInfo;

  /// No description provided for @profileEditSaveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save details'**
  String get profileEditSaveDetails;

  /// No description provided for @profileEditBankRegion.
  ///
  /// In en, this message translates to:
  /// **'Bank region'**
  String get profileEditBankRegion;

  /// No description provided for @profileEditEurope.
  ///
  /// In en, this message translates to:
  /// **'Europe'**
  String get profileEditEurope;

  /// No description provided for @profileEditSortCode.
  ///
  /// In en, this message translates to:
  /// **'Sort code'**
  String get profileEditSortCode;

  /// No description provided for @profileEditExample112233.
  ///
  /// In en, this message translates to:
  /// **'Example: 112233'**
  String get profileEditExample112233;

  /// No description provided for @profileEditNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get profileEditNumber;

  /// No description provided for @profileEdit8Digits.
  ///
  /// In en, this message translates to:
  /// **'8 digits'**
  String get profileEdit8Digits;

  /// No description provided for @profileEditUkDomesticTransfersSortCodeNumber.
  ///
  /// In en, this message translates to:
  /// **'For UK domestic transfers use sort code + account number.'**
  String get profileEditUkDomesticTransfersSortCodeNumber;

  /// No description provided for @profileEditExampleLv80bank0000435195001.
  ///
  /// In en, this message translates to:
  /// **'Example: LV80BANK0000435195001'**
  String get profileEditExampleLv80bank0000435195001;

  /// No description provided for @profileEdit811Chars.
  ///
  /// In en, this message translates to:
  /// **'8 or 11 chars'**
  String get profileEdit811Chars;

  /// No description provided for @profileEditHolderNameTakenProfileFullName.
  ///
  /// In en, this message translates to:
  /// **'Account holder name is taken from profile full name.'**
  String get profileEditHolderNameTakenProfileFullName;

  /// No description provided for @profileEditRevolutMeUsername.
  ///
  /// In en, this message translates to:
  /// **'revolut.me/username'**
  String get profileEditRevolutMeUsername;

  /// No description provided for @profileEditRevtag.
  ///
  /// In en, this message translates to:
  /// **'Revtag'**
  String get profileEditRevtag;

  /// No description provided for @profileEditUsername.
  ///
  /// In en, this message translates to:
  /// **'@username'**
  String get profileEditUsername;

  /// No description provided for @profileEditPaypalMeUsernameUsername.
  ///
  /// In en, this message translates to:
  /// **'paypal.me/username or username'**
  String get profileEditPaypalMeUsernameUsername;

  /// No description provided for @profileEditRevolut.
  ///
  /// In en, this message translates to:
  /// **'Revolut'**
  String get profileEditRevolut;

  /// No description provided for @profileEditPaypalMe.
  ///
  /// In en, this message translates to:
  /// **'PayPal.me'**
  String get profileEditPaypalMe;

  /// No description provided for @profileEditWise.
  ///
  /// In en, this message translates to:
  /// **'Wise'**
  String get profileEditWise;

  /// No description provided for @profileEditWisePayUsername.
  ///
  /// In en, this message translates to:
  /// **'wise.com/pay/me/username'**
  String get profileEditWisePayUsername;

  /// No description provided for @profileEditUk.
  ///
  /// In en, this message translates to:
  /// **'UK'**
  String get profileEditUk;

  /// No description provided for @profileEditIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get profileEditIbanLabel;

  /// No description provided for @profileEditBicSwiftLabel.
  ///
  /// In en, this message translates to:
  /// **'BIC / SWIFT'**
  String get profileEditBicSwiftLabel;

  /// No description provided for @profileEditRevolutMe.
  ///
  /// In en, this message translates to:
  /// **'Revolut.me'**
  String get profileEditRevolutMe;

  /// No description provided for @imageCropperAdjustAvatar.
  ///
  /// In en, this message translates to:
  /// **'Adjust avatar'**
  String get imageCropperAdjustAvatar;

  /// No description provided for @imageCropperAdjustTripImage.
  ///
  /// In en, this message translates to:
  /// **'Adjust trip image'**
  String get imageCropperAdjustTripImage;

  /// No description provided for @receiptCropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the edges to frame the whole receipt.'**
  String get receiptCropHint;

  /// No description provided for @imageCropRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate photo'**
  String get imageCropRotate;

  /// No description provided for @imageCropReset.
  ///
  /// In en, this message translates to:
  /// **'Reset crop'**
  String get imageCropReset;

  /// No description provided for @imageCropEditAction.
  ///
  /// In en, this message translates to:
  /// **'Edit crop'**
  String get imageCropEditAction;

  /// No description provided for @imageCropZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get imageCropZoomIn;

  /// No description provided for @imageCropZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get imageCropZoomOut;

  /// No description provided for @imageCropZoomOnly.
  ///
  /// In en, this message translates to:
  /// **'Only the cropped version of this photo was saved, so you can only zoom in.'**
  String get imageCropZoomOnly;

  /// No description provided for @imageCropLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this photo.'**
  String get imageCropLoadFailed;

  /// No description provided for @imageCropSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the new crop. Try again.'**
  String get imageCropSaveFailed;

  /// No description provided for @imageCropChanged.
  ///
  /// In en, this message translates to:
  /// **'This photo changed in the meantime. Close this screen and open it again.'**
  String get imageCropChanged;

  /// No description provided for @copyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAction;

  /// No description provided for @currencyNameEur.
  ///
  /// In en, this message translates to:
  /// **'Euro'**
  String get currencyNameEur;

  /// No description provided for @currencyNameGbp.
  ///
  /// In en, this message translates to:
  /// **'British Pound'**
  String get currencyNameGbp;

  /// No description provided for @currencyNameChf.
  ///
  /// In en, this message translates to:
  /// **'Swiss Franc'**
  String get currencyNameChf;

  /// No description provided for @currencyNameNok.
  ///
  /// In en, this message translates to:
  /// **'Norwegian Krone'**
  String get currencyNameNok;

  /// No description provided for @currencyNameSek.
  ///
  /// In en, this message translates to:
  /// **'Swedish Krona'**
  String get currencyNameSek;

  /// No description provided for @currencyNameDkk.
  ///
  /// In en, this message translates to:
  /// **'Danish Krone'**
  String get currencyNameDkk;

  /// No description provided for @currencyNamePln.
  ///
  /// In en, this message translates to:
  /// **'Polish Zloty'**
  String get currencyNamePln;

  /// No description provided for @currencyNameCzk.
  ///
  /// In en, this message translates to:
  /// **'Czech Koruna'**
  String get currencyNameCzk;

  /// No description provided for @currencyNameHuf.
  ///
  /// In en, this message translates to:
  /// **'Hungarian Forint'**
  String get currencyNameHuf;

  /// No description provided for @currencyNameRon.
  ///
  /// In en, this message translates to:
  /// **'Romanian Leu'**
  String get currencyNameRon;

  /// No description provided for @currencyNameBgn.
  ///
  /// In en, this message translates to:
  /// **'Bulgarian Lev'**
  String get currencyNameBgn;

  /// No description provided for @currencyNameIsk.
  ///
  /// In en, this message translates to:
  /// **'Icelandic Krona'**
  String get currencyNameIsk;

  /// No description provided for @currencyNameAll.
  ///
  /// In en, this message translates to:
  /// **'Albanian Lek'**
  String get currencyNameAll;

  /// No description provided for @currencyNameBam.
  ///
  /// In en, this message translates to:
  /// **'Bosnia and Herzegovina Mark'**
  String get currencyNameBam;

  /// No description provided for @currencyNameByn.
  ///
  /// In en, this message translates to:
  /// **'Belarusian Ruble'**
  String get currencyNameByn;

  /// No description provided for @currencyNameMdl.
  ///
  /// In en, this message translates to:
  /// **'Moldovan Leu'**
  String get currencyNameMdl;

  /// No description provided for @currencyNameMkd.
  ///
  /// In en, this message translates to:
  /// **'Macedonian Denar'**
  String get currencyNameMkd;

  /// No description provided for @currencyNameRsd.
  ///
  /// In en, this message translates to:
  /// **'Serbian Dinar'**
  String get currencyNameRsd;

  /// No description provided for @currencyNameUah.
  ///
  /// In en, this message translates to:
  /// **'Ukrainian Hryvnia'**
  String get currencyNameUah;

  /// No description provided for @currencyNameGel.
  ///
  /// In en, this message translates to:
  /// **'Georgian Lari'**
  String get currencyNameGel;

  /// No description provided for @currencyNameTry.
  ///
  /// In en, this message translates to:
  /// **'Turkish Lira'**
  String get currencyNameTry;

  /// No description provided for @currencyNameUsd.
  ///
  /// In en, this message translates to:
  /// **'US Dollar'**
  String get currencyNameUsd;

  /// No description provided for @currencyNameJpy.
  ///
  /// In en, this message translates to:
  /// **'Japanese Yen'**
  String get currencyNameJpy;

  /// No description provided for @currencyNameCny.
  ///
  /// In en, this message translates to:
  /// **'Chinese Yuan'**
  String get currencyNameCny;

  /// No description provided for @currencyNameCad.
  ///
  /// In en, this message translates to:
  /// **'Canadian Dollar'**
  String get currencyNameCad;

  /// No description provided for @currencyNameAud.
  ///
  /// In en, this message translates to:
  /// **'Australian Dollar'**
  String get currencyNameAud;

  /// No description provided for @currencyNameRub.
  ///
  /// In en, this message translates to:
  /// **'Russian Ruble'**
  String get currencyNameRub;

  /// No description provided for @currencyNameMxn.
  ///
  /// In en, this message translates to:
  /// **'Mexican Peso'**
  String get currencyNameMxn;

  /// No description provided for @currencyNameBrl.
  ///
  /// In en, this message translates to:
  /// **'Brazilian Real'**
  String get currencyNameBrl;

  /// No description provided for @currencyNameArs.
  ///
  /// In en, this message translates to:
  /// **'Argentine Peso'**
  String get currencyNameArs;

  /// No description provided for @currencyNameClp.
  ///
  /// In en, this message translates to:
  /// **'Chilean Peso'**
  String get currencyNameClp;

  /// No description provided for @currencyNameCop.
  ///
  /// In en, this message translates to:
  /// **'Colombian Peso'**
  String get currencyNameCop;

  /// No description provided for @currencyNamePen.
  ///
  /// In en, this message translates to:
  /// **'Peruvian Sol'**
  String get currencyNamePen;

  /// No description provided for @currencyNameUyu.
  ///
  /// In en, this message translates to:
  /// **'Uruguayan Peso'**
  String get currencyNameUyu;

  /// No description provided for @currencyNameBob.
  ///
  /// In en, this message translates to:
  /// **'Bolivian Boliviano'**
  String get currencyNameBob;

  /// No description provided for @currencyNamePyg.
  ///
  /// In en, this message translates to:
  /// **'Paraguayan Guarani'**
  String get currencyNamePyg;

  /// No description provided for @currencyNameCrc.
  ///
  /// In en, this message translates to:
  /// **'Costa Rican Colón'**
  String get currencyNameCrc;

  /// No description provided for @currencyNameDop.
  ///
  /// In en, this message translates to:
  /// **'Dominican Peso'**
  String get currencyNameDop;

  /// No description provided for @currencyNameGtq.
  ///
  /// In en, this message translates to:
  /// **'Guatemalan Quetzal'**
  String get currencyNameGtq;

  /// No description provided for @currencyNamePab.
  ///
  /// In en, this message translates to:
  /// **'Panamanian Balboa'**
  String get currencyNamePab;

  /// No description provided for @currencyNameHnl.
  ///
  /// In en, this message translates to:
  /// **'Honduran Lempira'**
  String get currencyNameHnl;

  /// No description provided for @currencyNameNio.
  ///
  /// In en, this message translates to:
  /// **'Nicaraguan Córdoba'**
  String get currencyNameNio;

  /// No description provided for @currencyNameJmd.
  ///
  /// In en, this message translates to:
  /// **'Jamaican Dollar'**
  String get currencyNameJmd;

  /// No description provided for @currencyNameBbd.
  ///
  /// In en, this message translates to:
  /// **'Barbadian Dollar'**
  String get currencyNameBbd;

  /// No description provided for @currencyNameBsd.
  ///
  /// In en, this message translates to:
  /// **'Bahamian Dollar'**
  String get currencyNameBsd;

  /// No description provided for @currencyNameTtd.
  ///
  /// In en, this message translates to:
  /// **'Trinidad & Tobago Dollar'**
  String get currencyNameTtd;

  /// No description provided for @currencyNameXcd.
  ///
  /// In en, this message translates to:
  /// **'East Caribbean Dollar'**
  String get currencyNameXcd;

  /// No description provided for @currencyNameBzd.
  ///
  /// In en, this message translates to:
  /// **'Belize Dollar'**
  String get currencyNameBzd;

  /// No description provided for @currencyNameAwg.
  ///
  /// In en, this message translates to:
  /// **'Aruban Florin'**
  String get currencyNameAwg;

  /// No description provided for @currencyNameBmd.
  ///
  /// In en, this message translates to:
  /// **'Bermudan Dollar'**
  String get currencyNameBmd;

  /// No description provided for @currencyNameKyd.
  ///
  /// In en, this message translates to:
  /// **'Cayman Islands Dollar'**
  String get currencyNameKyd;

  /// No description provided for @currencyNameKrw.
  ///
  /// In en, this message translates to:
  /// **'South Korean Won'**
  String get currencyNameKrw;

  /// No description provided for @currencyNameInr.
  ///
  /// In en, this message translates to:
  /// **'Indian Rupee'**
  String get currencyNameInr;

  /// No description provided for @currencyNameThb.
  ///
  /// In en, this message translates to:
  /// **'Thai Baht'**
  String get currencyNameThb;

  /// No description provided for @currencyNameVnd.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese Dong'**
  String get currencyNameVnd;

  /// No description provided for @currencyNameIdr.
  ///
  /// In en, this message translates to:
  /// **'Indonesian Rupiah'**
  String get currencyNameIdr;

  /// No description provided for @currencyNameMyr.
  ///
  /// In en, this message translates to:
  /// **'Malaysian Ringgit'**
  String get currencyNameMyr;

  /// No description provided for @currencyNameSgd.
  ///
  /// In en, this message translates to:
  /// **'Singapore Dollar'**
  String get currencyNameSgd;

  /// No description provided for @currencyNamePhp.
  ///
  /// In en, this message translates to:
  /// **'Philippine Peso'**
  String get currencyNamePhp;

  /// No description provided for @currencyNameHkd.
  ///
  /// In en, this message translates to:
  /// **'Hong Kong Dollar'**
  String get currencyNameHkd;

  /// No description provided for @currencyNameTwd.
  ///
  /// In en, this message translates to:
  /// **'New Taiwan Dollar'**
  String get currencyNameTwd;

  /// No description provided for @currencyNameLkr.
  ///
  /// In en, this message translates to:
  /// **'Sri Lankan Rupee'**
  String get currencyNameLkr;

  /// No description provided for @currencyNameNpr.
  ///
  /// In en, this message translates to:
  /// **'Nepalese Rupee'**
  String get currencyNameNpr;

  /// No description provided for @currencyNameBdt.
  ///
  /// In en, this message translates to:
  /// **'Bangladeshi Taka'**
  String get currencyNameBdt;

  /// No description provided for @currencyNamePkr.
  ///
  /// In en, this message translates to:
  /// **'Pakistani Rupee'**
  String get currencyNamePkr;

  /// No description provided for @currencyNameKhr.
  ///
  /// In en, this message translates to:
  /// **'Cambodian Riel'**
  String get currencyNameKhr;

  /// No description provided for @currencyNameLak.
  ///
  /// In en, this message translates to:
  /// **'Laotian Kip'**
  String get currencyNameLak;

  /// No description provided for @currencyNameMmk.
  ///
  /// In en, this message translates to:
  /// **'Myanmar Kyat'**
  String get currencyNameMmk;

  /// No description provided for @currencyNameMnt.
  ///
  /// In en, this message translates to:
  /// **'Mongolian Tugrik'**
  String get currencyNameMnt;

  /// No description provided for @currencyNameMop.
  ///
  /// In en, this message translates to:
  /// **'Macanese Pataca'**
  String get currencyNameMop;

  /// No description provided for @currencyNameBnd.
  ///
  /// In en, this message translates to:
  /// **'Brunei Dollar'**
  String get currencyNameBnd;

  /// No description provided for @currencyNameMvr.
  ///
  /// In en, this message translates to:
  /// **'Maldivian Rufiyaa'**
  String get currencyNameMvr;

  /// No description provided for @currencyNameBtn.
  ///
  /// In en, this message translates to:
  /// **'Bhutanese Ngultrum'**
  String get currencyNameBtn;

  /// No description provided for @currencyNameKzt.
  ///
  /// In en, this message translates to:
  /// **'Kazakhstani Tenge'**
  String get currencyNameKzt;

  /// No description provided for @currencyNameUzs.
  ///
  /// In en, this message translates to:
  /// **'Uzbekistani Som'**
  String get currencyNameUzs;

  /// No description provided for @currencyNameKgs.
  ///
  /// In en, this message translates to:
  /// **'Kyrgystani Som'**
  String get currencyNameKgs;

  /// No description provided for @currencyNameTjs.
  ///
  /// In en, this message translates to:
  /// **'Tajikistani Somoni'**
  String get currencyNameTjs;

  /// No description provided for @currencyNameAzn.
  ///
  /// In en, this message translates to:
  /// **'Azerbaijani Manat'**
  String get currencyNameAzn;

  /// No description provided for @currencyNameAmd.
  ///
  /// In en, this message translates to:
  /// **'Armenian Dram'**
  String get currencyNameAmd;

  /// No description provided for @currencyNameAed.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates Dirham'**
  String get currencyNameAed;

  /// No description provided for @currencyNameSar.
  ///
  /// In en, this message translates to:
  /// **'Saudi Riyal'**
  String get currencyNameSar;

  /// No description provided for @currencyNameQar.
  ///
  /// In en, this message translates to:
  /// **'Qatari Riyal'**
  String get currencyNameQar;

  /// No description provided for @currencyNameOmr.
  ///
  /// In en, this message translates to:
  /// **'Omani Rial'**
  String get currencyNameOmr;

  /// No description provided for @currencyNameKwd.
  ///
  /// In en, this message translates to:
  /// **'Kuwaiti Dinar'**
  String get currencyNameKwd;

  /// No description provided for @currencyNameBhd.
  ///
  /// In en, this message translates to:
  /// **'Bahraini Dinar'**
  String get currencyNameBhd;

  /// No description provided for @currencyNameJod.
  ///
  /// In en, this message translates to:
  /// **'Jordanian Dinar'**
  String get currencyNameJod;

  /// No description provided for @currencyNameIls.
  ///
  /// In en, this message translates to:
  /// **'Israeli New Shekel'**
  String get currencyNameIls;

  /// No description provided for @currencyNameLbp.
  ///
  /// In en, this message translates to:
  /// **'Lebanese Pound'**
  String get currencyNameLbp;

  /// No description provided for @currencyNameIqd.
  ///
  /// In en, this message translates to:
  /// **'Iraqi Dinar'**
  String get currencyNameIqd;

  /// No description provided for @currencyNameZar.
  ///
  /// In en, this message translates to:
  /// **'South African Rand'**
  String get currencyNameZar;

  /// No description provided for @currencyNameEgp.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Pound'**
  String get currencyNameEgp;

  /// No description provided for @currencyNameMad.
  ///
  /// In en, this message translates to:
  /// **'Moroccan Dirham'**
  String get currencyNameMad;

  /// No description provided for @currencyNameTnd.
  ///
  /// In en, this message translates to:
  /// **'Tunisian Dinar'**
  String get currencyNameTnd;

  /// No description provided for @currencyNameDzd.
  ///
  /// In en, this message translates to:
  /// **'Algerian Dinar'**
  String get currencyNameDzd;

  /// No description provided for @currencyNameKes.
  ///
  /// In en, this message translates to:
  /// **'Kenyan Shilling'**
  String get currencyNameKes;

  /// No description provided for @currencyNameTzs.
  ///
  /// In en, this message translates to:
  /// **'Tanzanian Shilling'**
  String get currencyNameTzs;

  /// No description provided for @currencyNameUgx.
  ///
  /// In en, this message translates to:
  /// **'Ugandan Shilling'**
  String get currencyNameUgx;

  /// No description provided for @currencyNameRwf.
  ///
  /// In en, this message translates to:
  /// **'Rwandan Franc'**
  String get currencyNameRwf;

  /// No description provided for @currencyNameEtb.
  ///
  /// In en, this message translates to:
  /// **'Ethiopian Birr'**
  String get currencyNameEtb;

  /// No description provided for @currencyNameGhs.
  ///
  /// In en, this message translates to:
  /// **'Ghanaian Cedi'**
  String get currencyNameGhs;

  /// No description provided for @currencyNameNgn.
  ///
  /// In en, this message translates to:
  /// **'Nigerian Naira'**
  String get currencyNameNgn;

  /// No description provided for @currencyNameXof.
  ///
  /// In en, this message translates to:
  /// **'West African CFA Franc'**
  String get currencyNameXof;

  /// No description provided for @currencyNameXaf.
  ///
  /// In en, this message translates to:
  /// **'Central African CFA Franc'**
  String get currencyNameXaf;

  /// No description provided for @currencyNameMur.
  ///
  /// In en, this message translates to:
  /// **'Mauritian Rupee'**
  String get currencyNameMur;

  /// No description provided for @currencyNameScr.
  ///
  /// In en, this message translates to:
  /// **'Seychellois Rupee'**
  String get currencyNameScr;

  /// No description provided for @currencyNameNad.
  ///
  /// In en, this message translates to:
  /// **'Namibian Dollar'**
  String get currencyNameNad;

  /// No description provided for @currencyNameBwp.
  ///
  /// In en, this message translates to:
  /// **'Botswanan Pula'**
  String get currencyNameBwp;

  /// No description provided for @currencyNameZmw.
  ///
  /// In en, this message translates to:
  /// **'Zambian Kwacha'**
  String get currencyNameZmw;

  /// No description provided for @currencyNameMzn.
  ///
  /// In en, this message translates to:
  /// **'Mozambican Metical'**
  String get currencyNameMzn;

  /// No description provided for @currencyNameAoa.
  ///
  /// In en, this message translates to:
  /// **'Angolan Kwanza'**
  String get currencyNameAoa;

  /// No description provided for @currencyNameMga.
  ///
  /// In en, this message translates to:
  /// **'Malagasy Ariary'**
  String get currencyNameMga;

  /// No description provided for @currencyNameCve.
  ///
  /// In en, this message translates to:
  /// **'Cape Verdean Escudo'**
  String get currencyNameCve;

  /// No description provided for @currencyNameGmd.
  ///
  /// In en, this message translates to:
  /// **'Gambian Dalasi'**
  String get currencyNameGmd;

  /// No description provided for @currencyNameNzd.
  ///
  /// In en, this message translates to:
  /// **'New Zealand Dollar'**
  String get currencyNameNzd;

  /// No description provided for @currencyNameFjd.
  ///
  /// In en, this message translates to:
  /// **'Fijian Dollar'**
  String get currencyNameFjd;

  /// No description provided for @currencyNameXpf.
  ///
  /// In en, this message translates to:
  /// **'CFP Franc'**
  String get currencyNameXpf;

  /// No description provided for @currencyNameWst.
  ///
  /// In en, this message translates to:
  /// **'Samoan Tala'**
  String get currencyNameWst;

  /// No description provided for @currencyNameVuv.
  ///
  /// In en, this message translates to:
  /// **'Vanuatu Vatu'**
  String get currencyNameVuv;

  /// No description provided for @currencyNameTop.
  ///
  /// In en, this message translates to:
  /// **'Tongan Paʻanga'**
  String get currencyNameTop;

  /// No description provided for @currencyNamePgk.
  ///
  /// In en, this message translates to:
  /// **'Papua New Guinean Kina'**
  String get currencyNamePgk;

  /// No description provided for @expenseCategoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get expenseCategoryFood;

  /// No description provided for @expenseCategoryGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get expenseCategoryGroceries;

  /// No description provided for @expenseCategoryFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get expenseCategoryFuel;

  /// No description provided for @expenseCategoryTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get expenseCategoryTransport;

  /// No description provided for @expenseCategoryAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Accommodation'**
  String get expenseCategoryAccommodation;

  /// No description provided for @expenseCategoryActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get expenseCategoryActivities;

  /// No description provided for @expenseCategoryTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get expenseCategoryTickets;

  /// No description provided for @expenseCategoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get expenseCategoryShopping;

  /// No description provided for @expenseCategoryParty.
  ///
  /// In en, this message translates to:
  /// **'Party'**
  String get expenseCategoryParty;

  /// No description provided for @expenseCategoryParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get expenseCategoryParking;

  /// No description provided for @expenseCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expenseCategoryOther;

  /// No description provided for @shellTripAlreadyInListOpened.
  ///
  /// In en, this message translates to:
  /// **'Trip already in your list. Opened it for you.'**
  String get shellTripAlreadyInListOpened;

  /// No description provided for @shellJoinedTripFromInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Joined trip from invite link.'**
  String get shellJoinedTripFromInviteLink;

  /// No description provided for @shellFailedToOpenInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Failed to open invite link.'**
  String get shellFailedToOpenInviteLink;

  /// No description provided for @shellFailedToOpenFriendLink.
  ///
  /// In en, this message translates to:
  /// **'Failed to open friend link.'**
  String get shellFailedToOpenFriendLink;

  /// No description provided for @shellTripInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip invite'**
  String get shellTripInviteTitle;

  /// No description provided for @shellNoAction.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get shellNoAction;

  /// No description provided for @shellYesAction.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get shellYesAction;

  /// No description provided for @shellOnlyTripCreatorCanDelete.
  ///
  /// In en, this message translates to:
  /// **'Only trip creator can delete this trip.'**
  String get shellOnlyTripCreatorCanDelete;

  /// No description provided for @shellOnlyActiveTripsCanDelete.
  ///
  /// In en, this message translates to:
  /// **'Only active trips can be deleted.'**
  String get shellOnlyActiveTripsCanDelete;

  /// No description provided for @shellDeleteTriplabelAllowedOnlyBeforeAnyExpensesAdded.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{tripLabel}\"? This is allowed only before any expenses are added.'**
  String shellDeleteTriplabelAllowedOnlyBeforeAnyExpensesAdded(Object tripLabel);

  /// No description provided for @shellTripDeleted.
  ///
  /// In en, this message translates to:
  /// **'Trip deleted.'**
  String get shellTripDeleted;

  /// No description provided for @shellFailedToDeleteTrip.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete trip.'**
  String get shellFailedToDeleteTrip;

  /// No description provided for @shellFailedToLoadNotifications.
  ///
  /// In en, this message translates to:
  /// **'Failed to load notifications.'**
  String get shellFailedToLoadNotifications;

  /// No description provided for @shellNewNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'New notification: {title}'**
  String shellNewNotificationTitle(Object title);

  /// No description provided for @shellFailedToUpdateNotifications.
  ///
  /// In en, this message translates to:
  /// **'Failed to update notifications.'**
  String get shellFailedToUpdateNotifications;

  /// No description provided for @shellMarkAllAsReadAction.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get shellMarkAllAsReadAction;

  /// No description provided for @shellNewSection.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get shellNewSection;

  /// No description provided for @shellEarlierSection.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get shellEarlierSection;

  /// No description provided for @shellShowMoreEarlierAction.
  ///
  /// In en, this message translates to:
  /// **'Show more earlier'**
  String get shellShowMoreEarlierAction;

  /// No description provided for @shellLoadingMore.
  ///
  /// In en, this message translates to:
  /// **'Loading more...'**
  String get shellLoadingMore;

  /// No description provided for @shellLoadMoreNotificationsAction.
  ///
  /// In en, this message translates to:
  /// **'Load more notifications'**
  String get shellLoadMoreNotificationsAction;

  /// No description provided for @shellTripNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'This trip is no longer available.'**
  String get shellTripNoLongerAvailable;

  /// No description provided for @shellFailedToOpenTrip.
  ///
  /// In en, this message translates to:
  /// **'Failed to open trip.'**
  String get shellFailedToOpenTrip;

  /// No description provided for @pushExpenseNotFound.
  ///
  /// In en, this message translates to:
  /// **'This expense is no longer in the trip.'**
  String get pushExpenseNotFound;

  /// No description provided for @shellYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get shellYesterday;

  /// No description provided for @shellInviteAlreadyMemberOpenTripNow.
  ///
  /// In en, this message translates to:
  /// **'You are already a member of \"{tripName}\". Open this trip now?\n\nInvited by: {inviterName}'**
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName);

  /// No description provided for @shellInviteJoinTripQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to join trip \"{tripName}\"?\n\nInvited by: {inviterName}'**
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName);

  /// No description provided for @tripsSelectedImage.
  ///
  /// In en, this message translates to:
  /// **'Selected image: {arg1}'**
  String tripsSelectedImage(Object arg1);

  /// No description provided for @tripsTripImageAlreadySet.
  ///
  /// In en, this message translates to:
  /// **'Trip image already set.'**
  String get tripsTripImageAlreadySet;

  /// No description provided for @tripsTripCreatedButImageUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Trip created, but image upload failed.'**
  String get tripsTripCreatedButImageUploadFailed;

  /// No description provided for @tripsTripCreatedButImageUploadFailedWithReason.
  ///
  /// In en, this message translates to:
  /// **'Trip created, but image upload failed: {arg1}'**
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1);

  /// No description provided for @tripsJoinTripViaInvite.
  ///
  /// In en, this message translates to:
  /// **'Join trip via invite'**
  String get tripsJoinTripViaInvite;

  /// No description provided for @tripsTotalTrips.
  ///
  /// In en, this message translates to:
  /// **'Total trips'**
  String get tripsTotalTrips;

  /// No description provided for @tripsTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get tripsTotalSpent;

  /// No description provided for @tripsMixedCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Mixed currencies'**
  String get tripsMixedCurrencies;

  /// No description provided for @tripsShowActive.
  ///
  /// In en, this message translates to:
  /// **'Show active'**
  String get tripsShowActive;

  /// No description provided for @tripsSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get tripsSeeAll;

  /// No description provided for @tripsGridView.
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get tripsGridView;

  /// No description provided for @tripsListView.
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get tripsListView;

  /// No description provided for @tripsAddNewTrip.
  ///
  /// In en, this message translates to:
  /// **'Add new trip'**
  String get tripsAddNewTrip;

  /// No description provided for @tripsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get tripsLoadMore;

  /// No description provided for @tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{arg1}\"? This is allowed only before any expenses are added.'**
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1);

  /// No description provided for @tripsTripDates.
  ///
  /// In en, this message translates to:
  /// **'Trip dates'**
  String get tripsTripDates;

  /// No description provided for @tripsFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get tripsFrom;

  /// No description provided for @tripsSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get tripsSelectDate;

  /// No description provided for @tripsTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get tripsTo;

  /// No description provided for @tripsMainCurrency.
  ///
  /// In en, this message translates to:
  /// **'Main currency'**
  String get tripsMainCurrency;

  /// No description provided for @tripsSelectStartDate.
  ///
  /// In en, this message translates to:
  /// **'Choose when the trip starts.'**
  String get tripsSelectStartDate;

  /// No description provided for @tripsEndDateOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get tripsEndDateOptional;

  /// No description provided for @tripsClearEndDate.
  ///
  /// In en, this message translates to:
  /// **'Remove end date'**
  String get tripsClearEndDate;

  /// No description provided for @tripsTripEndDateMustBeOnOrAfterStartDate.
  ///
  /// In en, this message translates to:
  /// **'Trip end date must be on or after start date.'**
  String get tripsTripEndDateMustBeOnOrAfterStartDate;

  /// No description provided for @tripsTripPeriodFormatIsInvalidPleasePickDatesAgain.
  ///
  /// In en, this message translates to:
  /// **'Trip period format is invalid. Please pick dates again.'**
  String get tripsTripPeriodFormatIsInvalidPleasePickDatesAgain;

  /// No description provided for @tripsYouAreAlreadyAMemberOfThisTrip.
  ///
  /// In en, this message translates to:
  /// **'You are already a member of this trip.'**
  String get tripsYouAreAlreadyAMemberOfThisTrip;

  /// No description provided for @tripsJoinedTripSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Joined trip successfully.'**
  String get tripsJoinedTripSuccessfully;

  /// No description provided for @tripsFailedToJoinTripFromInvite.
  ///
  /// In en, this message translates to:
  /// **'Failed to join trip from invite.'**
  String get tripsFailedToJoinTripFromInvite;

  /// No description provided for @tripsJoinTrip.
  ///
  /// In en, this message translates to:
  /// **'Join trip'**
  String get tripsJoinTrip;

  /// No description provided for @tripsPasteInviteLinkOrInviteToken.
  ///
  /// In en, this message translates to:
  /// **'Paste invite link or invite token.'**
  String get tripsPasteInviteLinkOrInviteToken;

  /// No description provided for @tripsHttpsInviteNorthSeaAbc123def4.
  ///
  /// In en, this message translates to:
  /// **'https://.../?invite=north-sea-abc123def4'**
  String get tripsHttpsInviteNorthSeaAbc123def4;

  /// No description provided for @tripsEnterAValidInviteLinkOrToken.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid invite link or token.'**
  String get tripsEnterAValidInviteLinkOrToken;

  /// No description provided for @tripsClipboardIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Clipboard is empty.'**
  String get tripsClipboardIsEmpty;

  /// No description provided for @tripsPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get tripsPaste;

  /// No description provided for @tripsJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get tripsJoin;

  /// No description provided for @workspaceTripMembers.
  ///
  /// In en, this message translates to:
  /// **'Trip members'**
  String get workspaceTripMembers;

  /// No description provided for @workspaceFailedToLoadFriends.
  ///
  /// In en, this message translates to:
  /// **'Failed to load friends.'**
  String get workspaceFailedToLoadFriends;

  /// No description provided for @workspaceFailedToGenerateInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate invite link.'**
  String get workspaceFailedToGenerateInviteLink;

  /// No description provided for @workspaceInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Invite link'**
  String get workspaceInviteLink;

  /// No description provided for @workspaceGeneratingInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Generating invite link...'**
  String get workspaceGeneratingInviteLink;

  /// No description provided for @workspaceInviteLinkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Invite link unavailable.'**
  String get workspaceInviteLinkUnavailable;

  /// No description provided for @workspaceCopyInviteLink.
  ///
  /// In en, this message translates to:
  /// **'Copy invite link'**
  String get workspaceCopyInviteLink;

  /// No description provided for @workspaceInviteLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite link copied.'**
  String get workspaceInviteLinkCopied;

  /// No description provided for @workspaceExpiresUtc.
  ///
  /// In en, this message translates to:
  /// **'Expires: {arg1} UTC'**
  String workspaceExpiresUtc(Object arg1);

  /// No description provided for @workspaceNoFriendsAvailableAddFriendsFirst.
  ///
  /// In en, this message translates to:
  /// **'No friends available. Add friends first.'**
  String get workspaceNoFriendsAvailableAddFriendsFirst;

  /// No description provided for @workspaceSettle.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get workspaceSettle;

  /// No description provided for @workspaceOwesToTheGroup.
  ///
  /// In en, this message translates to:
  /// **'Owes to the group'**
  String get workspaceOwesToTheGroup;

  /// No description provided for @workspaceGetsBackFromGroup.
  ///
  /// In en, this message translates to:
  /// **'Gets back from group'**
  String get workspaceGetsBackFromGroup;

  /// No description provided for @workspaceShowingTop4ByBalanceDifference.
  ///
  /// In en, this message translates to:
  /// **'Showing top 4 by balance difference.'**
  String get workspaceShowingTop4ByBalanceDifference;

  /// No description provided for @workspaceOpenFlow.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get workspaceOpenFlow;

  /// No description provided for @workspaceFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get workspaceFriend;

  /// No description provided for @workspaceSettlementTransfer.
  ///
  /// In en, this message translates to:
  /// **'Settlement transfer'**
  String get workspaceSettlementTransfer;

  /// No description provided for @workspaceCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get workspaceCompleted;

  /// No description provided for @workspaceWaitingForConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation'**
  String get workspaceWaitingForConfirmation;

  /// No description provided for @workspaceWaitingForPayment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment'**
  String get workspaceWaitingForPayment;

  /// No description provided for @workspaceActionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Action needed'**
  String get workspaceActionNeeded;

  /// No description provided for @workspacePaymentSToMarkAsSentToConfirmAsReceived.
  ///
  /// In en, this message translates to:
  /// **'{arg1} payment(s) to mark as sent, {arg2} to confirm as received.'**
  String workspacePaymentSToMarkAsSentToConfirmAsReceived(Object arg1, Object arg2);

  /// No description provided for @workspaceReadyToSettle.
  ///
  /// In en, this message translates to:
  /// **'Ready to settle'**
  String get workspaceReadyToSettle;

  /// No description provided for @workspaceAllMembersAreReadyYouCanStartSettlements.
  ///
  /// In en, this message translates to:
  /// **'All members are ready. You can start settlements.'**
  String get workspaceAllMembersAreReadyYouCanStartSettlements;

  /// No description provided for @workspaceWaitingForEveryoneToMarkReady.
  ///
  /// In en, this message translates to:
  /// **'Waiting for everyone to mark ready.'**
  String get workspaceWaitingForEveryoneToMarkReady;

  /// No description provided for @workspaceIMReady.
  ///
  /// In en, this message translates to:
  /// **'I\'m ready'**
  String get workspaceIMReady;

  /// No description provided for @workspaceConfirmThatYouAddedAllYourExpenses.
  ///
  /// In en, this message translates to:
  /// **'Confirm that you added all your expenses.'**
  String get workspaceConfirmThatYouAddedAllYourExpenses;

  /// No description provided for @workspaceFinishButtonUnlocksOnceEveryoneMarksReady.
  ///
  /// In en, this message translates to:
  /// **'Finish button unlocks once everyone marks ready.'**
  String get workspaceFinishButtonUnlocksOnceEveryoneMarksReady;

  /// No description provided for @workspaceGetsBackFromTheGroup.
  ///
  /// In en, this message translates to:
  /// **'Gets back from the group'**
  String get workspaceGetsBackFromTheGroup;

  /// No description provided for @workspaceSettledWithTheGroup.
  ///
  /// In en, this message translates to:
  /// **'Settled with the group'**
  String get workspaceSettledWithTheGroup;

  /// No description provided for @workspaceTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get workspaceTotalPaid;

  /// No description provided for @workspaceTotalOwes.
  ///
  /// In en, this message translates to:
  /// **'Total Owes'**
  String get workspaceTotalOwes;

  /// No description provided for @workspaceTransactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction history'**
  String get workspaceTransactionHistory;

  /// No description provided for @workspaceNoTransactionsYetForThisMember.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet for this member.'**
  String get workspaceNoTransactionsYetForThisMember;

  /// No description provided for @workspaceSettlements.
  ///
  /// In en, this message translates to:
  /// **'Settlements: {arg1}'**
  String workspaceSettlements(Object arg1);

  /// No description provided for @workspaceAllMembersMustMarkReadyBeforeStartingSettlements.
  ///
  /// In en, this message translates to:
  /// **'All members must mark ready before starting settlements.'**
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements;

  /// No description provided for @workspaceYouMarkedYourselfReadyToSettle.
  ///
  /// In en, this message translates to:
  /// **'You marked yourself ready to settle.'**
  String get workspaceYouMarkedYourselfReadyToSettle;

  /// No description provided for @workspaceReadyToSettleMarkRemoved.
  ///
  /// In en, this message translates to:
  /// **'Ready-to-settle mark removed.'**
  String get workspaceReadyToSettleMarkRemoved;

  /// No description provided for @workspaceReminderSent.
  ///
  /// In en, this message translates to:
  /// **'Reminder sent.'**
  String get workspaceReminderSent;

  /// No description provided for @workspaceInviteLinkOrAddFromFriends.
  ///
  /// In en, this message translates to:
  /// **'Invite link or add from friends'**
  String get workspaceInviteLinkOrAddFromFriends;

  /// No description provided for @workspaceOnlyTripCreatorCanEditThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Only trip creator can edit this trip.'**
  String get workspaceOnlyTripCreatorCanEditThisTrip;

  /// No description provided for @workspaceTripUpdated.
  ///
  /// In en, this message translates to:
  /// **'Trip updated.'**
  String get workspaceTripUpdated;

  /// No description provided for @workspaceFailedToUpdateTrip.
  ///
  /// In en, this message translates to:
  /// **'Failed to update trip.'**
  String get workspaceFailedToUpdateTrip;

  /// No description provided for @workspaceNoMembersSelectedYet.
  ///
  /// In en, this message translates to:
  /// **'No members selected yet.'**
  String get workspaceNoMembersSelectedYet;

  /// No description provided for @workspaceNoInternetExpenseSavedWithoutReceiptImage.
  ///
  /// In en, this message translates to:
  /// **'No internet. Expense will be saved without receipt image.'**
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage;

  /// No description provided for @workspaceRandomPicker.
  ///
  /// In en, this message translates to:
  /// **'Random picker'**
  String get workspaceRandomPicker;

  /// No description provided for @workspaceCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get workspaceCurrency;

  /// No description provided for @workspaceCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get workspaceCategory;

  /// No description provided for @workspaceCustomCategory.
  ///
  /// In en, this message translates to:
  /// **'Custom category'**
  String get workspaceCustomCategory;

  /// No description provided for @workspaceCategoryName.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get workspaceCategoryName;

  /// No description provided for @workspaceApartmentRentParkingEtc.
  ///
  /// In en, this message translates to:
  /// **'Apartment rent, parking, etc.'**
  String get workspaceApartmentRentParkingEtc;

  /// No description provided for @workspaceEnterACustomCategory.
  ///
  /// In en, this message translates to:
  /// **'Enter a custom category.'**
  String get workspaceEnterACustomCategory;

  /// No description provided for @workspacePickAnExpenseCategory.
  ///
  /// In en, this message translates to:
  /// **'Pick an expense category.'**
  String get workspacePickAnExpenseCategory;

  /// No description provided for @workspaceCategoryMustBeAtLeast2Characters.
  ///
  /// In en, this message translates to:
  /// **'Category must be at least 2 characters.'**
  String get workspaceCategoryMustBeAtLeast2Characters;

  /// No description provided for @workspaceCategoryMustBeUpTo64Characters.
  ///
  /// In en, this message translates to:
  /// **'Category must be up to 64 characters.'**
  String get workspaceCategoryMustBeUpTo64Characters;

  /// No description provided for @workspacePercentageSplitMustTotal100.
  ///
  /// In en, this message translates to:
  /// **'Percentage split must total 100%.'**
  String get workspacePercentageSplitMustTotal100;

  /// No description provided for @workspaceSharesMustBeGreaterThan0ForAllParticipants.
  ///
  /// In en, this message translates to:
  /// **'Shares must be greater than 0 for all participants.'**
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants;

  /// No description provided for @workspaceTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get workspaceTotalAmount;

  /// No description provided for @workspaceOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get workspaceOriginal;

  /// No description provided for @workspaceTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get workspaceTotalCost;

  /// No description provided for @workspaceStarted.
  ///
  /// In en, this message translates to:
  /// **'Started {arg1}'**
  String workspaceStarted(Object arg1);

  /// No description provided for @workspaceEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended {arg1}'**
  String workspaceEnded(Object arg1);

  /// No description provided for @workspaceArchivedTrip.
  ///
  /// In en, this message translates to:
  /// **'Archived trip'**
  String get workspaceArchivedTrip;

  /// No description provided for @workspaceActiveTrip.
  ///
  /// In en, this message translates to:
  /// **'Active trip'**
  String get workspaceActiveTrip;

  /// No description provided for @workspaceMemberProfile.
  ///
  /// In en, this message translates to:
  /// **'Member profile'**
  String get workspaceMemberProfile;

  /// No description provided for @workspaceTripOwner.
  ///
  /// In en, this message translates to:
  /// **'Trip owner'**
  String get workspaceTripOwner;

  /// No description provided for @workspaceMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get workspaceMember;

  /// No description provided for @workspaceReadyForSettlement.
  ///
  /// In en, this message translates to:
  /// **'Ready for settlement'**
  String get workspaceReadyForSettlement;

  /// No description provided for @workspaceNotReadyForSettlement.
  ///
  /// In en, this message translates to:
  /// **'Not ready for settlement'**
  String get workspaceNotReadyForSettlement;

  /// No description provided for @workspaceBankDetails.
  ///
  /// In en, this message translates to:
  /// **'Bank details'**
  String get workspaceBankDetails;

  /// No description provided for @workspaceIbanAndPayoutDetailsWillBeAddedHereInA.
  ///
  /// In en, this message translates to:
  /// **'IBAN and payout details will be added here in a next update.'**
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA;

  /// No description provided for @workspacePaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get workspacePaymentDetails;

  /// No description provided for @workspaceThisMemberHasNotAddedPayoutDetailsYet.
  ///
  /// In en, this message translates to:
  /// **'This member has not added payout details yet.'**
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet;

  /// No description provided for @workspaceBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get workspaceBankTransfer;

  /// No description provided for @workspaceHolder.
  ///
  /// In en, this message translates to:
  /// **'Holder'**
  String get workspaceHolder;

  /// No description provided for @workspaceCouldNotOpenPaymentLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open payment link.'**
  String get workspaceCouldNotOpenPaymentLink;

  /// No description provided for @workspaceTripActivity.
  ///
  /// In en, this message translates to:
  /// **'Trip activity'**
  String get workspaceTripActivity;

  /// No description provided for @workspacePaidExpenses.
  ///
  /// In en, this message translates to:
  /// **'Paid expenses'**
  String get workspacePaidExpenses;

  /// No description provided for @workspacePaidTotal.
  ///
  /// In en, this message translates to:
  /// **'Paid total'**
  String get workspacePaidTotal;

  /// No description provided for @workspaceInvolvedIn.
  ///
  /// In en, this message translates to:
  /// **'Involved in'**
  String get workspaceInvolvedIn;

  /// No description provided for @workspaceCurrentTrip.
  ///
  /// In en, this message translates to:
  /// **'Current trip'**
  String get workspaceCurrentTrip;

  /// No description provided for @workspaceCommonTrips.
  ///
  /// In en, this message translates to:
  /// **'Common trips'**
  String get workspaceCommonTrips;

  /// No description provided for @workspaceLoadingCommonTrips.
  ///
  /// In en, this message translates to:
  /// **'Loading common trips...'**
  String get workspaceLoadingCommonTrips;

  /// No description provided for @workspaceNoCommonTripsFoundYet.
  ///
  /// In en, this message translates to:
  /// **'No common trips found yet.'**
  String get workspaceNoCommonTripsFoundYet;

  /// No description provided for @workspaceCouldNotLoadAllCommonTripsShowingCurrentOne.
  ///
  /// In en, this message translates to:
  /// **'Could not load all common trips. Showing current one.'**
  String get workspaceCouldNotLoadAllCommonTripsShowingCurrentOne;

  /// No description provided for @workspaceMembers.
  ///
  /// In en, this message translates to:
  /// **'members'**
  String get workspaceMembers;

  /// No description provided for @workspaceExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get workspaceExpense;

  /// No description provided for @workspacePaid.
  ///
  /// In en, this message translates to:
  /// **'paid'**
  String get workspacePaid;

  /// No description provided for @workspaceLoadingMoreExpenses.
  ///
  /// In en, this message translates to:
  /// **'Loading more expenses...'**
  String get workspaceLoadingMoreExpenses;

  /// No description provided for @workspaceScrollDownToLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Scroll down to load more'**
  String get workspaceScrollDownToLoadMore;

  /// No description provided for @workspaceTripFinished.
  ///
  /// In en, this message translates to:
  /// **'Trip finished'**
  String get workspaceTripFinished;

  /// No description provided for @workspaceSettlementsAreUnlockedForThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Settlements are unlocked for this trip.'**
  String get workspaceSettlementsAreUnlockedForThisTrip;

  /// No description provided for @workspaceFinishTripToStartSettlements.
  ///
  /// In en, this message translates to:
  /// **'Finish trip to start settlements.'**
  String get workspaceFinishTripToStartSettlements;

  /// No description provided for @workspaceMarkedTransferAsSent.
  ///
  /// In en, this message translates to:
  /// **'{arg1} marked transfer as sent.'**
  String workspaceMarkedTransferAsSent(Object arg1);

  /// No description provided for @workspaceWaitingForToMarkAsPaid.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {arg1} to mark as paid.'**
  String workspaceWaitingForToMarkAsPaid(Object arg1);

  /// No description provided for @workspaceConfirmedReceivingThePayment.
  ///
  /// In en, this message translates to:
  /// **'{arg1} confirmed receiving the payment.'**
  String workspaceConfirmedReceivingThePayment(Object arg1);

  /// No description provided for @workspaceWaitingForToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {arg1} to confirm.'**
  String workspaceWaitingForToConfirm(Object arg1);

  /// No description provided for @workspaceAllTripSettlementsAreFullyCompleted.
  ///
  /// In en, this message translates to:
  /// **'All trip settlements are fully completed.'**
  String get workspaceAllTripSettlementsAreFullyCompleted;

  /// No description provided for @workspaceFinalStateAfterAllTransfersAreConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Final state after all transfers are confirmed.'**
  String get workspaceFinalStateAfterAllTransfersAreConfirmed;

  /// No description provided for @workspaceSettlementFlow.
  ///
  /// In en, this message translates to:
  /// **'Settlement flow'**
  String get workspaceSettlementFlow;

  /// No description provided for @workspaceActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get workspaceActions;

  /// No description provided for @workspaceQuickPay.
  ///
  /// In en, this message translates to:
  /// **'Quick pay'**
  String get workspaceQuickPay;

  /// No description provided for @workspacePayWithRevolut.
  ///
  /// In en, this message translates to:
  /// **'Pay with Revolut'**
  String get workspacePayWithRevolut;

  /// No description provided for @workspacePayWithPaypal.
  ///
  /// In en, this message translates to:
  /// **'Pay with PayPal'**
  String get workspacePayWithPaypal;

  /// No description provided for @workspacePayWithWise.
  ///
  /// In en, this message translates to:
  /// **'Pay with Wise'**
  String get workspacePayWithWise;

  /// No description provided for @workspaceTransferIsConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Transfer is confirmed.'**
  String get workspaceTransferIsConfirmed;

  /// No description provided for @workspaceWaitingForTheOtherMemberToCompleteTheNextStep.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the other member to complete the next step.'**
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep;

  /// No description provided for @workspaceSendReminder.
  ///
  /// In en, this message translates to:
  /// **'Send reminder'**
  String get workspaceSendReminder;

  /// No description provided for @workspaceInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get workspaceInProgress;

  /// No description provided for @workspaceTimeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Time unknown'**
  String get workspaceTimeUnknown;

  /// No description provided for @workspaceRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get workspaceRemind;

  /// No description provided for @workspaceYourPosition.
  ///
  /// In en, this message translates to:
  /// **'Your position'**
  String get workspaceYourPosition;

  /// No description provided for @workspaceRecentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get workspaceRecentActivity;

  /// No description provided for @workspaceNoRecentActivityYet.
  ///
  /// In en, this message translates to:
  /// **'No recent activity yet.'**
  String get workspaceNoRecentActivityYet;

  /// No description provided for @workspaceAddAtLeastOneMemberToStartSplittingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Add at least one member to start splitting expenses.'**
  String get workspaceAddAtLeastOneMemberToStartSplittingExpenses;

  /// No description provided for @workspaceMarkYourselfReadyToSettleAfterAddingAllYourExpenses.
  ///
  /// In en, this message translates to:
  /// **'Mark yourself ready to settle after adding all your expenses.'**
  String get workspaceMarkYourselfReadyToSettleAfterAddingAllYourExpenses;

  /// No description provided for @workspaceWaitingForMemberSToMarkReady.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {arg1} member(s) to mark ready.'**
  String workspaceWaitingForMemberSToMarkReady(Object arg1);

  /// No description provided for @workspaceAllMembersAreReadyYouCanFinishTheTripAnd.
  ///
  /// In en, this message translates to:
  /// **'All members are ready. You can finish the trip and start settlements.'**
  String get workspaceAllMembersAreReadyYouCanFinishTheTripAnd;

  /// No description provided for @workspaceAllMembersAreReadyWaitingForTheTripOwnerTo.
  ///
  /// In en, this message translates to:
  /// **'All members are ready. Waiting for the trip owner to start settlements.'**
  String get workspaceAllMembersAreReadyWaitingForTheTripOwnerTo;

  /// No description provided for @workspaceSettlementInProgressConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Settlement in progress: {arg1}/{arg2} confirmed.'**
  String workspaceSettlementInProgressConfirmed(Object arg1, Object arg2);

  /// No description provided for @workspaceNoActionsPendingThisTripIsSettled.
  ///
  /// In en, this message translates to:
  /// **'No actions pending. This trip is settled.'**
  String get workspaceNoActionsPendingThisTripIsSettled;

  /// No description provided for @workspaceNoActionsNeededRightNow.
  ///
  /// In en, this message translates to:
  /// **'No actions needed right now.'**
  String get workspaceNoActionsNeededRightNow;

  /// No description provided for @workspaceYouShouldReceive.
  ///
  /// In en, this message translates to:
  /// **'You should receive {arg1}.'**
  String workspaceYouShouldReceive(Object arg1);

  /// No description provided for @workspaceYouShouldPay.
  ///
  /// In en, this message translates to:
  /// **'You should pay {arg1}.'**
  String workspaceYouShouldPay(Object arg1);

  /// No description provided for @workspaceYouAreCurrentlySettledInThisTrip.
  ///
  /// In en, this message translates to:
  /// **'You are currently settled in this trip.'**
  String get workspaceYouAreCurrentlySettledInThisTrip;

  /// No description provided for @workspaceUnknownTime.
  ///
  /// In en, this message translates to:
  /// **'Unknown time'**
  String get workspaceUnknownTime;

  /// No description provided for @workspaceJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get workspaceJustNow;

  /// No description provided for @workspaceMinAgo.
  ///
  /// In en, this message translates to:
  /// **'{arg1} min ago'**
  String workspaceMinAgo(Object arg1);

  /// No description provided for @workspaceHAgo.
  ///
  /// In en, this message translates to:
  /// **'{arg1} h ago'**
  String workspaceHAgo(Object arg1);

  /// No description provided for @workspaceDAgo.
  ///
  /// In en, this message translates to:
  /// **'{arg1} d ago'**
  String workspaceDAgo(Object arg1);

  /// No description provided for @friendsRemoveFriend.
  ///
  /// In en, this message translates to:
  /// **'Remove friend'**
  String get friendsRemoveFriend;

  /// No description provided for @friendsRemoveThisFriend.
  ///
  /// In en, this message translates to:
  /// **'Remove this friend?'**
  String get friendsRemoveThisFriend;

  /// No description provided for @friendsWillBeRemovedFromYourFriendsListYouCanAdd.
  ///
  /// In en, this message translates to:
  /// **'{arg1} will be removed from your friends list. You can add them again later.'**
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1);

  /// No description provided for @friendsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get friendsContinue;

  /// No description provided for @friendsFriendRemoved.
  ///
  /// In en, this message translates to:
  /// **'Friend removed.'**
  String get friendsFriendRemoved;

  /// No description provided for @friendsCouldNotRemoveFriend.
  ///
  /// In en, this message translates to:
  /// **'Could not remove friend.'**
  String get friendsCouldNotRemoveFriend;

  /// No description provided for @friendsFriendProfile.
  ///
  /// In en, this message translates to:
  /// **'Friend profile'**
  String get friendsFriendProfile;

  /// No description provided for @friendsMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get friendsMoreActions;

  /// No description provided for @friendsThisFriendHasNotAddedPayoutDetailsYet.
  ///
  /// In en, this message translates to:
  /// **'This friend has not added payout details yet.'**
  String get friendsThisFriendHasNotAddedPayoutDetailsYet;

  /// No description provided for @friendsCouldNotLoadCommonTripsRightNow.
  ///
  /// In en, this message translates to:
  /// **'Could not load common trips right now.'**
  String get friendsCouldNotLoadCommonTripsRightNow;

  /// No description provided for @friendsFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get friendsFinished;

  /// No description provided for @friendsTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip #{arg1}'**
  String friendsTrip(Object arg1);

  /// No description provided for @friendsMembers.
  ///
  /// In en, this message translates to:
  /// **'{arg1} members'**
  String friendsMembers(Object arg1);

  /// No description provided for @friendsNoDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get friendsNoDate;

  /// No description provided for @friendsIncomingRequests.
  ///
  /// In en, this message translates to:
  /// **'INCOMING REQUESTS'**
  String get friendsIncomingRequests;

  /// No description provided for @friendsSentInvites.
  ///
  /// In en, this message translates to:
  /// **'SENT INVITES'**
  String get friendsSentInvites;

  /// No description provided for @friendsMyFriends.
  ///
  /// In en, this message translates to:
  /// **'MY FRIENDS'**
  String get friendsMyFriends;

  /// No description provided for @friendsRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get friendsRequests;

  /// No description provided for @friendsIncoming.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get friendsIncoming;

  /// No description provided for @friendsIncomingRequestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'wants to be friends'**
  String get friendsIncomingRequestSubtitle;

  /// No description provided for @friendsOutgoingInviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invite sent'**
  String get friendsOutgoingInviteSubtitle;

  /// No description provided for @friendsNoPendingActivity.
  ///
  /// In en, this message translates to:
  /// **'No friend requests'**
  String get friendsNoPendingActivity;

  /// No description provided for @friendsInviteSentTo.
  ///
  /// In en, this message translates to:
  /// **'Invite sent to {arg1}.'**
  String friendsInviteSentTo(Object arg1);

  /// No description provided for @friendsNoIncomingRequests.
  ///
  /// In en, this message translates to:
  /// **'No incoming requests'**
  String get friendsNoIncomingRequests;

  /// No description provided for @friendsDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get friendsDecline;

  /// No description provided for @friendsAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get friendsAccept;

  /// No description provided for @friendsNoSentInvites.
  ///
  /// In en, this message translates to:
  /// **'No sent invites'**
  String get friendsNoSentInvites;

  /// No description provided for @friendsNoFriendsYet.
  ///
  /// In en, this message translates to:
  /// **'No friends yet'**
  String get friendsNoFriendsYet;

  /// No description provided for @friendsScrollDownToLoadMoreFriends.
  ///
  /// In en, this message translates to:
  /// **'Scroll down to load more friends.'**
  String get friendsScrollDownToLoadMoreFriends;

  /// No description provided for @friendsUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get friendsUser;

  /// No description provided for @friendsSearchUsers.
  ///
  /// In en, this message translates to:
  /// **'Search users'**
  String get friendsSearchUsers;

  /// No description provided for @friendsFindByNameOrEmailAndSendInvite.
  ///
  /// In en, this message translates to:
  /// **'Find by name or email and send invite'**
  String get friendsFindByNameOrEmailAndSendInvite;

  /// No description provided for @friendsScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get friendsScanQr;

  /// No description provided for @friendsScanAnotherUserToAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Scan another user to add friend'**
  String get friendsScanAnotherUserToAddFriend;

  /// No description provided for @friendsMyQr.
  ///
  /// In en, this message translates to:
  /// **'My QR'**
  String get friendsMyQr;

  /// No description provided for @friendsShowOrShareYourQrCode.
  ///
  /// In en, this message translates to:
  /// **'Show or share your QR code'**
  String get friendsShowOrShareYourQrCode;

  /// No description provided for @friendsScanFriendQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Friend QR'**
  String get friendsScanFriendQrTitle;

  /// No description provided for @friendsPlaceFriendQrInsideFrame.
  ///
  /// In en, this message translates to:
  /// **'Place friend QR code inside the frame'**
  String get friendsPlaceFriendQrInsideFrame;

  /// No description provided for @friendsHoldFriendQrInsideFrame.
  ///
  /// In en, this message translates to:
  /// **'Hold QR inside the frame'**
  String get friendsHoldFriendQrInsideFrame;

  /// No description provided for @friendsConfirmAddFriendTitle.
  ///
  /// In en, this message translates to:
  /// **'Add {arg1} as friend?'**
  String friendsConfirmAddFriendTitle(Object arg1);

  /// No description provided for @friendsConfirmSendFriendInviteText.
  ///
  /// In en, this message translates to:
  /// **'{arg1} will receive your friend request.'**
  String friendsConfirmSendFriendInviteText(Object arg1);

  /// No description provided for @friendsConfirmAcceptFriendRequestText.
  ///
  /// In en, this message translates to:
  /// **'Accept {arg1}\'s friend request?'**
  String friendsConfirmAcceptFriendRequestText(Object arg1);

  /// No description provided for @friendsMyFriendQrTitle.
  ///
  /// In en, this message translates to:
  /// **'My Friend QR'**
  String get friendsMyFriendQrTitle;

  /// No description provided for @friendsOpenFriendsScanQrOnAnotherPhoneAndScanThisCode.
  ///
  /// In en, this message translates to:
  /// **'Scan this QR or share the link to add me on Splyto.'**
  String get friendsOpenFriendsScanQrOnAnotherPhoneAndScanThisCode;

  /// No description provided for @friendsAddMeOnTripSplitFriends.
  ///
  /// In en, this message translates to:
  /// **'Add me on Splyto.'**
  String get friendsAddMeOnTripSplitFriends;

  /// No description provided for @friendsTripSplitFriendCode.
  ///
  /// In en, this message translates to:
  /// **'Splyto friend link'**
  String get friendsTripSplitFriendCode;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// No description provided for @friendsQrCodeIsNotAValidFriendCode.
  ///
  /// In en, this message translates to:
  /// **'QR code is not a valid friend code.'**
  String get friendsQrCodeIsNotAValidFriendCode;

  /// No description provided for @friendsYouCannotAddYourself.
  ///
  /// In en, this message translates to:
  /// **'You cannot add yourself.'**
  String get friendsYouCannotAddYourself;

  /// No description provided for @friendsThisUserIsAlreadyInYourFriendsList.
  ///
  /// In en, this message translates to:
  /// **'This user is already in your friends list.'**
  String get friendsThisUserIsAlreadyInYourFriendsList;

  /// No description provided for @friendsInviteToThisUserIsAlreadySent.
  ///
  /// In en, this message translates to:
  /// **'Invite to this user is already sent.'**
  String get friendsInviteToThisUserIsAlreadySent;

  /// No description provided for @friendsFriendRequestProcessed.
  ///
  /// In en, this message translates to:
  /// **'Friend request processed.'**
  String get friendsFriendRequestProcessed;

  /// No description provided for @friendsFailedToProcessFriendQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to process friend QR.'**
  String get friendsFailedToProcessFriendQr;

  /// No description provided for @friendsCouldNotLoadYourUserProfile.
  ///
  /// In en, this message translates to:
  /// **'Could not load your user profile.'**
  String get friendsCouldNotLoadYourUserProfile;

  /// No description provided for @friendsMyProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get friendsMyProfile;

  /// No description provided for @friendsUnexpectedErrorLoadingFriends.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error loading friends.'**
  String get friendsUnexpectedErrorLoadingFriends;

  /// No description provided for @friendsFriendAdded.
  ///
  /// In en, this message translates to:
  /// **'Friend added.'**
  String get friendsFriendAdded;

  /// No description provided for @friendsRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request declined.'**
  String get friendsRequestDeclined;

  /// No description provided for @friendsFailedToUpdateRequest.
  ///
  /// In en, this message translates to:
  /// **'Failed to update request.'**
  String get friendsFailedToUpdateRequest;

  /// No description provided for @friendsCancelInvite.
  ///
  /// In en, this message translates to:
  /// **'Cancel invite'**
  String get friendsCancelInvite;

  /// No description provided for @friendsCancelInviteTo.
  ///
  /// In en, this message translates to:
  /// **'Cancel invite to {arg1}?'**
  String friendsCancelInviteTo(Object arg1);

  /// No description provided for @friendsKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get friendsKeep;

  /// No description provided for @friendsInviteToCancelled.
  ///
  /// In en, this message translates to:
  /// **'Invite to {arg1} cancelled.'**
  String friendsInviteToCancelled(Object arg1);

  /// No description provided for @friendsFailedToCancelInvite.
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel invite.'**
  String get friendsFailedToCancelInvite;

  /// No description provided for @analyticsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get analyticsOther;

  /// No description provided for @analyticsSelectATripForAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Select a trip for analytics'**
  String get analyticsSelectATripForAnalytics;

  /// No description provided for @analyticsMembers.
  ///
  /// In en, this message translates to:
  /// **'{arg1} • {arg2} members • {arg3} • {arg4}'**
  String analyticsMembers(Object arg1, Object arg2, Object arg3, Object arg4);

  /// No description provided for @analyticsDailySpending.
  ///
  /// In en, this message translates to:
  /// **'Daily spending'**
  String get analyticsDailySpending;

  /// No description provided for @analyticsMyDaily.
  ///
  /// In en, this message translates to:
  /// **'My daily'**
  String get analyticsMyDaily;

  /// No description provided for @analyticsGroupDaily.
  ///
  /// In en, this message translates to:
  /// **'Group daily'**
  String get analyticsGroupDaily;

  /// No description provided for @analyticsByMember.
  ///
  /// In en, this message translates to:
  /// **'By Member'**
  String get analyticsByMember;

  /// No description provided for @analyticsShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get analyticsShowLess;

  /// No description provided for @analyticsByCategory.
  ///
  /// In en, this message translates to:
  /// **'By Category'**
  String get analyticsByCategory;

  /// No description provided for @analyticsQuickInsights.
  ///
  /// In en, this message translates to:
  /// **'Quick insights'**
  String get analyticsQuickInsights;

  /// No description provided for @analyticsBiggestExpense.
  ///
  /// In en, this message translates to:
  /// **'Biggest expense: {arg1} ({arg2})'**
  String analyticsBiggestExpense(Object arg1, Object arg2);

  /// No description provided for @analyticsTopSpender.
  ///
  /// In en, this message translates to:
  /// **'Top spender: {arg1} ({arg2})'**
  String analyticsTopSpender(Object arg1, Object arg2);

  /// No description provided for @analyticsHighestGroupDay.
  ///
  /// In en, this message translates to:
  /// **'Highest group day: {arg1} ({arg2})'**
  String analyticsHighestGroupDay(Object arg1, Object arg2);

  /// No description provided for @analyticsNoDates.
  ///
  /// In en, this message translates to:
  /// **'No dates'**
  String get analyticsNoDates;

  /// No description provided for @friendsSearchFailedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Search failed. Try again.'**
  String get friendsSearchFailedTryAgain;

  /// No description provided for @friendsFailedToSendInvite.
  ///
  /// In en, this message translates to:
  /// **'Failed to send invite.'**
  String get friendsFailedToSendInvite;

  /// No description provided for @friendsAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Add friend'**
  String get friendsAddFriend;

  /// No description provided for @friendsSearchByNameOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Search by name or email'**
  String get friendsSearchByNameOrEmail;

  /// No description provided for @friendsTypeAtLeast2CharactersToSearch.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 characters to search.'**
  String get friendsTypeAtLeast2CharactersToSearch;

  /// No description provided for @friendsNoUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get friendsNoUsersFound;

  /// No description provided for @friendsInviteAction.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get friendsInviteAction;

  /// No description provided for @workspacePaidForGroup.
  ///
  /// In en, this message translates to:
  /// **'Paid for group'**
  String get workspacePaidForGroup;

  /// No description provided for @workspacePaidForGroupDate.
  ///
  /// In en, this message translates to:
  /// **'Paid for group • {arg1}'**
  String workspacePaidForGroupDate(Object arg1);

  /// No description provided for @workspaceShareOfExpense.
  ///
  /// In en, this message translates to:
  /// **'Share of expense'**
  String get workspaceShareOfExpense;

  /// No description provided for @workspaceShareOfExpenseDate.
  ///
  /// In en, this message translates to:
  /// **'Share of expense • {arg1}'**
  String workspaceShareOfExpenseDate(Object arg1);

  /// No description provided for @paymentHolderNameCopied.
  ///
  /// In en, this message translates to:
  /// **'Holder name copied.'**
  String get paymentHolderNameCopied;

  /// No description provided for @paymentIbanCopied.
  ///
  /// In en, this message translates to:
  /// **'IBAN copied.'**
  String get paymentIbanCopied;

  /// No description provided for @paymentSwiftCopied.
  ///
  /// In en, this message translates to:
  /// **'SWIFT copied.'**
  String get paymentSwiftCopied;

  /// No description provided for @paymentRevtagCopied.
  ///
  /// In en, this message translates to:
  /// **'Revtag copied.'**
  String get paymentRevtagCopied;

  /// No description provided for @paymentCouldNotCopyToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Could not copy to clipboard.'**
  String get paymentCouldNotCopyToClipboard;

  /// No description provided for @paymentCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied.'**
  String get paymentCopied;

  /// No description provided for @paymentRequestAction.
  ///
  /// In en, this message translates to:
  /// **'Request payment'**
  String get paymentRequestAction;

  /// No description provided for @paymentRecordAction.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get paymentRecordAction;

  /// No description provided for @paymentRequestSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Request payment'**
  String get paymentRequestSheetTitle;

  /// No description provided for @paymentRecordSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get paymentRecordSheetTitle;

  /// No description provided for @paymentRequestSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Ask {arg1} to pay an amount they currently owe you.'**
  String paymentRequestSheetBody(Object arg1);

  /// No description provided for @paymentRecordSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Use this after you paid {arg1} outside Splyto. They will confirm receiving it.'**
  String paymentRecordSheetBody(Object arg1);

  /// No description provided for @paymentMaxAmount.
  ///
  /// In en, this message translates to:
  /// **'Maximum {arg1}'**
  String paymentMaxAmount(Object arg1);

  /// No description provided for @paymentNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer, Revolut, cash...'**
  String get paymentNoteHint;

  /// No description provided for @paymentAmountPositiveError.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than zero.'**
  String get paymentAmountPositiveError;

  /// No description provided for @paymentAmountTooHighError.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot be higher than the outstanding balance.'**
  String get paymentAmountTooHighError;

  /// No description provided for @paymentRequestCreated.
  ///
  /// In en, this message translates to:
  /// **'Payment request sent.'**
  String get paymentRequestCreated;

  /// No description provided for @paymentRecordedWaiting.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded. Waiting for confirmation.'**
  String get paymentRecordedWaiting;

  /// No description provided for @paymentConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm payment'**
  String get paymentConfirmTitle;

  /// No description provided for @paymentConfirmText.
  ///
  /// In en, this message translates to:
  /// **'Confirm that you received {arg1} from {arg2}.'**
  String paymentConfirmText(Object arg1, Object arg2);

  /// No description provided for @paymentConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed.'**
  String get paymentConfirmedMessage;

  /// No description provided for @paymentCancelRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel payment record'**
  String get paymentCancelRecordTitle;

  /// No description provided for @paymentCancelRecordText.
  ///
  /// In en, this message translates to:
  /// **'Cancel the {arg1} payment mark to {arg2}?'**
  String paymentCancelRecordText(Object arg1, Object arg2);

  /// No description provided for @paymentRecordCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment record cancelled.'**
  String get paymentRecordCancelled;

  /// No description provided for @paymentNotReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment not received'**
  String get paymentNotReceivedTitle;

  /// No description provided for @paymentNotReceivedText.
  ///
  /// In en, this message translates to:
  /// **'Mark the {arg1} payment from {arg2} as not received?'**
  String paymentNotReceivedText(Object arg1, Object arg2);

  /// No description provided for @paymentMarkedNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment marked as not received.'**
  String get paymentMarkedNotReceived;

  /// No description provided for @paymentActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment activity'**
  String get paymentActivityTitle;

  /// No description provided for @paymentOpenRequestsCount.
  ///
  /// In en, this message translates to:
  /// **'{arg1} open payment requests'**
  String paymentOpenRequestsCount(Object arg1);

  /// No description provided for @paymentAwaitingConfirmationCount.
  ///
  /// In en, this message translates to:
  /// **'{arg1} payments awaiting confirmation'**
  String paymentAwaitingConfirmationCount(Object arg1);

  /// No description provided for @paymentRecordedPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recorded payments'**
  String get paymentRecordedPaymentsTitle;

  /// No description provided for @paymentRequestedFrom.
  ///
  /// In en, this message translates to:
  /// **'{arg1} requested payment from {arg2}'**
  String paymentRequestedFrom(Object arg1, Object arg2);

  /// No description provided for @paymentPaidTo.
  ///
  /// In en, this message translates to:
  /// **'{arg1} paid {arg2}'**
  String paymentPaidTo(Object arg1, Object arg2);

  /// No description provided for @paymentRequestPendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment requested'**
  String get paymentRequestPendingStatus;

  /// No description provided for @paymentAwaitingConfirmationStatus.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get paymentAwaitingConfirmationStatus;

  /// No description provided for @paymentReviewRequestAction.
  ///
  /// In en, this message translates to:
  /// **'Review request'**
  String get paymentReviewRequestAction;

  /// No description provided for @paymentViewDetailsAction.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get paymentViewDetailsAction;

  /// No description provided for @paymentMarkPaidAction.
  ///
  /// In en, this message translates to:
  /// **'I have paid'**
  String get paymentMarkPaidAction;

  /// No description provided for @paymentDeclineAction.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get paymentDeclineAction;

  /// No description provided for @paymentRequestReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment request'**
  String get paymentRequestReviewTitle;

  /// No description provided for @paymentRequestReviewBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} requested {arg2} from you. Pay outside Splyto, then mark it as paid.'**
  String paymentRequestReviewBody(Object arg1, Object arg2);

  /// No description provided for @paymentRequestMarkPaidConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark request as paid?'**
  String get paymentRequestMarkPaidConfirmTitle;

  /// No description provided for @paymentRequestMarkPaidConfirmText.
  ///
  /// In en, this message translates to:
  /// **'Confirm only after you have paid {arg1} to {arg2} outside Splyto.'**
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2);

  /// No description provided for @paymentRequestMarkedPaid.
  ///
  /// In en, this message translates to:
  /// **'Marked as paid. Waiting for confirmation.'**
  String get paymentRequestMarkedPaid;

  /// No description provided for @paymentRequestCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel payment request?'**
  String get paymentRequestCancelTitle;

  /// No description provided for @paymentRequestCancelText.
  ///
  /// In en, this message translates to:
  /// **'Cancel your {arg1} request to {arg2}?'**
  String paymentRequestCancelText(Object arg1, Object arg2);

  /// No description provided for @paymentRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment request cancelled.'**
  String get paymentRequestCancelled;

  /// No description provided for @paymentRequestDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline payment request?'**
  String get paymentRequestDeclineTitle;

  /// No description provided for @paymentRequestDeclineText.
  ///
  /// In en, this message translates to:
  /// **'Decline the {arg1} request from {arg2}? They will be notified.'**
  String paymentRequestDeclineText(Object arg1, Object arg2);

  /// No description provided for @paymentRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Payment request declined.'**
  String get paymentRequestDeclined;

  /// No description provided for @paymentPendingBeforeFinish.
  ///
  /// In en, this message translates to:
  /// **'Resolve open payment requests and unconfirmed payments before final settlement.'**
  String get paymentPendingBeforeFinish;

  /// No description provided for @paymentFinishBlockedByPending.
  ///
  /// In en, this message translates to:
  /// **'Finish unlocks after payment requests and unconfirmed payments are resolved.'**
  String get paymentFinishBlockedByPending;

  /// No description provided for @notificationPaymentRequestedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment requested'**
  String get notificationPaymentRequestedTitle;

  /// No description provided for @notificationPaymentRequestedBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} requested {arg2} from you.'**
  String notificationPaymentRequestedBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentRequestedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'You received a payment request.'**
  String get notificationPaymentRequestedBodyGeneric;

  /// No description provided for @notificationPaymentRequestSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Requested payment sent'**
  String get notificationPaymentRequestSentTitle;

  /// No description provided for @notificationPaymentRequestSentBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} marked your {arg2} payment request as paid.'**
  String notificationPaymentRequestSentBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentRequestSentBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your payment request was marked as paid.'**
  String get notificationPaymentRequestSentBodyGeneric;

  /// No description provided for @notificationPaymentRequestCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment request cancelled'**
  String get notificationPaymentRequestCancelledTitle;

  /// No description provided for @notificationPaymentRequestCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} cancelled the {arg2} payment request.'**
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentRequestCancelledBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A payment request was cancelled.'**
  String get notificationPaymentRequestCancelledBodyGeneric;

  /// No description provided for @notificationPaymentRequestDeclinedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment request declined'**
  String get notificationPaymentRequestDeclinedTitle;

  /// No description provided for @notificationPaymentRequestDeclinedBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} declined your {arg2} payment request.'**
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentRequestDeclinedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your payment request was declined.'**
  String get notificationPaymentRequestDeclinedBodyGeneric;

  /// No description provided for @notificationPaymentSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment marked as sent'**
  String get notificationPaymentSentTitle;

  /// No description provided for @notificationPaymentSentBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} marked {arg2} as paid to you.'**
  String notificationPaymentSentBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentSentBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A payment was marked as sent to you.'**
  String get notificationPaymentSentBodyGeneric;

  /// No description provided for @notificationPaymentConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get notificationPaymentConfirmedTitle;

  /// No description provided for @notificationPaymentConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} confirmed receiving {arg2} from you.'**
  String notificationPaymentConfirmedBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentConfirmedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'Your payment was confirmed.'**
  String get notificationPaymentConfirmedBodyGeneric;

  /// No description provided for @notificationPaymentCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get notificationPaymentCancelledTitle;

  /// No description provided for @notificationPaymentCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} cancelled the {arg2} payment mark.'**
  String notificationPaymentCancelledBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentCancelledBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A payment mark was cancelled.'**
  String get notificationPaymentCancelledBodyGeneric;

  /// No description provided for @notificationPaymentNotReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment not received'**
  String get notificationPaymentNotReceivedTitle;

  /// No description provided for @notificationPaymentNotReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} marked the {arg2} payment as not received.'**
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2);

  /// No description provided for @notificationPaymentNotReceivedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'A payment was marked as not received.'**
  String get notificationPaymentNotReceivedBodyGeneric;

  /// No description provided for @quickStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Start'**
  String get quickStartTitle;

  /// No description provided for @quickStartCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Solo or with friends'**
  String get quickStartCreateTitle;

  /// No description provided for @quickStartCreateBody.
  ///
  /// In en, this message translates to:
  /// **'Create a trip for yourself or a group. Add friends with a link or QR code and invite them in.'**
  String get quickStartCreateBody;

  /// No description provided for @quickStartInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel together or solo'**
  String get quickStartInviteTitle;

  /// No description provided for @quickStartInviteBody.
  ///
  /// In en, this message translates to:
  /// **'Invite friends to share your trip, or start a personal trip on your own.'**
  String get quickStartInviteBody;

  /// No description provided for @quickStartExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses in many currencies'**
  String get quickStartExpenseTitle;

  /// No description provided for @quickStartExpenseBody.
  ///
  /// In en, this message translates to:
  /// **'Choose who paid and how to split. Other currencies convert at the rate from the purchase date, even if you add them later.'**
  String get quickStartExpenseBody;

  /// No description provided for @quickStartSettleTitle.
  ///
  /// In en, this message translates to:
  /// **'Settle up easily'**
  String get quickStartSettleTitle;

  /// No description provided for @quickStartSettleBody.
  ///
  /// In en, this message translates to:
  /// **'See who owes whom, pay your own way and confirm it in the app.'**
  String get quickStartSettleBody;

  /// No description provided for @quickStartAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget and spending'**
  String get quickStartAnalyticsTitle;

  /// No description provided for @quickStartAnalyticsBody.
  ///
  /// In en, this message translates to:
  /// **'Set a budget for your trip or group, then see spending by category, trip and day.'**
  String get quickStartAnalyticsBody;

  /// No description provided for @quickStartMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your places'**
  String get quickStartMapTitle;

  /// No description provided for @quickStartMapBody.
  ///
  /// In en, this message translates to:
  /// **'Add the cities you’ve visited to your private travel map. Only you can see it.'**
  String get quickStartMapBody;

  /// No description provided for @quickStartLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Find each other'**
  String get quickStartLiveTitle;

  /// No description provided for @quickStartLiveBody.
  ///
  /// In en, this message translates to:
  /// **'On group trips, share your live location for the time you choose. Trip members can see it, and you can stop anytime.'**
  String get quickStartLiveBody;

  /// No description provided for @quickStartNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get quickStartNext;

  /// No description provided for @quickStartBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get quickStartBack;

  /// No description provided for @quickStartSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get quickStartSkip;

  /// No description provided for @quickStartCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create trip'**
  String get quickStartCreateAction;

  /// No description provided for @quickStartSignUpAction.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get quickStartSignUpAction;

  /// No description provided for @quickStartClose.
  ///
  /// In en, this message translates to:
  /// **'Close Quick Start'**
  String get quickStartClose;

  /// No description provided for @quickStartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See how trips and expenses work'**
  String get quickStartSubtitle;

  /// No description provided for @quickStartStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String quickStartStep(int step, int total);

  /// No description provided for @workspaceTripTotal.
  ///
  /// In en, this message translates to:
  /// **'Trip total'**
  String get workspaceTripTotal;

  /// No description provided for @workspacePersonalTotal.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get workspacePersonalTotal;

  /// No description provided for @workspaceBalanceEven.
  ///
  /// In en, this message translates to:
  /// **'Your balance is even'**
  String get workspaceBalanceEven;

  /// No description provided for @workspaceBalanceOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {amount}'**
  String workspaceBalanceOwe(String amount);

  /// No description provided for @workspaceBalanceReceive.
  ///
  /// In en, this message translates to:
  /// **'You get back {amount}'**
  String workspaceBalanceReceive(String amount);

  /// No description provided for @workspaceMemberCount.
  ///
  /// In en, this message translates to:
  /// **'{count} members'**
  String workspaceMemberCount(int count);

  /// No description provided for @workspaceSearchExpenses.
  ///
  /// In en, this message translates to:
  /// **'Search expenses'**
  String get workspaceSearchExpenses;

  /// Heading above the expenses dated today in a trip's expense list.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get workspaceExpensesToday;

  /// No description provided for @workspaceClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get workspaceClearSearch;

  /// No description provided for @workspaceSearchLoadedHint.
  ///
  /// In en, this message translates to:
  /// **'Search covers loaded expenses. Load more to include older expenses.'**
  String get workspaceSearchLoadedHint;

  /// No description provided for @workspaceNoExpenseMatches.
  ///
  /// In en, this message translates to:
  /// **'No matching expenses'**
  String get workspaceNoExpenseMatches;

  /// No description provided for @workspaceNoExpenseMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try another search or clear it to see all loaded expenses.'**
  String get workspaceNoExpenseMatchesBody;

  /// No description provided for @workspaceEmptyPersonalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Add your first expense to start tracking your spending.'**
  String get workspaceEmptyPersonalExpenses;

  /// No description provided for @workspaceEmptyGroupExpenses.
  ///
  /// In en, this message translates to:
  /// **'Add your first shared expense to see everyone’s share.'**
  String get workspaceEmptyGroupExpenses;

  /// No description provided for @workspaceLoadMoreExpenses.
  ///
  /// In en, this message translates to:
  /// **'Load more expenses'**
  String get workspaceLoadMoreExpenses;

  /// No description provided for @workspaceOriginalExpenseAmount.
  ///
  /// In en, this message translates to:
  /// **'Original amount: {amount}'**
  String workspaceOriginalExpenseAmount(String amount);

  /// No description provided for @workspaceCommentCount.
  ///
  /// In en, this message translates to:
  /// **'{count} comments'**
  String workspaceCommentCount(int count);

  /// No description provided for @workspaceExpenseActions.
  ///
  /// In en, this message translates to:
  /// **'Expense actions'**
  String get workspaceExpenseActions;

  /// No description provided for @workspaceLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load this trip'**
  String get workspaceLoadErrorTitle;

  /// No description provided for @workspaceCachedWarning.
  ///
  /// In en, this message translates to:
  /// **'Showing saved data. It may be out of date.'**
  String get workspaceCachedWarning;

  /// No description provided for @workspaceActivityTab.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get workspaceActivityTab;

  /// No description provided for @workspaceLoadingTrip.
  ///
  /// In en, this message translates to:
  /// **'Loading trip'**
  String get workspaceLoadingTrip;

  /// No description provided for @workspaceRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Refresh failed'**
  String get workspaceRefreshFailed;

  /// No description provided for @expenseDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense details'**
  String get expenseDetailsTitle;

  /// No description provided for @expenseQuickCategories.
  ///
  /// In en, this message translates to:
  /// **'Quick categories'**
  String get expenseQuickCategories;

  /// No description provided for @expenseReceiptUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading receipt…'**
  String get expenseReceiptUploading;

  /// No description provided for @expenseReceiptUploadOnSave.
  ///
  /// In en, this message translates to:
  /// **'Receipt will upload when you save.'**
  String get expenseReceiptUploadOnSave;

  /// No description provided for @expenseCommentsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load comments. Try again.'**
  String get expenseCommentsLoadFailed;

  /// No description provided for @expenseReplyAction.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get expenseReplyAction;

  /// No description provided for @expenseReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply…'**
  String get expenseReplyHint;

  /// No description provided for @expenseReplyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to {name}'**
  String expenseReplyTo(String name);

  /// No description provided for @balanceEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Balances appear after expenses are added.'**
  String get balanceEmptyBody;

  /// No description provided for @balanceAfterPayments.
  ///
  /// In en, this message translates to:
  /// **'Balances include confirmed payments.'**
  String get balanceAfterPayments;

  /// No description provided for @balanceExpenseShare.
  ///
  /// In en, this message translates to:
  /// **'Expense share'**
  String get balanceExpenseShare;

  /// No description provided for @balanceHistoryScope.
  ///
  /// In en, this message translates to:
  /// **'Loaded expenses and confirmed payments. This list may not include the entire trip history.'**
  String get balanceHistoryScope;

  /// No description provided for @balancePaymentTo.
  ///
  /// In en, this message translates to:
  /// **'Payment to {name}'**
  String balancePaymentTo(String name);

  /// No description provided for @balancePaymentFrom.
  ///
  /// In en, this message translates to:
  /// **'Payment from {name}'**
  String balancePaymentFrom(String name);

  /// No description provided for @settlementEmptyActive.
  ///
  /// In en, this message translates to:
  /// **'Mark everyone ready before starting final settlements.'**
  String get settlementEmptyActive;

  /// No description provided for @settlementEmptyClosed.
  ///
  /// In en, this message translates to:
  /// **'No transfers are listed for this trip.'**
  String get settlementEmptyClosed;

  /// No description provided for @settlementConfirmedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} transfers confirmed'**
  String settlementConfirmedCount(int count, int total);

  /// No description provided for @settlementReadyCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} members ready'**
  String settlementReadyCount(int count, int total);

  /// No description provided for @settlementMemberReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get settlementMemberReady;

  /// No description provided for @settlementMemberNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready'**
  String get settlementMemberNotReady;

  /// No description provided for @settlementSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested transfer'**
  String get settlementSuggested;

  /// No description provided for @activityLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh activity. Any visible entries may be out of date.'**
  String get activityLoadFailed;

  /// No description provided for @activityMember.
  ///
  /// In en, this message translates to:
  /// **'Trip member'**
  String get activityMember;

  /// No description provided for @friendsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Find a friend by name or email, or use a QR code.'**
  String get friendsEmptyBody;

  /// No description provided for @friendsDeclineAction.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get friendsDeclineAction;

  /// No description provided for @friendsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading friends'**
  String get friendsLoading;

  /// No description provided for @friendsCommonTripsCount.
  ///
  /// In en, this message translates to:
  /// **'Shared trips: {count}'**
  String friendsCommonTripsCount(int count);

  /// No description provided for @memberActivityScope.
  ///
  /// In en, this message translates to:
  /// **'Based on loaded expenses; this may not cover the whole trip.'**
  String get memberActivityScope;

  /// No description provided for @sharedTripsLoadedLimit.
  ///
  /// In en, this message translates to:
  /// **'Showing up to 20 shared trips.'**
  String get sharedTripsLoadedLimit;

  /// No description provided for @memberRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get memberRemoveTitle;

  /// No description provided for @memberRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this trip? This is only possible if they have no expenses, settlements or balances.'**
  String memberRemoveBody(String name);

  /// No description provided for @memberRemoveAction.
  ///
  /// In en, this message translates to:
  /// **'Remove from trip'**
  String get memberRemoveAction;

  /// No description provided for @memberRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from trip.'**
  String memberRemoved(String name);

  /// No description provided for @profilePaymentNotAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added yet'**
  String get profilePaymentNotAdded;

  /// No description provided for @friendRelationshipLabel.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get friendRelationshipLabel;

  /// No description provided for @sharedTripsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Trips you both join will appear here.'**
  String get sharedTripsEmptyBody;

  /// No description provided for @analyticsAllTrips.
  ///
  /// In en, this message translates to:
  /// **'All trips'**
  String get analyticsAllTrips;

  /// No description provided for @analyticsByTrip.
  ///
  /// In en, this message translates to:
  /// **'By trip'**
  String get analyticsByTrip;

  /// No description provided for @analyticsYourSpending.
  ///
  /// In en, this message translates to:
  /// **'Your spending'**
  String get analyticsYourSpending;

  /// No description provided for @analyticsActiveArchived.
  ///
  /// In en, this message translates to:
  /// **'Active & archived trips'**
  String get analyticsActiveArchived;

  /// No description provided for @analyticsTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get analyticsTrips;

  /// No description provided for @analyticsAveragePerTrip.
  ///
  /// In en, this message translates to:
  /// **'Average per trip'**
  String get analyticsAveragePerTrip;

  /// No description provided for @analyticsPaidByMember.
  ///
  /// In en, this message translates to:
  /// **'Paid by member'**
  String get analyticsPaidByMember;

  /// No description provided for @analyticsYouPaid.
  ///
  /// In en, this message translates to:
  /// **'You paid'**
  String get analyticsYouPaid;

  /// No description provided for @analyticsYouGetBack.
  ///
  /// In en, this message translates to:
  /// **'You get back'**
  String get analyticsYouGetBack;

  /// No description provided for @analyticsYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get analyticsYouOwe;

  /// No description provided for @analyticsPaidForOthers.
  ///
  /// In en, this message translates to:
  /// **'Paid for others'**
  String get analyticsPaidForOthers;

  /// No description provided for @analyticsOthersPaidForYou.
  ///
  /// In en, this message translates to:
  /// **'Others paid for you'**
  String get analyticsOthersPaidForYou;

  /// No description provided for @analyticsParticipants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get analyticsParticipants;

  /// No description provided for @analyticsYourCategories.
  ///
  /// In en, this message translates to:
  /// **'Your spending by category'**
  String get analyticsYourCategories;

  /// No description provided for @analyticsTripTotalByCategory.
  ///
  /// In en, this message translates to:
  /// **'Trip total by category'**
  String get analyticsTripTotalByCategory;

  /// No description provided for @analyticsLargestShares.
  ///
  /// In en, this message translates to:
  /// **'Your largest shares'**
  String get analyticsLargestShares;

  /// No description provided for @analyticsLargestExpenses.
  ///
  /// In en, this message translates to:
  /// **'Largest expenses'**
  String get analyticsLargestExpenses;

  /// No description provided for @analyticsSpendingByTrip.
  ///
  /// In en, this message translates to:
  /// **'Your spending by trip'**
  String get analyticsSpendingByTrip;

  /// No description provided for @analyticsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No spending yet'**
  String get analyticsEmptyTitle;

  /// No description provided for @analyticsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your spending will appear here when you add expenses to a trip.'**
  String get analyticsEmptyBody;

  /// No description provided for @analyticsPeriodEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'There are no expenses for this view. Try another trip or period.'**
  String get analyticsPeriodEmptyBody;

  /// No description provided for @analyticsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the complete spending report. Please try again.'**
  String get analyticsLoadFailed;

  /// No description provided for @analyticsLastLoaded.
  ///
  /// In en, this message translates to:
  /// **'Showing the last successfully loaded report.'**
  String get analyticsLastLoaded;

  /// No description provided for @analyticsExpenseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} expense} other{{count} expenses}}'**
  String analyticsExpenseCount(int count);

  /// No description provided for @tripOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip options'**
  String get tripOptionsTitle;

  /// No description provided for @editTripAction.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get editTripAction;

  /// No description provided for @deleteTripAction.
  ///
  /// In en, this message translates to:
  /// **'Delete trip'**
  String get deleteTripAction;

  /// No description provided for @inviteTripMembersAction.
  ///
  /// In en, this message translates to:
  /// **'Invite members'**
  String get inviteTripMembersAction;

  /// No description provided for @tripCoverPhoto.
  ///
  /// In en, this message translates to:
  /// **'Cover photo'**
  String get tripCoverPhoto;

  /// No description provided for @tripInviteLaterHint.
  ///
  /// In en, this message translates to:
  /// **'You can invite people after creating the trip.'**
  String get tripInviteLaterHint;

  /// No description provided for @inviteClipboardFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not access the clipboard. Try again.'**
  String get inviteClipboardFailed;

  /// No description provided for @friendInviteToTrip.
  ///
  /// In en, this message translates to:
  /// **'Invite to trip'**
  String get friendInviteToTrip;

  /// No description provided for @friendChooseTrip.
  ///
  /// In en, this message translates to:
  /// **'Choose a trip'**
  String get friendChooseTrip;

  /// No description provided for @friendNoInvitableTrips.
  ///
  /// In en, this message translates to:
  /// **'No available trips. You can invite friends to active group trips you manage, unless they are already members or have a pending invitation.'**
  String get friendNoInvitableTrips;

  /// No description provided for @friendTripInviteSent.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent.'**
  String get friendTripInviteSent;

  /// No description provided for @friendTripUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This trip is no longer available for this action. Refresh and try again.'**
  String get friendTripUnavailable;

  /// No description provided for @friendTripActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete this action. Try again.'**
  String get friendTripActionFailed;

  /// No description provided for @profileContactDescription.
  ///
  /// In en, this message translates to:
  /// **'Have a problem, a suggestion or a question about Splyto? Email us — we’d be happy to help.'**
  String get profileContactDescription;

  /// No description provided for @profileContactEmailAction.
  ///
  /// In en, this message translates to:
  /// **'Write an email'**
  String get profileContactEmailAction;

  /// No description provided for @profileContactEmailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open an email app. Copy the address and write to us from your email app.'**
  String get profileContactEmailUnavailable;

  /// No description provided for @profilePrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get profilePrivacyPolicy;

  /// No description provided for @privacyLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the privacy policy. Please try again.'**
  String get privacyLoadFailed;

  /// No description provided for @addReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Add receipt'**
  String get addReceiptAction;

  /// No description provided for @receiptPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the receipt. Please try again.'**
  String get receiptPickFailed;

  /// No description provided for @receiptPdfUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not open this PDF. It may be damaged or protected with a password.'**
  String get receiptPdfUnreadable;

  /// No description provided for @receiptPdfTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This PDF is too large. Choose a file under 20 MB.'**
  String get receiptPdfTooLarge;

  /// No description provided for @receiptPdfPagesAdded.
  ///
  /// In en, this message translates to:
  /// **'Pages added from the PDF: {added} of {total}.'**
  String receiptPdfPagesAdded(int added, int total);

  /// No description provided for @appUpdateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Splyto'**
  String get appUpdateRequiredTitle;

  /// No description provided for @appUpdateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of Splyto is no longer supported. Update the app to keep using it. Your trips and expenses are safe.'**
  String get appUpdateRequiredBody;

  /// No description provided for @appUpdateRecommendedBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Splyto is available.'**
  String get appUpdateRecommendedBody;

  /// No description provided for @appUpdateRecommendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get appUpdateRecommendedTitle;

  /// No description provided for @appUpdateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get appUpdateAction;

  /// No description provided for @appUpdateLaterAction.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get appUpdateLaterAction;

  /// No description provided for @receiptPhotoAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow camera or photo library access for Splyto in Settings, then try again.'**
  String get receiptPhotoAccessDenied;

  /// No description provided for @receiptPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt photo'**
  String get receiptPhotoLabel;

  /// No description provided for @replaceReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Replace receipt'**
  String get replaceReceiptAction;

  /// No description provided for @removeReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Remove receipt'**
  String get removeReceiptAction;

  /// No description provided for @restoreReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Restore previous receipt'**
  String get restoreReceiptAction;

  /// No description provided for @expenseSplitBetween.
  ///
  /// In en, this message translates to:
  /// **'Split between'**
  String get expenseSplitBetween;

  /// No description provided for @expenseEditParticipants.
  ///
  /// In en, this message translates to:
  /// **'Choose participants'**
  String get expenseEditParticipants;

  /// No description provided for @expenseCustomSplit.
  ///
  /// In en, this message translates to:
  /// **'Custom split'**
  String get expenseCustomSplit;

  /// No description provided for @expenseAdjustmentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Adjustments'**
  String get expenseAdjustmentsLabel;

  /// No description provided for @expenseAdjustmentFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'+ or −'**
  String get expenseAdjustmentFieldLabel;

  /// No description provided for @expenseAdjustmentsHint.
  ///
  /// In en, this message translates to:
  /// **'Add or subtract for each person. The rest is split equally.'**
  String get expenseAdjustmentsHint;

  /// No description provided for @expenseAdjustmentsMustFit.
  ///
  /// In en, this message translates to:
  /// **'Adjustments can\'t exceed the total, and nobody can owe less than zero.'**
  String get expenseAdjustmentsMustFit;

  /// No description provided for @expenseItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get expenseItemsLabel;

  /// No description provided for @expenseAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get expenseAddItem;

  /// No description provided for @expenseRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get expenseRemoveItem;

  /// No description provided for @expenseItemName.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get expenseItemName;

  /// No description provided for @expenseItemExtra.
  ///
  /// In en, this message translates to:
  /// **'Tax or tip'**
  String get expenseItemExtra;

  /// No description provided for @expenseItemExtraHint.
  ///
  /// In en, this message translates to:
  /// **'Shared in proportion to each person\'s items.'**
  String get expenseItemExtraHint;

  /// No description provided for @expenseItemsPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get expenseItemsPeople;

  /// No description provided for @expenseItemsEntered.
  ///
  /// In en, this message translates to:
  /// **'Entered from the receipt'**
  String get expenseItemsEntered;

  /// No description provided for @expenseItemsEnteredOf.
  ///
  /// In en, this message translates to:
  /// **'{entered} of {total}'**
  String expenseItemsEnteredOf(String entered, String total);

  /// No description provided for @expenseItemList.
  ///
  /// In en, this message translates to:
  /// **'Item list'**
  String get expenseItemList;

  /// No description provided for @expenseItemEach.
  ///
  /// In en, this message translates to:
  /// **'{price} each'**
  String expenseItemEach(String price);

  /// No description provided for @expenseItemPriceEach.
  ///
  /// In en, this message translates to:
  /// **'Price each'**
  String get expenseItemPriceEach;

  /// No description provided for @expenseItemQty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get expenseItemQty;

  /// No description provided for @expenseNextItem.
  ///
  /// In en, this message translates to:
  /// **'Next item'**
  String get expenseNextItem;

  /// No description provided for @expenseItemsCheck.
  ///
  /// In en, this message translates to:
  /// **'Items {items} + tax or tip {extra} = {total}'**
  String expenseItemsCheck(String items, String extra, String total);

  /// No description provided for @expenseItemsMissing.
  ///
  /// In en, this message translates to:
  /// **'{amount} is missing from the receipt total'**
  String expenseItemsMissing(String amount);

  /// No description provided for @expenseItemsOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} more than the receipt total'**
  String expenseItemsOver(String amount);

  /// No description provided for @expenseItemsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} left} other{{count} left}}'**
  String expenseItemsLeft(int count);

  /// No description provided for @expenseItemsOfQty.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String expenseItemsOfQty(int count, int total);

  /// No description provided for @expenseItemsSharedWith.
  ///
  /// In en, this message translates to:
  /// **'Shared with {names}'**
  String expenseItemsSharedWith(String names);

  /// No description provided for @expenseItemsNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned yet'**
  String get expenseItemsNotAssigned;

  /// No description provided for @expenseItemsNextPerson.
  ///
  /// In en, this message translates to:
  /// **'Next person'**
  String get expenseItemsNextPerson;

  /// No description provided for @expenseItemsAllAssigned.
  ///
  /// In en, this message translates to:
  /// **'All items assigned · {total}'**
  String expenseItemsAllAssigned(String total);

  /// No description provided for @expenseItemsExtraShort.
  ///
  /// In en, this message translates to:
  /// **'In proportion to items'**
  String get expenseItemsExtraShort;

  /// No description provided for @expenseItemShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get expenseItemShared;

  /// No description provided for @expenseItemsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Each item needs a name, an amount and at least one person.'**
  String get expenseItemsInvalid;

  /// No description provided for @expenseItemsTotal.
  ///
  /// In en, this message translates to:
  /// **'Total from items: {total}'**
  String expenseItemsTotal(String total);

  /// No description provided for @expenseItemsMustMatchTotal.
  ///
  /// In en, this message translates to:
  /// **'Items must add up to {total}.'**
  String expenseItemsMustMatchTotal(String total);

  /// No description provided for @tripGuestAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add person without the app'**
  String get tripGuestAddAction;

  /// No description provided for @tripGuestNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get tripGuestNameLabel;

  /// No description provided for @tripGuestAddHint.
  ///
  /// In en, this message translates to:
  /// **'They don\'t need the app. You enter what they paid and mark their payments.'**
  String get tripGuestAddHint;

  /// No description provided for @tripGuestBadge.
  ///
  /// In en, this message translates to:
  /// **'Without the app'**
  String get tripGuestBadge;

  /// No description provided for @tripGuestRenameAction.
  ///
  /// In en, this message translates to:
  /// **'Change name'**
  String get tripGuestRenameAction;

  /// No description provided for @tripGuestAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} added'**
  String tripGuestAdded(String name);

  /// No description provided for @expenseSplitAllocated.
  ///
  /// In en, this message translates to:
  /// **'All {amount} allocated'**
  String expenseSplitAllocated(String amount);

  /// No description provided for @expenseSplitRemaining.
  ///
  /// In en, this message translates to:
  /// **'{amount} left to split'**
  String expenseSplitRemaining(String amount);

  /// No description provided for @expenseSplitOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} over the total'**
  String expenseSplitOver(String amount);

  /// No description provided for @profilePaymentSharingTitle.
  ///
  /// In en, this message translates to:
  /// **'Share payment methods with my trips'**
  String get profilePaymentSharingTitle;

  /// No description provided for @profilePaymentSharingDescription.
  ///
  /// In en, this message translates to:
  /// **'Allow accepted members of trips I create or join to see my payment methods. This applies to current and future trips. Turn it off at any time to stop new access.'**
  String get profilePaymentSharingDescription;

  /// No description provided for @memberPaymentDetailsNotShared.
  ///
  /// In en, this message translates to:
  /// **'Payment methods are not shared or are currently unavailable.'**
  String get memberPaymentDetailsNotShared;

  /// No description provided for @homeTripInvitations.
  ///
  /// In en, this message translates to:
  /// **'Trip invitations'**
  String get homeTripInvitations;

  /// No description provided for @homeNoTripInvitations.
  ///
  /// In en, this message translates to:
  /// **'No pending trip invitations'**
  String get homeNoTripInvitations;

  /// No description provided for @homeInvitationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load invitations. Please try again.'**
  String get homeInvitationsLoadFailed;

  /// No description provided for @homeInvitationResponseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not respond to the invitation. Please try again.'**
  String get homeInvitationResponseFailed;

  /// No description provided for @homeTripShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not share the trip. Please try again.'**
  String get homeTripShareFailed;

  /// No description provided for @settleStillToReceive.
  ///
  /// In en, this message translates to:
  /// **'Still to receive'**
  String get settleStillToReceive;

  /// No description provided for @settleStillToPay.
  ///
  /// In en, this message translates to:
  /// **'Still to pay'**
  String get settleStillToPay;

  /// No description provided for @settleEstimateCaption.
  ///
  /// In en, this message translates to:
  /// **'Estimate based on current expenses. Amounts may change until the trip ends.'**
  String get settleEstimateCaption;

  /// No description provided for @settleOutstandingCaption.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment or confirmation.'**
  String get settleOutstandingCaption;

  /// No description provided for @settleWaitingForYou.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to mark ready.'**
  String get settleWaitingForYou;

  /// No description provided for @settleWhoPaysWhom.
  ///
  /// In en, this message translates to:
  /// **'Who pays whom'**
  String get settleWhoPaysWhom;

  /// No description provided for @settlePreviewCaption.
  ///
  /// In en, this message translates to:
  /// **'Preview · finalised when the trip ends'**
  String get settlePreviewCaption;

  /// No description provided for @settleOpenPaymentCaption.
  ///
  /// In en, this message translates to:
  /// **'Open a payment to view details and available actions.'**
  String get settleOpenPaymentCaption;

  /// Step 1 of 3 in the settle-up progress bar: every member has marked themselves ready. Shown as "1 · Ready". Not a loan or a status of money.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get settleStepReady;

  /// No description provided for @settleStepTripEnds.
  ///
  /// In en, this message translates to:
  /// **'Trip ends'**
  String get settleStepTripEnds;

  /// No description provided for @settleStepPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get settleStepPay;

  /// No description provided for @settleEstimateBadge.
  ///
  /// In en, this message translates to:
  /// **'estimate'**
  String get settleEstimateBadge;

  /// No description provided for @settleAddedAllMyExpenses.
  ///
  /// In en, this message translates to:
  /// **'I added all my expenses'**
  String get settleAddedAllMyExpenses;

  /// No description provided for @settleToYou.
  ///
  /// In en, this message translates to:
  /// **'To you'**
  String get settleToYou;

  /// No description provided for @settleYouPaySection.
  ///
  /// In en, this message translates to:
  /// **'You pay'**
  String get settleYouPaySection;

  /// No description provided for @settleBetweenOthers.
  ///
  /// In en, this message translates to:
  /// **'Between others'**
  String get settleBetweenOthers;

  /// No description provided for @settlePaysYou.
  ///
  /// In en, this message translates to:
  /// **'pays you'**
  String get settlePaysYou;

  /// No description provided for @settleYouPayRow.
  ///
  /// In en, this message translates to:
  /// **'you pay'**
  String get settleYouPayRow;

  /// Short chip button on a settle-up row: ask the other member to pay you (sends a payment request). A noun or verb is fine; not "invite".
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get settleRequestShort;

  /// No description provided for @settleRecordShort.
  ///
  /// In en, this message translates to:
  /// **'I paid'**
  String get settleRecordShort;

  /// No description provided for @memberHistoryPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get memberHistoryPayment;

  /// No description provided for @memberHistoryShare.
  ///
  /// In en, this message translates to:
  /// **'share'**
  String get memberHistoryShare;

  /// No description provided for @memberHistorySent.
  ///
  /// In en, this message translates to:
  /// **'sent'**
  String get memberHistorySent;

  /// No description provided for @memberHistoryReceived.
  ///
  /// In en, this message translates to:
  /// **'received'**
  String get memberHistoryReceived;

  /// No description provided for @memberPaymentsSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get memberPaymentsSent;

  /// No description provided for @memberPaymentsReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get memberPaymentsReceived;

  /// Short label on a button that opens the attached receipt photo. A noun (the paper receipt), not "received".
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get expenseReceiptChip;

  /// No description provided for @expenseTypeRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get expenseTypeRestaurant;

  /// No description provided for @expenseTypeCafe.
  ///
  /// In en, this message translates to:
  /// **'Café'**
  String get expenseTypeCafe;

  /// No description provided for @expenseTypeBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get expenseTypeBar;

  /// No description provided for @expenseTypeFastFood.
  ///
  /// In en, this message translates to:
  /// **'Fast food'**
  String get expenseTypeFastFood;

  /// No description provided for @expenseTypeSnacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get expenseTypeSnacks;

  /// No description provided for @expenseTypeTaxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get expenseTypeTaxi;

  /// No description provided for @expenseTypeFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get expenseTypeFlight;

  /// No description provided for @expenseTypeTrain.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get expenseTypeTrain;

  /// No description provided for @expenseTypeBus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get expenseTypeBus;

  /// No description provided for @expenseTypeCarRental.
  ///
  /// In en, this message translates to:
  /// **'Car rental'**
  String get expenseTypeCarRental;

  /// No description provided for @expenseTypeFerry.
  ///
  /// In en, this message translates to:
  /// **'Ferry'**
  String get expenseTypeFerry;

  /// No description provided for @expenseTypePublicTransport.
  ///
  /// In en, this message translates to:
  /// **'Public transport'**
  String get expenseTypePublicTransport;

  /// No description provided for @expenseTypeButton.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get expenseTypeButton;

  /// No description provided for @expenseTypeTitleFood.
  ///
  /// In en, this message translates to:
  /// **'Type of food'**
  String get expenseTypeTitleFood;

  /// No description provided for @expenseTypeTitleTransport.
  ///
  /// In en, this message translates to:
  /// **'Type of transport'**
  String get expenseTypeTitleTransport;

  /// No description provided for @expenseTypeOptional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get expenseTypeOptional;

  /// Option in the food type picker meaning "food, without a more specific type".
  ///
  /// In en, this message translates to:
  /// **'Just food'**
  String get expenseTypeNoneFood;

  /// No description provided for @expenseTypeNoneTransport.
  ///
  /// In en, this message translates to:
  /// **'Just transport'**
  String get expenseTypeNoneTransport;

  /// No description provided for @expenseTypeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom type…'**
  String get expenseTypeCustom;

  /// No description provided for @expenseTypeCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Your type'**
  String get expenseTypeCustomHint;

  /// No description provided for @expenseTypeHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get expenseTypeHotel;

  /// No description provided for @expenseTypeHostel.
  ///
  /// In en, this message translates to:
  /// **'Hostel'**
  String get expenseTypeHostel;

  /// No description provided for @expenseTypeApartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get expenseTypeApartment;

  /// No description provided for @expenseTypeCamping.
  ///
  /// In en, this message translates to:
  /// **'Camping'**
  String get expenseTypeCamping;

  /// No description provided for @expenseTypeTitleAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Type of stay'**
  String get expenseTypeTitleAccommodation;

  /// No description provided for @expenseTypeTitleActivities.
  ///
  /// In en, this message translates to:
  /// **'Type of activity'**
  String get expenseTypeTitleActivities;

  /// No description provided for @expenseTypeTitleShopping.
  ///
  /// In en, this message translates to:
  /// **'Type of shopping'**
  String get expenseTypeTitleShopping;

  /// No description provided for @expenseTypeNoneAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Just accommodation'**
  String get expenseTypeNoneAccommodation;

  /// No description provided for @expenseTypeNoneActivities.
  ///
  /// In en, this message translates to:
  /// **'Just activity'**
  String get expenseTypeNoneActivities;

  /// No description provided for @expenseTypeNoneShopping.
  ///
  /// In en, this message translates to:
  /// **'Just shopping'**
  String get expenseTypeNoneShopping;

  /// No description provided for @memberHistoryPaid.
  ///
  /// In en, this message translates to:
  /// **'paid {amount}'**
  String memberHistoryPaid(String amount);

  /// No description provided for @tripBudgetEnable.
  ///
  /// In en, this message translates to:
  /// **'Set a budget'**
  String get tripBudgetEnable;

  /// No description provided for @tripBudgetSoloHint.
  ///
  /// In en, this message translates to:
  /// **'Optional spending target for this trip.'**
  String get tripBudgetSoloHint;

  /// No description provided for @tripBudgetGroupHint.
  ///
  /// In en, this message translates to:
  /// **'One shared budget for the whole group.'**
  String get tripBudgetGroupHint;

  /// No description provided for @tripBudgetAmount.
  ///
  /// In en, this message translates to:
  /// **'Budget amount'**
  String get tripBudgetAmount;

  /// No description provided for @tripBudgetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount from 0.01 to 999999999.99, with up to two decimal places.'**
  String get tripBudgetInvalid;

  /// No description provided for @tripBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip budget'**
  String get tripBudgetTitle;

  /// No description provided for @tripBudgetGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Group budget'**
  String get tripBudgetGroupTitle;

  /// No description provided for @tripBudgetRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get tripBudgetRemaining;

  /// No description provided for @tripBudgetOver.
  ///
  /// In en, this message translates to:
  /// **'Over budget'**
  String get tripBudgetOver;

  /// No description provided for @tripBudgetSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get tripBudgetSpent;

  /// No description provided for @tripBudgetLimit.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get tripBudgetLimit;

  /// No description provided for @travelMapTitle.
  ///
  /// In en, this message translates to:
  /// **'My travel map'**
  String get travelMapTitle;

  /// No description provided for @travelMapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visited places, just for you.'**
  String get travelMapSubtitle;

  /// No description provided for @travelMapHere.
  ///
  /// In en, this message translates to:
  /// **'I’ve been here'**
  String get travelMapHere;

  /// No description provided for @travelMapAdd.
  ///
  /// In en, this message translates to:
  /// **'Add place'**
  String get travelMapAdd;

  /// No description provided for @travelMapSearch.
  ///
  /// In en, this message translates to:
  /// **'Search city and country'**
  String get travelMapSearch;

  /// No description provided for @travelMapSearchAction.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get travelMapSearchAction;

  /// No description provided for @travelMapSearchHint.
  ///
  /// In en, this message translates to:
  /// **'For example, Lisbon, Portugal'**
  String get travelMapSearchHint;

  /// No description provided for @travelMapEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your next memory starts here'**
  String get travelMapEmpty;

  /// No description provided for @travelMapEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a city you have visited, or check in where you are now.'**
  String get travelMapEmptyBody;

  /// No description provided for @travelMapConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save this visit?'**
  String get travelMapConfirm;

  /// No description provided for @travelMapConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Check the city and date before saving it to your private map.'**
  String get travelMapConfirmBody;

  /// No description provided for @travelMapDate.
  ///
  /// In en, this message translates to:
  /// **'Visit date'**
  String get travelMapDate;

  /// No description provided for @travelMapSave.
  ///
  /// In en, this message translates to:
  /// **'Save to my map'**
  String get travelMapSave;

  /// No description provided for @travelMapCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get travelMapCancel;

  /// No description provided for @travelMapClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get travelMapClose;

  /// No description provided for @travelMapNoResults.
  ///
  /// In en, this message translates to:
  /// **'No city found. Try adding the country to your search.'**
  String get travelMapNoResults;

  /// No description provided for @travelMapLookupError.
  ///
  /// In en, this message translates to:
  /// **'Could not find the city. Check your connection or add a place manually.'**
  String get travelMapLookupError;

  /// No description provided for @travelMapDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access is off. You can still add a city manually.'**
  String get travelMapDenied;

  /// No description provided for @travelMapDisabled.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services, or add a city manually.'**
  String get travelMapDisabled;

  /// No description provided for @travelMapError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your travel map. Please try again.'**
  String get travelMapError;

  /// No description provided for @travelMapSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the visit. Please try again.'**
  String get travelMapSaveError;

  /// No description provided for @travelMapUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Travel map needs a server update.'**
  String get travelMapUnavailable;

  /// No description provided for @travelMapOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline · showing saved places'**
  String get travelMapOffline;

  /// No description provided for @travelMapRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get travelMapRetry;

  /// No description provided for @travelMapDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove visit'**
  String get travelMapDelete;

  /// No description provided for @travelMapDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this visit from your private map?'**
  String get travelMapDeleteConfirm;

  /// No description provided for @travelMapFit.
  ///
  /// In en, this message translates to:
  /// **'Show all places'**
  String get travelMapFit;

  /// No description provided for @travelMapSaved.
  ///
  /// In en, this message translates to:
  /// **'Visit saved'**
  String get travelMapSaved;

  /// No description provided for @travelMapVisited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get travelMapVisited;

  /// No description provided for @travelMapLimit.
  ///
  /// In en, this message translates to:
  /// **'Your map has reached 1,000 visits. Remove an old visit before adding another.'**
  String get travelMapLimit;

  /// No description provided for @travelMapCounts.
  ///
  /// In en, this message translates to:
  /// **'{countries, plural, one{1 country} other{{countries} countries}} · {cities, plural, one{1 city} other{{cities} cities}}'**
  String travelMapCounts(int countries, int cities);

  /// No description provided for @travelMapVisits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 visit} other{{count} visits}}'**
  String travelMapVisits(int count);

  /// No description provided for @travelTripDestinations.
  ///
  /// In en, this message translates to:
  /// **'Destinations (optional)'**
  String get travelTripDestinations;

  /// No description provided for @travelAddDestination.
  ///
  /// In en, this message translates to:
  /// **'Add destination'**
  String get travelAddDestination;

  /// No description provided for @travelRemoveDestination.
  ///
  /// In en, this message translates to:
  /// **'Remove destination'**
  String get travelRemoveDestination;

  /// No description provided for @travelFromTrip.
  ///
  /// In en, this message translates to:
  /// **'From a trip'**
  String get travelFromTrip;

  /// No description provided for @travelChooseTrip.
  ///
  /// In en, this message translates to:
  /// **'Choose a trip'**
  String get travelChooseTrip;

  /// No description provided for @travelNoTrips.
  ///
  /// In en, this message translates to:
  /// **'No trips available yet. You can add a place manually.'**
  String get travelNoTrips;

  /// No description provided for @travelAddToMap.
  ///
  /// In en, this message translates to:
  /// **'Add to my map'**
  String get travelAddToMap;

  /// No description provided for @travelTripConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save only places you actually visited. This adds a private memory to your map.'**
  String get travelTripConfirm;

  /// No description provided for @travelVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get travelVisitTitle;

  /// No description provided for @travelAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get travelAddPhoto;

  /// No description provided for @travelChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get travelChangePhoto;

  /// No description provided for @travelRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get travelRemovePhoto;

  /// No description provided for @travelPhotoError.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare this photo. Please choose another.'**
  String get travelPhotoError;

  /// No description provided for @travelEditVisit.
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get travelEditVisit;

  /// No description provided for @travelOpenTrip.
  ///
  /// In en, this message translates to:
  /// **'Open trip'**
  String get travelOpenTrip;

  /// No description provided for @travelPreviousVisit.
  ///
  /// In en, this message translates to:
  /// **'Previous visit'**
  String get travelPreviousVisit;

  /// No description provided for @travelNextVisit.
  ///
  /// In en, this message translates to:
  /// **'Next visit'**
  String get travelNextVisit;

  /// No description provided for @travelDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This visit is already on your map.'**
  String get travelDuplicate;

  /// No description provided for @liveMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Live map'**
  String get liveMapTitle;

  /// No description provided for @liveShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share my location'**
  String get liveShareTitle;

  /// No description provided for @liveShareShort.
  ///
  /// In en, this message translates to:
  /// **'Your trip members see where you are. Stop anytime.'**
  String get liveShareShort;

  /// No description provided for @liveVisibleTo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Visible to 1 member of {trip}} other{Visible to {count} members of {trip}}}'**
  String liveVisibleTo(int count, String trip);

  /// No description provided for @liveForHowLong.
  ///
  /// In en, this message translates to:
  /// **'For how long'**
  String get liveForHowLong;

  /// No description provided for @liveSharingUntil.
  ///
  /// In en, this message translates to:
  /// **'Sharing until {time}, then it stops on its own.'**
  String liveSharingUntil(String time);

  /// No description provided for @liveStart.
  ///
  /// In en, this message translates to:
  /// **'Start sharing'**
  String get liveStart;

  /// No description provided for @liveStop.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get liveStop;

  /// No description provided for @liveNotification.
  ///
  /// In en, this message translates to:
  /// **'Your location is being shared with your trip. Open Splyto to stop sharing.'**
  String get liveNotification;

  /// No description provided for @livePermissionError.
  ///
  /// In en, this message translates to:
  /// **'Enable location access in your phone settings to share your location.'**
  String get livePermissionError;

  /// No description provided for @liveStartError.
  ///
  /// In en, this message translates to:
  /// **'Could not start sharing. Check location access, internet and your phone’s date and time.'**
  String get liveStartError;

  /// No description provided for @liveStopPending.
  ///
  /// In en, this message translates to:
  /// **'Updates stopped. Waiting for internet to remove your last location; it disappears from the map within 2 minutes without updates.'**
  String get liveStopPending;

  /// No description provided for @liveSharing.
  ///
  /// In en, this message translates to:
  /// **'sharing'**
  String get liveSharing;

  /// No description provided for @liveUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This live map is unavailable. Return to the trip and refresh.'**
  String get liveUnavailable;

  /// No description provided for @liveMapLoadError.
  ///
  /// In en, this message translates to:
  /// **'The map could not load. Check your connection and reopen the map.'**
  String get liveMapLoadError;

  /// No description provided for @liveLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh locations. Only recent updates are shown.'**
  String get liveLoadError;

  /// No description provided for @liveFit.
  ///
  /// In en, this message translates to:
  /// **'Show everyone'**
  String get liveFit;

  /// No description provided for @liveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody is sharing a recent location yet.'**
  String get liveEmpty;

  /// No description provided for @liveRecent.
  ///
  /// In en, this message translates to:
  /// **'Just updated'**
  String get liveRecent;

  /// No description provided for @liveLastKnown.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get liveLastKnown;

  /// No description provided for @liveAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get liveAccuracy;

  /// No description provided for @liveUntil.
  ///
  /// In en, this message translates to:
  /// **'Sharing until'**
  String get liveUntil;

  /// No description provided for @liveOtherSession.
  ///
  /// In en, this message translates to:
  /// **'Started in another session. You can stop it here.'**
  String get liveOtherSession;

  /// No description provided for @liveUpdatesPaused.
  ///
  /// In en, this message translates to:
  /// **'Updates paused. Check location access and internet.'**
  String get liveUpdatesPaused;

  /// No description provided for @livePrivateUntilShared.
  ///
  /// In en, this message translates to:
  /// **'Your location stays private until you choose to share it.'**
  String get livePrivateUntilShared;

  /// No description provided for @activityEventExpenseCreated.
  ///
  /// In en, this message translates to:
  /// **'added an expense'**
  String get activityEventExpenseCreated;

  /// No description provided for @activityEventExpenseUpdated.
  ///
  /// In en, this message translates to:
  /// **'updated an expense'**
  String get activityEventExpenseUpdated;

  /// No description provided for @activityEventExpenseDeleted.
  ///
  /// In en, this message translates to:
  /// **'deleted an expense'**
  String get activityEventExpenseDeleted;

  /// No description provided for @activityEventExpenseCommentAdded.
  ///
  /// In en, this message translates to:
  /// **'commented on an expense'**
  String get activityEventExpenseCommentAdded;

  /// No description provided for @activityEventTripCreated.
  ///
  /// In en, this message translates to:
  /// **'created the trip'**
  String get activityEventTripCreated;

  /// No description provided for @activityEventTripUpdated.
  ///
  /// In en, this message translates to:
  /// **'updated trip details'**
  String get activityEventTripUpdated;

  /// No description provided for @activityEventTripRenamed.
  ///
  /// In en, this message translates to:
  /// **'renamed the trip'**
  String get activityEventTripRenamed;

  /// No description provided for @activityEventTripCurrencyChanged.
  ///
  /// In en, this message translates to:
  /// **'changed the trip currency'**
  String get activityEventTripCurrencyChanged;

  /// No description provided for @activityEventTripPhotoChanged.
  ///
  /// In en, this message translates to:
  /// **'changed the trip photo'**
  String get activityEventTripPhotoChanged;

  /// No description provided for @activityEventTripBudgetChanged.
  ///
  /// In en, this message translates to:
  /// **'changed the trip budget'**
  String get activityEventTripBudgetChanged;

  /// No description provided for @activityEventTripDestinationsChanged.
  ///
  /// In en, this message translates to:
  /// **'changed the trip destinations'**
  String get activityEventTripDestinationsChanged;

  /// No description provided for @activityEventTripMembersAdded.
  ///
  /// In en, this message translates to:
  /// **'added members'**
  String get activityEventTripMembersAdded;

  /// No description provided for @activityEventTripMembersInvited.
  ///
  /// In en, this message translates to:
  /// **'sent invitations: {count}'**
  String activityEventTripMembersInvited(int count);

  /// No description provided for @activityEventTripMemberJoined.
  ///
  /// In en, this message translates to:
  /// **'joined the trip'**
  String get activityEventTripMemberJoined;

  /// No description provided for @activityEventTripInvitationDeclined.
  ///
  /// In en, this message translates to:
  /// **'declined the trip invitation'**
  String get activityEventTripInvitationDeclined;

  /// No description provided for @activityEventTripInvitationRevoked.
  ///
  /// In en, this message translates to:
  /// **'cancelled a trip invitation'**
  String get activityEventTripInvitationRevoked;

  /// No description provided for @activityEventTripMemberRemoved.
  ///
  /// In en, this message translates to:
  /// **'removed {name} from the trip'**
  String activityEventTripMemberRemoved(String name);

  /// No description provided for @activityEventTripMemberLeft.
  ///
  /// In en, this message translates to:
  /// **'left the trip'**
  String get activityEventTripMemberLeft;

  /// No description provided for @activityEventTripMemberRoleUpdated.
  ///
  /// In en, this message translates to:
  /// **'changed the role of {name} to {role}'**
  String activityEventTripMemberRoleUpdated(String name, String role);

  /// No description provided for @activityEventTripMemberReady.
  ///
  /// In en, this message translates to:
  /// **'marked ready to settle'**
  String get activityEventTripMemberReady;

  /// No description provided for @activityEventTripMemberNotReady.
  ///
  /// In en, this message translates to:
  /// **'marked not ready'**
  String get activityEventTripMemberNotReady;

  /// No description provided for @activityEventTripAllMembersReady.
  ///
  /// In en, this message translates to:
  /// **'All members are ready to settle'**
  String get activityEventTripAllMembersReady;

  /// No description provided for @activityEventTripFinished.
  ///
  /// In en, this message translates to:
  /// **'finished the trip'**
  String get activityEventTripFinished;

  /// No description provided for @activityEventTripSettled.
  ///
  /// In en, this message translates to:
  /// **'All transfers are confirmed, the trip is settled'**
  String get activityEventTripSettled;

  /// No description provided for @activityEventSettlementMarkedSent.
  ///
  /// In en, this message translates to:
  /// **'marked a transfer as sent'**
  String get activityEventSettlementMarkedSent;

  /// No description provided for @activityEventSettlementConfirmed.
  ///
  /// In en, this message translates to:
  /// **'confirmed a transfer'**
  String get activityEventSettlementConfirmed;

  /// No description provided for @activityEventSettlementSentCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled sent status'**
  String get activityEventSettlementSentCancelled;

  /// No description provided for @activityEventSettlementNotReceived.
  ///
  /// In en, this message translates to:
  /// **'marked a transfer as not received'**
  String get activityEventSettlementNotReceived;

  /// No description provided for @activityEventSettlementReminderSent.
  ///
  /// In en, this message translates to:
  /// **'sent a settlement reminder'**
  String get activityEventSettlementReminderSent;

  /// No description provided for @activityEventPaymentMarkedSent.
  ///
  /// In en, this message translates to:
  /// **'recorded a payment'**
  String get activityEventPaymentMarkedSent;

  /// No description provided for @activityEventPaymentRequested.
  ///
  /// In en, this message translates to:
  /// **'requested a payment'**
  String get activityEventPaymentRequested;

  /// No description provided for @activityEventPaymentRequestMarkedSent.
  ///
  /// In en, this message translates to:
  /// **'marked a requested payment as sent'**
  String get activityEventPaymentRequestMarkedSent;

  /// No description provided for @activityEventPaymentRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled a payment request'**
  String get activityEventPaymentRequestCancelled;

  /// No description provided for @activityEventPaymentRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'declined a payment request'**
  String get activityEventPaymentRequestDeclined;

  /// No description provided for @activityEventPaymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'confirmed a payment'**
  String get activityEventPaymentConfirmed;

  /// No description provided for @activityEventPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'cancelled a payment record'**
  String get activityEventPaymentCancelled;

  /// No description provided for @activityEventPaymentNotReceived.
  ///
  /// In en, this message translates to:
  /// **'marked a payment as not received'**
  String get activityEventPaymentNotReceived;

  /// No description provided for @activityEventUnknown.
  ///
  /// In en, this message translates to:
  /// **'made a change'**
  String get activityEventUnknown;

  /// No description provided for @privacyEnglishFallback.
  ///
  /// In en, this message translates to:
  /// **'The privacy policy is currently available in English.'**
  String get privacyEnglishFallback;

  /// No description provided for @activityRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get activityRoleAdmin;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'Confirm deletion by email. Once confirmed, it cannot be undone.'**
  String get accountDeleteIntro;

  /// No description provided for @accountDeleteConsequences.
  ///
  /// In en, this message translates to:
  /// **'Deletion is permanent. Your profile is anonymised and account access is removed. Shared trip and expense records are kept for other members.'**
  String get accountDeleteConsequences;

  /// No description provided for @accountDeleteReasonsTitle.
  ///
  /// In en, this message translates to:
  /// **'What could we have done better?'**
  String get accountDeleteReasonsTitle;

  /// No description provided for @accountDeleteReasonsHint.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get accountDeleteReasonsHint;

  /// No description provided for @accountDeleteReasonNotUsing.
  ///
  /// In en, this message translates to:
  /// **'I no longer need Splyto for my trips'**
  String get accountDeleteReasonNotUsing;

  /// No description provided for @accountDeleteReasonAnotherWay.
  ///
  /// In en, this message translates to:
  /// **'I manage shared expenses another way'**
  String get accountDeleteReasonAnotherWay;

  /// No description provided for @accountDeleteReasonComplicated.
  ///
  /// In en, this message translates to:
  /// **'It takes too much effort to get things done'**
  String get accountDeleteReasonComplicated;

  /// No description provided for @accountDeleteReasonTechnical.
  ///
  /// In en, this message translates to:
  /// **'I’ve run into bugs or technical problems'**
  String get accountDeleteReasonTechnical;

  /// No description provided for @accountDeleteReasonPrivacy.
  ///
  /// In en, this message translates to:
  /// **'I’d prefer to remove my account details'**
  String get accountDeleteReasonPrivacy;

  /// No description provided for @accountDeleteReasonOther.
  ///
  /// In en, this message translates to:
  /// **'I’m leaving for a different reason'**
  String get accountDeleteReasonOther;

  /// No description provided for @accountDeleteEmailStep.
  ///
  /// In en, this message translates to:
  /// **'The next step is confirmation by email.'**
  String get accountDeleteEmailStep;

  /// No description provided for @accountDeletePasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current Splyto password to request the confirmation email. Your account is still active.'**
  String get accountDeletePasswordHint;

  /// No description provided for @accountDeleteInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'One last step in your inbox'**
  String get accountDeleteInboxTitle;

  /// No description provided for @accountDeleteSentBody.
  ///
  /// In en, this message translates to:
  /// **'Confirmation link sent to {email}.'**
  String accountDeleteSentBody(String email);

  /// No description provided for @accountDeleteSentHint.
  ///
  /// In en, this message translates to:
  /// **'Your account stays active until you confirm deletion.'**
  String get accountDeleteSentHint;

  /// Screen-reader label while the confirmation email is being sent. A progress message, not a command.
  ///
  /// In en, this message translates to:
  /// **'Sending confirmation email'**
  String get accountDeleteSending;

  /// No description provided for @friendsShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get friendsShowMore;

  /// No description provided for @tripReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip report'**
  String get tripReportTitle;

  /// No description provided for @tripReportDetailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Detailed trip report'**
  String get tripReportDetailedTitle;

  /// No description provided for @tripReportDates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get tripReportDates;

  /// No description provided for @tripReportDestinations.
  ///
  /// In en, this message translates to:
  /// **'Destinations'**
  String get tripReportDestinations;

  /// No description provided for @tripReportTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get tripReportTotalSpent;

  /// No description provided for @tripReportExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get tripReportExpenses;

  /// No description provided for @tripReportYouPaid.
  ///
  /// In en, this message translates to:
  /// **'You paid'**
  String get tripReportYouPaid;

  /// No description provided for @tripReportYourShare.
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get tripReportYourShare;

  /// No description provided for @tripReportYourBalance.
  ///
  /// In en, this message translates to:
  /// **'Your balance'**
  String get tripReportYourBalance;

  /// No description provided for @tripReportYourSettlements.
  ///
  /// In en, this message translates to:
  /// **'Your settlements'**
  String get tripReportYourSettlements;

  /// No description provided for @tripReportYouPay.
  ///
  /// In en, this message translates to:
  /// **'You pay {arg1}'**
  String tripReportYouPay(Object arg1);

  /// No description provided for @tripReportPaysYou.
  ///
  /// In en, this message translates to:
  /// **'{arg1} pays you'**
  String tripReportPaysYou(Object arg1);

  /// No description provided for @tripReportStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get tripReportStatus;

  /// No description provided for @tripReportStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get tripReportStatusPending;

  /// No description provided for @tripReportStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get tripReportStatusSent;

  /// No description provided for @tripReportStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get tripReportStatusConfirmed;

  /// No description provided for @tripReportNoSettlements.
  ///
  /// In en, this message translates to:
  /// **'Nothing for you to settle.'**
  String get tripReportNoSettlements;

  /// No description provided for @tripReportByCategory.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get tripReportByCategory;

  /// No description provided for @tripReportCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get tripReportCategory;

  /// No description provided for @tripReportAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get tripReportAmount;

  /// No description provided for @tripReportMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get tripReportMembers;

  /// No description provided for @tripReportMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get tripReportMember;

  /// No description provided for @tripReportPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get tripReportPaid;

  /// No description provided for @tripReportShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get tripReportShare;

  /// No description provided for @tripReportBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get tripReportBalance;

  /// No description provided for @tripReportAllExpenses.
  ///
  /// In en, this message translates to:
  /// **'All expenses'**
  String get tripReportAllExpenses;

  /// No description provided for @tripReportDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get tripReportDate;

  /// No description provided for @tripReportDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tripReportDescription;

  /// No description provided for @tripReportPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by'**
  String get tripReportPaidBy;

  /// No description provided for @tripReportOriginalAmount.
  ///
  /// In en, this message translates to:
  /// **'Original amount'**
  String get tripReportOriginalAmount;

  /// No description provided for @tripReportCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get tripReportCurrency;

  /// No description provided for @tripReportRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get tripReportRate;

  /// No description provided for @tripReportPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get tripReportPayments;

  /// No description provided for @tripReportFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get tripReportFrom;

  /// No description provided for @tripReportTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get tripReportTo;

  /// No description provided for @tripReportFooter.
  ///
  /// In en, this message translates to:
  /// **'Created with Splyto'**
  String get tripReportFooter;

  /// No description provided for @tripReportEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Your trip report: {arg1}'**
  String tripReportEmailSubject(Object arg1);

  /// No description provided for @tripReportEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Your trip report is ready'**
  String get tripReportEmailTitle;

  /// No description provided for @tripReportEmailGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi {arg1},'**
  String tripReportEmailGreeting(Object arg1);

  /// No description provided for @tripReportEmailBody.
  ///
  /// In en, this message translates to:
  /// **'{arg1} has finished. Your report is attached as a PDF.'**
  String tripReportEmailBody(Object arg1);

  /// No description provided for @tripReportEmailOptOut.
  ///
  /// In en, this message translates to:
  /// **'You can turn these emails off in Profile, under Notifications.'**
  String get tripReportEmailOptOut;

  /// No description provided for @tripReportEmailSetting.
  ///
  /// In en, this message translates to:
  /// **'Trip report by email'**
  String get tripReportEmailSetting;

  /// No description provided for @tripReportEmailSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get a PDF summary when a trip finishes.'**
  String get tripReportEmailSettingSubtitle;

  /// No description provided for @tripExportAction.
  ///
  /// In en, this message translates to:
  /// **'Export trip details'**
  String get tripExportAction;

  /// No description provided for @tripExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Detailed PDF'**
  String get tripExportPdf;

  /// No description provided for @tripExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet (CSV)'**
  String get tripExportCsv;

  /// No description provided for @tripExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the export. Try again.'**
  String get tripExportFailed;

  /// No description provided for @yearSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your year in travel'**
  String get yearSummaryTitle;

  /// No description provided for @yearSummarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your trips, places and spending for the year.'**
  String get yearSummarySubtitle;

  /// No description provided for @yearSummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No finished trips in {arg1}.'**
  String yearSummaryEmpty(Object arg1);

  /// No description provided for @yearSummaryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your year in travel.'**
  String get yearSummaryLoadFailed;

  /// No description provided for @yearSummarySpending.
  ///
  /// In en, this message translates to:
  /// **'Your spending'**
  String get yearSummarySpending;

  /// No description provided for @yearSummaryBiggestTrip.
  ///
  /// In en, this message translates to:
  /// **'Biggest trip'**
  String get yearSummaryBiggestTrip;

  /// No description provided for @yearSummaryTopCategory.
  ///
  /// In en, this message translates to:
  /// **'Top category'**
  String get yearSummaryTopCategory;

  /// No description provided for @yearSummaryTopCompanion.
  ///
  /// In en, this message translates to:
  /// **'Most trips with'**
  String get yearSummaryTopCompanion;

  /// No description provided for @yearSummaryPartial.
  ///
  /// In en, this message translates to:
  /// **'Some amounts are missing because no exchange rate was available.'**
  String get yearSummaryPartial;

  /// No description provided for @yearSummaryShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the image.'**
  String get yearSummaryShareFailed;

  /// No description provided for @yearSummaryRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get yearSummaryRetry;

  /// No description provided for @yearSummaryBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {year} in travel'**
  String yearSummaryBannerTitle(String year);

  /// No description provided for @yearSummaryBannerBody.
  ///
  /// In en, this message translates to:
  /// **'See your year and share it'**
  String get yearSummaryBannerBody;

  /// No description provided for @yearSummaryBannerNew.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get yearSummaryBannerNew;

  /// No description provided for @yearSummaryExpensesAdded.
  ///
  /// In en, this message translates to:
  /// **'Expenses added'**
  String get yearSummaryExpensesAdded;

  /// No description provided for @yearSummaryTripsLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{trip} other{trips}}'**
  String yearSummaryTripsLabel(int count);

  /// No description provided for @yearSummaryDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String yearSummaryDaysLabel(int count);

  /// No description provided for @yearSummaryCountriesLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{country} other{countries}}'**
  String yearSummaryCountriesLabel(int count);

  /// No description provided for @yearSummaryCitiesLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{city} other{cities}}'**
  String yearSummaryCitiesLabel(int count);

  /// No description provided for @yearSummaryHappyNewYear.
  ///
  /// In en, this message translates to:
  /// **'Happy New Year {year}'**
  String yearSummaryHappyNewYear(String year);

  /// No description provided for @yearSummaryShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share my year'**
  String get yearSummaryShareAction;

  /// No description provided for @notificationCommentAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'New comment on your expense'**
  String get notificationCommentAddedTitle;

  /// No description provided for @notificationCommentAddedBody.
  ///
  /// In en, this message translates to:
  /// **'{name} commented on \"{note}\".'**
  String notificationCommentAddedBody(Object name, Object note);

  /// No description provided for @notificationCommentAddedBodyGeneric.
  ///
  /// In en, this message translates to:
  /// **'{name} commented on your expense.'**
  String notificationCommentAddedBodyGeneric(Object name);

  /// No description provided for @profilePushCommentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Comments and mentions'**
  String get profilePushCommentsTitle;

  /// No description provided for @profilePushCommentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New comments on your expenses and mentions of you'**
  String get profilePushCommentsSubtitle;

  /// No description provided for @profilePushTripInvitesTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip invites and members'**
  String get profilePushTripInvitesTitle;

  /// No description provided for @profilePushTripInvitesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invitations and people joining or leaving a trip'**
  String get profilePushTripInvitesSubtitle;

  /// No description provided for @profilePushTripStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip status'**
  String get profilePushTripStatusTitle;

  /// No description provided for @profilePushTripStatusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trip finished and ready to settle'**
  String get profilePushTripStatusSubtitle;

  /// No description provided for @profilePushPaymentRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment requests'**
  String get profilePushPaymentRequestsTitle;

  /// No description provided for @profilePushPaymentRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests sent to you, declined or cancelled'**
  String get profilePushPaymentRequestsSubtitle;

  /// No description provided for @profilePushPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get profilePushPaymentsTitle;

  /// No description provided for @profilePushPaymentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Payments marked sent, confirmed or not received'**
  String get profilePushPaymentsSubtitle;

  /// No description provided for @profilePushRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get profilePushRemindersTitle;

  /// No description provided for @profilePushRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders about unsettled payments'**
  String get profilePushRemindersSubtitle;

  /// No description provided for @notificationLiveLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Live location shared'**
  String get notificationLiveLocationTitle;

  /// No description provided for @notificationLiveLocationBody.
  ///
  /// In en, this message translates to:
  /// **'{name} started sharing their live location in \"{trip}\".'**
  String notificationLiveLocationBody(Object name, Object trip);

  /// No description provided for @profilePushLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Live location'**
  String get profilePushLocationTitle;

  /// No description provided for @profilePushLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When someone in your trip starts sharing their location'**
  String get profilePushLocationSubtitle;

  /// No description provided for @expenseSplitMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Split method'**
  String get expenseSplitMethodTitle;

  /// No description provided for @expenseSplitExactHint.
  ///
  /// In en, this message translates to:
  /// **'Enter what each person pays'**
  String get expenseSplitExactHint;

  /// No description provided for @expenseSplitPercentHint.
  ///
  /// In en, this message translates to:
  /// **'Each person pays a percentage'**
  String get expenseSplitPercentHint;

  /// No description provided for @expenseSplitSharesHint.
  ///
  /// In en, this message translates to:
  /// **'Split into parts, like 2 : 1 : 1'**
  String get expenseSplitSharesHint;

  /// No description provided for @expenseSplitAdjustmentHint.
  ///
  /// In en, this message translates to:
  /// **'Equal split with a plus or minus per person'**
  String get expenseSplitAdjustmentHint;

  /// No description provided for @expenseSplitItemsHint.
  ///
  /// In en, this message translates to:
  /// **'Each person pays for their own items'**
  String get expenseSplitItemsHint;

  /// No description provided for @tripsSearchFriends.
  ///
  /// In en, this message translates to:
  /// **'Search friends'**
  String get tripsSearchFriends;

  /// No description provided for @expenseSplitEvenly.
  ///
  /// In en, this message translates to:
  /// **'Split evenly'**
  String get expenseSplitEvenly;

  /// No description provided for @expensePaidByName.
  ///
  /// In en, this message translates to:
  /// **'{name} paid'**
  String expensePaidByName(Object name);

  /// No description provided for @workspaceChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get workspaceChooseCategory;

  /// No description provided for @workspaceExpenseFilters.
  ///
  /// In en, this message translates to:
  /// **'Expense filters'**
  String get workspaceExpenseFilters;

  /// No description provided for @workspaceClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get workspaceClearFilters;

  /// No description provided for @workspaceFiltersLoadedHint.
  ///
  /// In en, this message translates to:
  /// **'Filters cover loaded expenses. Load more to include older expenses.'**
  String get workspaceFiltersLoadedHint;

  /// No description provided for @workspaceFiltersNoMatchesHint.
  ///
  /// In en, this message translates to:
  /// **'Change the filters or clear them to see all loaded expenses.'**
  String get workspaceFiltersNoMatchesHint;

  /// Button under the uploaded receipt: AI reads it and fills the items.
  ///
  /// In en, this message translates to:
  /// **'Fill from receipt'**
  String get receiptAiFillAction;

  /// No description provided for @receiptAiReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the receipt…'**
  String get receiptAiReading;

  /// No description provided for @receiptAiFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the receipt. You can add the items by hand.'**
  String get receiptAiFailed;

  /// No description provided for @receiptAiNotReceipt.
  ///
  /// In en, this message translates to:
  /// **'This photo doesn\'t look like a receipt.'**
  String get receiptAiNotReceipt;

  /// No description provided for @receiptAiNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items found on the receipt.'**
  String get receiptAiNoItems;

  /// No description provided for @receiptAiTotalsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Totals don\'t match, check the items.'**
  String get receiptAiTotalsMismatch;

  /// No description provided for @receiptAiCheckItems.
  ///
  /// In en, this message translates to:
  /// **'Some lines were hard to read, check them.'**
  String get receiptAiCheckItems;

  /// No description provided for @receiptAiNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Read the receipt with AI?'**
  String get receiptAiNoticeTitle;

  /// Shown once per account before the first AI receipt reading.
  ///
  /// In en, this message translates to:
  /// **'The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy.'**
  String get receiptAiNoticeBody;

  /// No description provided for @receiptAiNoticeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get receiptAiNoticeContinue;

  /// No description provided for @expenseItemsAddFirst.
  ///
  /// In en, this message translates to:
  /// **'Add items first, then pick who had what.'**
  String get expenseItemsAddFirst;

  /// Chip in the add-expense dialog of a trip. Opens a list of the user's quick splits so one can be copied into this trip as an expense.
  ///
  /// In en, this message translates to:
  /// **'From a quick split'**
  String get quickSplitFromAction;

  /// Title of the sheet that lists the user's quick splits to add one to the current trip.
  ///
  /// In en, this message translates to:
  /// **'Add a quick split'**
  String get quickSplitFromTitle;

  /// No description provided for @quickSplitNoneLoaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your quick splits. Try again.'**
  String get quickSplitNoneLoaded;

  /// No description provided for @quickSplitUnfitOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you are in it'**
  String get quickSplitUnfitOnlyYou;

  /// No description provided for @quickSplitUnfitNoAccount.
  ///
  /// In en, this message translates to:
  /// **'{name} has no SPLYTO account'**
  String quickSplitUnfitNoAccount(String name);

  /// No description provided for @quickSplitUnfitNotInTrip.
  ///
  /// In en, this message translates to:
  /// **'{name} isn\'t in this trip'**
  String quickSplitUnfitNotInTrip(String name);

  /// No description provided for @quickSplitUnfitNotInTripMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{name} and 1 more aren\'t in this trip} other{{name} and {count} more aren\'t in this trip}}'**
  String quickSplitUnfitNotInTripMore(String name, int count);

  /// No description provided for @quickSplitUnfitOther.
  ///
  /// In en, this message translates to:
  /// **'Can\'t be added to this trip'**
  String get quickSplitUnfitOther;

  /// Error in the split dialog when no amount has been entered. The option it names is the split method labelled by expenseItemsLabel ("Items"); translations quote that label.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount first, or choose By item.'**
  String get expenseSplitAmountFirst;

  /// No description provided for @tripExportPdfAfterFinish.
  ///
  /// In en, this message translates to:
  /// **'PDF export is available after you finish the trip.'**
  String get tripExportPdfAfterFinish;

  /// No description provided for @yearSummarySeasonNotice.
  ///
  /// In en, this message translates to:
  /// **'Your previous year’s summary is available from 1 January to 31 March.'**
  String get yearSummarySeasonNotice;

  /// No description provided for @expenseItemsClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all items'**
  String get expenseItemsClearAll;

  /// No description provided for @receiptRetakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get receiptRetakePhoto;

  /// No description provided for @receiptUsePhoto.
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get receiptUsePhoto;

  /// Split method for an expense only the payer has; it is not in the trip total or debts.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get expenseSplitPersonal;

  /// Short explanation under the Personal split method.
  ///
  /// In en, this message translates to:
  /// **'Only for the payer. Not in the trip total or debts.'**
  String get expenseSplitPersonalHint;

  /// Expense filter switch that shows only the user's own personal expenses.
  ///
  /// In en, this message translates to:
  /// **'Only personal'**
  String get expenseFilterOnlyPersonal;

  /// Screen reader label of the person icon on the user's own personal expense.
  ///
  /// In en, this message translates to:
  /// **'Personal expense'**
  String get expensePersonalLabel;

  /// Title of another member's personal expense, whose details are hidden.
  ///
  /// In en, this message translates to:
  /// **'Personal expense'**
  String get expenseLockedPersonal;

  /// Line under another member's personal expense in the list.
  ///
  /// In en, this message translates to:
  /// **'Does not affect debts'**
  String get expensePersonalNoDebts;

  /// Shown when someone taps another member's personal expense.
  ///
  /// In en, this message translates to:
  /// **'Only the person who added it can open this.'**
  String get expenseLockedExplain;

  /// Note in the details of the user's own personal expense.
  ///
  /// In en, this message translates to:
  /// **'Personal: not in the trip total or debts. Others see only the amount.'**
  String get expensePersonalDetailsNote;

  /// Trip header line: the user's personal expenses, then their share plus personal expenses.
  ///
  /// In en, this message translates to:
  /// **'Personal {personal} · Total spent {total}'**
  String workspacePersonalSpentLine(String personal, String total);

  /// Analytics line with the user's personal expenses, which are not in the group figures.
  ///
  /// In en, this message translates to:
  /// **'Personal expenses {amount}'**
  String analyticsPersonalLine(String amount);

  /// Analytics: the part of a category whose expenses have no type (subcategory).
  ///
  /// In en, this message translates to:
  /// **'No type'**
  String get analyticsNoType;

  /// Heading above the suggested transfers in a member's balance sheet.
  ///
  /// In en, this message translates to:
  /// **'Still to settle'**
  String get memberStillToSettle;

  /// Under the other person's name: they pay the signed-in user.
  ///
  /// In en, this message translates to:
  /// **'Pays you'**
  String get memberSettlePaysYou;

  /// Under the other person's name: they pay the member whose sheet is open.
  ///
  /// In en, this message translates to:
  /// **'Pays {name}'**
  String memberSettlePaysName(String name);

  /// Under the other person's name: they get money from the signed-in user.
  ///
  /// In en, this message translates to:
  /// **'Receives from you'**
  String get memberSettleReceivesFromYou;

  /// Under the other person's name: they get money from the member whose sheet is open.
  ///
  /// In en, this message translates to:
  /// **'Receives from {name}'**
  String memberSettleReceivesFromName(String name);

  /// Activity: the actor added a member without an account, named {name}.
  ///
  /// In en, this message translates to:
  /// **'added {name} (without the app)'**
  String activityEventTripGuestAdded(String name);

  /// Activity: the actor added a member without an account; older events have no name.
  ///
  /// In en, this message translates to:
  /// **'added a person without the app'**
  String get activityEventTripGuestAddedNoName;

  /// Activity: the actor renamed a member without an account.
  ///
  /// In en, this message translates to:
  /// **'renamed {previous} to {name}'**
  String activityEventTripGuestRenamed(String previous, String name);

  /// Activity: the actor renamed a member without an account; older events have no names.
  ///
  /// In en, this message translates to:
  /// **'renamed a person without the app'**
  String get activityEventTripGuestRenamedNoName;

  /// Activity, under an edited expense: which parts changed, a comma-separated list of the activityChange* words.
  ///
  /// In en, this message translates to:
  /// **'changed: {parts}'**
  String activityChangedParts(String parts);

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'payer'**
  String get activityChangePayer;

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'category'**
  String get activityChangeCategory;

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'note'**
  String get activityChangeNote;

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'date'**
  String get activityChangeDate;

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'split'**
  String get activityChangeSplit;

  /// Activity: one part of an expense that an edit changed, lowercase, used inside activityChangedParts.
  ///
  /// In en, this message translates to:
  /// **'receipt'**
  String get activityChangeReceipt;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['cs', 'da', 'de', 'en', 'es', 'fi', 'fr', 'it', 'lv', 'nb', 'nl', 'pl', 'pt', 'ru', 'sv', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs': return AppLocalizationsCs();
    case 'da': return AppLocalizationsDa();
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fi': return AppLocalizationsFi();
    case 'fr': return AppLocalizationsFr();
    case 'it': return AppLocalizationsIt();
    case 'lv': return AppLocalizationsLv();
    case 'nb': return AppLocalizationsNb();
    case 'nl': return AppLocalizationsNl();
    case 'pl': return AppLocalizationsPl();
    case 'pt': return AppLocalizationsPt();
    case 'ru': return AppLocalizationsRu();
    case 'sv': return AppLocalizationsSv();
    case 'uk': return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
