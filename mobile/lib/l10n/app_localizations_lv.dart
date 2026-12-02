// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get homeFirstTrip => 'Tavs pirmais ceļojums';

  @override
  String get homeYourShareAllTrips => 'Tava daļa visos ceļojumos';

  @override
  String get homeAllTime => 'Visā laikā';

  @override
  String get homeShareByCurrencyTitle => 'Tava daļa pa valūtām';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Pārrēķināts uz $currency pēc katra izdevuma kursa';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ceļojumi',
      one: '$count ceļojums',
      zero: '$count ceļojumu',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Kopā';

  @override
  String get homeSolo => 'Solo';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dalībnieki',
      one: '$count dalībnieks',
      zero: '$count dalībnieku',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Ceļojuma darbības: $name';
  }

  @override
  String get homeNoActiveTrips => 'Nav aktīvu ceļojumu';

  @override
  String get homeNoArchivedTrips => 'Nav arhivētu ceļojumu';

  @override
  String get homeLoadingTrips => 'Ielādē tavus ceļojumus';

  @override
  String get homeLoadErrorTitle => 'Neizdevās ielādēt ceļojumus';

  @override
  String get homeLoadErrorBody => 'Lūdzu, pēc brīža mēģini vēlreiz.';

  @override
  String get homeOfflineTitle => 'Nav interneta savienojuma';

  @override
  String get homeOfflineNoData => 'Šajā ierīcē vēl nav saglabātu ceļojumu.';

  @override
  String get homeOfflineCached => 'Bezsaistē. Redzami saglabātie ceļojumi.';

  @override
  String get homeRefreshError => 'Neizdevās atsvaidzināt. Redzami iepriekš ielādētie ceļojumi.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Kopīgot manus saglabātos maksājumu rekvizītus ar $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Tikai kamēr šis pieprasījums gaida apmaksu. Atceļot pieprasījumu, piekļuve beidzas.';

  @override
  String get paymentDetailsUnavailable => 'Maksājumu rekvizīti nav pieejami. Pārbaudi interneta savienojumu un vai pieprasījums joprojām ir atvērts.';

  @override
  String get paymentDetailsRetry => 'Mēģināt vēlreiz';

  @override
  String get tripModeSolo => 'Tikai es';

  @override
  String get tripModeGroup => 'Ar citiem';

  @override
  String get premiumFree => 'Bezmaksas';

  @override
  String get premiumStatusUnavailable => 'Plāna statuss nav pieejams';

  @override
  String premiumGrantedUntil(String date) {
    return 'Premium piešķirts līdz $date';
  }

  @override
  String get premiumBillingNotActive => 'Nav aktīva abonementa';

  @override
  String get premiumRefreshStatus => 'Atjaunot plāna statusu';

  @override
  String get accountSectionTitle => 'Konts';

  @override
  String get activeStatus => 'Aktīvs';

  @override
  String get activeTripPlural => 'aktīvi ceļojumi';

  @override
  String get activeTripSingle => 'aktīvs ceļojums';

  @override
  String get activeTrips => 'Aktīvie ceļojumi';

  @override
  String get activitiesComingSoon => 'Aktivitāšu sadaļa drīzumā.';

  @override
  String get addAction => 'Pievienot';

  @override
  String get addExpenseTitle => 'Pievienot izdevumu';

  @override
  String get addExpensesAction => 'Pievienot izdevumus';

  @override
  String get addMembersAction => 'Pievienot dalībniekus';

  @override
  String get addTripMembersTitle => 'Uzaicināt ceļojuma dalībniekus';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nosūtīti $count uzaicinājumi.',
      one: 'Nosūtīts $count uzaicinājums.',
      zero: 'Nosūtīti $count uzaicinājumu.',
    );
    return '$_temp0';
  }

  @override
  String get tripInvitationDeclined => 'Ceļojuma uzaicinājums noraidīts.';

  @override
  String get tripInviteAction => 'Uzaicināt';

  @override
  String get tripInvitationsPending => 'Gaida atbildi';

  @override
  String get tripInvitationsRetry => 'Uzaicinājumi nav pieejami. Mēģināt vēlreiz';

  @override
  String get tripInvitationRevoke => 'Atsaukt uzaicinājumu';

  @override
  String get tripInvitationRevokeFailed => 'Neizdevās atsaukt uzaicinājumu. Mēģini vēlreiz.';

  @override
  String get tripInvitationBody => 'Tev ir ceļojuma uzaicinājums. Atver to, lai atbildētu.';

  @override
  String get allCaughtUp => 'Viss apskatīts';

  @override
  String get allFilter => 'Visi';

  @override
  String get allMembersLabel => 'Visi dalībnieki';

  @override
  String get allPaymentsConfirmed => 'Visi maksājumi ir apstiprināti.';

  @override
  String get allTrips => 'Visi ceļojumi';

  @override
  String get amountHint => '12.50';

  @override
  String get amountLabel => 'Summa';

  @override
  String get amountMustBeGreaterThanZero => 'Summai jābūt lielākai par 0.';

  @override
  String get appearance => 'Izskats';

  @override
  String get archivedStatus => 'Arhivēts';

  @override
  String get authSubtitleLogin => 'Daliet ceļojuma izdevumus ar draugiem';

  @override
  String get authSubtitleRegister => 'Izveido kontu un sāc dalīt ceļojuma izdevumus';

  @override
  String breakdownConfirmedCount(Object count) {
    return 'apstiprināti: $count';
  }

  @override
  String breakdownPendingCount(Object count) {
    return 'gaida: $count';
  }

  @override
  String breakdownSentCount(Object count) {
    return 'nosūtīti: $count';
  }

  @override
  String breakdownSuggestedCount(Object count) {
    return 'ieteikti: $count';
  }

  @override
  String get cancelAction => 'Atcelt';

  @override
  String get changeEmailWithPasswordHelper => 'Lai mainītu e-pastu, ievadi paroli.';

  @override
  String get chooseReceiptFile => 'Izvēlēties čeka failu';

  @override
  String get completeAccountSetupDescription => 'Iestati e-pastu un paroli, lai pabeigtu konta iestatīšanu.';

  @override
  String get completeAccountSetupTitle => 'Pabeigt konta iestatīšanu';

  @override
  String get confirmReceivedAction => 'Apstiprināt saņemšanu';

  @override
  String get confirmedAllSettlementsArchived => 'Visi norēķini apstiprināti. Ceļojums arhivēts.';

  @override
  String get confirmedAsReceived => 'Apstiprināts kā saņemts.';

  @override
  String get confirmedLabel => 'Apstiprināts';

  @override
  String get couldNotOpenReceiptLink => 'Neizdevās atvērt čeka saiti.';

  @override
  String get createAction => 'Izveidot';

  @override
  String get createFirstTripHint => 'Izveido savu pirmo ceļojumu, lai sāktu.';

  @override
  String get createNewTripTitle => 'Izveidot jaunu ceļojumu';

  @override
  String get createTripAction => 'Izveidot ceļojumu';

  @override
  String get createTripFirst => 'Vispirms izveido ceļojumu.';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date - Izveidoja $creator';
  }

  @override
  String get creatorMustFinishTripFirst => 'Lai sāktu norēķinu apstiprināšanu, ceļojumu jāpabeidz izveidotājam.';

  @override
  String currentEmailLabel(Object email) {
    return 'Pašreizējais e-pasts: $email';
  }

  @override
  String get currentReceiptAttached => 'Esošais čeks ir pievienots.';

  @override
  String get dateFormatHint => 'YYYY-MM-DD';

  @override
  String get dateLabel => 'Datums';

  @override
  String get dateMustMatchFormat => 'Datumam jāatbilst formātam YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Datums nav zināms';

  @override
  String get deleteAction => 'Dzēst';

  @override
  String get deleteExpenseConfirmQuestion => 'Vai dzēst šo izdevumu?';

  @override
  String get deleteExpenseTitle => 'Dzēst izdevumu';

  @override
  String get editExpenseConfirmTitle => 'Saglabāt izdevuma izmaiņas?';

  @override
  String get editExpenseConfirmText => 'Tas atjauninās bilances visiem šī ceļojuma dalībniekiem.';

  @override
  String directlyExplainedByExpenses(Object amount) {
    return 'Tieši izskaidrots ar izdevumiem: $amount';
  }

  @override
  String get doneStatus => 'Pabeigts';

  @override
  String get editAction => 'Rediģēt';

  @override
  String get editExpenseTitle => 'Rediģēt izdevumu';

  @override
  String get emailAddressLabel => 'E-pasta adrese';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'E-pasts';

  @override
  String get emailRequired => 'E-pasts ir obligāts.';

  @override
  String get enterValidExactAmounts => 'Ievadi derīgas precīzās summas visiem dalībniekiem.';

  @override
  String get enterValidPercentages => 'Ievadi derīgus procentus visiem dalībniekiem.';

  @override
  String get equalSplitLabel => 'Vienāda sadale';

  @override
  String exactAmountWithValue(Object value) {
    return 'Precīzi: $value';
  }

  @override
  String get exactAmountsLabel => 'Precīzās summas';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'Precīzajai sadalei jāsummējas līdz $amount.';
  }

  @override
  String get expenseAdded => 'Izdevums pievienots.';

  @override
  String get expenseBreakdownSubtitle => 'Kā katrs izdevums ietekmē šo dalībnieku.';

  @override
  String get expenseBreakdownTitle => 'Izdevumu sadalījums';

  @override
  String get expenseDeleted => 'Izdevums dzēsts.';

  @override
  String expenseIdDate(Object date, Object id) {
    return 'Izdevums #$id - $date';
  }

  @override
  String expenseImpactLine(Object date, Object owes, Object paid) {
    return '$date - Samaksāts $paid - Jāmaksā $owes';
  }

  @override
  String get expenseReactionsTitle => 'Reakcijas';

  @override
  String get expenseCommentsTitle => 'Komentāri';

  @override
  String get expenseNoComments => 'Komentāru vēl nav.';

  @override
  String get expenseAddCommentHint => 'Pievieno komentāru...';

  @override
  String get expenseCommentSend => 'Nosūtīt';

  @override
  String get expenseMentionNoMatches => 'Nav atbilstošu dalībnieku';

  @override
  String get expenseMentionMembersLabel => 'Ceļojuma dalībnieki, ko pieminēt';

  @override
  String get expenseDeleteCommentTitle => 'Dzēst komentāru?';

  @override
  String get expenseUpdated => 'Izdevums atjaunināts.';

  @override
  String expenseWithId(Object id) {
    return 'Izdevums #$id';
  }

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izdevumi',
      one: '$count izdevums',
      zero: '$count izdevumu',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Izdevumi';

  @override
  String get failedToCreateTrip => 'Neizdevās izveidot ceļojumu.';

  @override
  String get failedToLoadUsersDirectory => 'Neizdevās ielādēt lietotāju sarakstu.';

  @override
  String get filterSettlementByMemberSubtitle => 'Filtrēt norēķinus pēc dalībnieka';

  @override
  String get finishSoloTripConfirmationText => 'Noslēgt šo ceļojumu un pārvietot to uz arhīvu? Tavi izdevumi paliks pieejami apskatei.';

  @override
  String get soloTripArchived => 'Ceļojums noslēgts un arhivēts.';

  @override
  String get finishTripSyncPending => 'Pirms ceļojuma noslēgšanas sinhronizē nesaglabātās izmaiņas.';

  @override
  String get finishTripAction => 'Pabeigt ceļojumu';

  @override
  String get finishTripConfirmationText => 'Pabeigt šo ceļojumu un sākt norēķinus?';

  @override
  String get finishTripStartSettlementsAction => 'Pabeigt ceļojumu un sākt norēķinus';

  @override
  String get finishTripTitle => 'Pabeigt ceļojumu';

  @override
  String forParticipants(Object participants) {
    return 'Dalībniekiem: $participants';
  }

  @override
  String get forgotPassword => 'Aizmirsi paroli?';

  @override
  String get profileSetPassword => 'Iestatīt paroli';

  @override
  String get profileManagePassword => 'Iestatīt vai mainīt paroli';

  @override
  String get profilePasswordByEmail => 'Iestatīt paroli pa e-pastu';

  @override
  String get passwordEmailBackToProfile => 'Atpakaļ uz profilu';

  @override
  String get forgotPasswordSubtitle => 'Ievadi savu e-pastu, un mēs nosūtīsim paroles atiestatīšanas saiti.';

  @override
  String get forgotPasswordSuccessMessage => 'Ja konts ar šo e-pastu eksistē, paroles atiestatīšanas saite ir nosūtīta.';

  @override
  String get passwordResetSentTitle => 'Pārbaudi savu pastkasti';

  @override
  String get passwordResetSentHint => 'Saite ir derīga 1 stundu. Ja neredzi e-pastu, pārbaudi surogātpasta mapi.';

  @override
  String get forgotPasswordTitle => 'Atiestatīt paroli';

  @override
  String get friendsProgressSubtitle => 'Katrs dalībnieks un viņa apstiprinājumu statuss.';

  @override
  String get friendsProgressTitle => 'Draugu progress';

  @override
  String get friendsSectionComingSoon => 'Draugu sadaļa drīzumā.';

  @override
  String fromDirection(Object name) {
    return 'No $name';
  }

  @override
  String fromToLine(Object from, Object to) {
    return '$from -> $to';
  }

  @override
  String get generateTurnAction => 'Izlozēt nākamo dalībnieku';

  @override
  String get hasAccountQuestion => 'Jau ir konts?';

  @override
  String helloUser(Object name) {
    return 'Sveiki, $name!';
  }

  @override
  String get iSentAction => 'Es nosūtīju';

  @override
  String get invalidEmailFormat => 'Nederīgs e-pasta formāts.';

  @override
  String get languageAction => 'Valoda';

  @override
  String get languageEnglish => 'Angļu';

  @override
  String get languageLatvian => 'Latviešu';

  @override
  String get languageSpanish => 'Spāņu';

  @override
  String get languageSystem => 'Sistēma';

  @override
  String get languageSystemSubtitle => 'Izmantot ierīces valodu';

  @override
  String get leaveEmptyKeepPasswordHelper => 'Atstāj tukšu, lai parole paliktu nemainīta.';

  @override
  String get logInButton => 'Pieslēgties';

  @override
  String get logOutButton => 'Iziet';

  @override
  String get logoutFromDeviceQuestion => 'Iziet no šīs ierīces?';

  @override
  String get logoutRevocationUnconfirmed => 'Šajā ierīcē sesija ir beigta. Neizdevās apstiprināt sesijas atsaukšanu serverī.';

  @override
  String get markedAsSent => 'Atzīmēts kā nosūtīts.';

  @override
  String get markSettlementSentConfirmTitle => 'Atzīmēt pārskaitījumu kā nosūtītu?';

  @override
  String get markSettlementSentConfirmText => 'Izmanto tikai tad, ja maksājums tiešām ir nosūtīts. Saņēmējam būs jāapstiprina saņemšana.';

  @override
  String get settlementCancelSentAction => 'Atzīmēt kā nenosūtītu';

  @override
  String get settlementCancelSentConfirmTitle => 'Atcelt nosūtīšanas statusu?';

  @override
  String get settlementCancelSentConfirmText => 'Pārskaitījums atgriezīsies gaidīšanas statusā, un saņēmējs saņems paziņojumu.';

  @override
  String get settlementSentCancelled => 'Pārskaitījums atgriezts gaidīšanas statusā.';

  @override
  String get settlementNotReceivedAction => 'Es to nesaņēmu';

  @override
  String get settlementNotReceivedConfirmTitle => 'Ziņot, ka maksājums nav saņemts?';

  @override
  String get settlementNotReceivedConfirmText => 'Pārskaitījums atgriezīsies gaidīšanas statusā, un maksātājs saņems paziņojumu.';

  @override
  String get settlementMarkedNotReceived => 'Atzīmēts kā nesaņemts.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Apstiprināt saņemšanu?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Apstiprini tikai tad, ja nauda ir redzama tavā kontā. Šī darbība var pabeigt norēķinu.';

  @override
  String get memberSummariesSubtitle => 'Pašreizējais bilances stāvoklis abām pusēm.';

  @override
  String get memberSummariesTitle => 'Dalībnieku kopsavilkumi';

  @override
  String memberToPaySummary(Object confirmed, Object total, Object waiting) {
    return 'Jāmaksā $total - apstiprināts $confirmed - gaida $waiting';
  }

  @override
  String get membersImpactSubtitle => 'Aptuvenā maksājumu ietekme katram dalībniekam.';

  @override
  String get membersImpactTitle => 'Dalībnieku ietekme';

  @override
  String get membersIncludedInExpense => 'Izdevumā iekļautie dalībnieki';

  @override
  String get membersLabel => 'Dalībnieki';

  @override
  String moreCount(Object count) {
    return '+vēl $count';
  }

  @override
  String get myFilter => 'Mani';

  @override
  String get myImpactTitle => 'Mana ietekme';

  @override
  String get firstNameHint => 'Tavs vārds';

  @override
  String get firstNameLabel => 'Vārds';

  @override
  String get firstNameLengthValidation => 'Vārdam jābūt 2-64 rakstzīmes garam.';

  @override
  String get fullNameHint => 'John Smith';

  @override
  String get fullNameLabel => 'Vārds un uzvārds';

  @override
  String get fullNameValidation => 'Ievadi vārdu un uzvārdu (katram vismaz 2 rakstzīmes).';

  @override
  String get lastNameHint => 'Tavs uzvārds';

  @override
  String get lastNameLabel => 'Uzvārds';

  @override
  String get lastNameLengthValidation => 'Uzvārdam jābūt 2-64 rakstzīmes garam.';

  @override
  String get nameHint => 'Tavs vārds';

  @override
  String get nameLabel => 'Vārds';

  @override
  String get nameLengthValidation => 'Vārdam jābūt vismaz 2 rakstzīmēm.';

  @override
  String get navActivities => 'Analītika';

  @override
  String get navAddTrip => 'Pievienot';

  @override
  String get navBalances => 'Bilances';

  @override
  String get navExpenses => 'Izdevumi';

  @override
  String get navFriends => 'Draugi';

  @override
  String get navHome => 'Sākums';

  @override
  String get navProfile => 'Profils';

  @override
  String get navRandom => 'Izloze';

  @override
  String get netLabel => 'Neto atlikums';

  @override
  String get newPasswordLabel => 'Jaunā parole';

  @override
  String get nicknameHint => 'Kā tevi redzēs draugi';

  @override
  String get nicknameLabel => 'Segvārds';

  @override
  String get nicknameLengthValidation => 'Segvārdam jābūt vismaz 2 rakstzīmēm.';

  @override
  String get noAccountQuestion => 'Nav konta?';

  @override
  String get noBalancesYet => 'Bilances vēl nav.';

  @override
  String get noChangesToSave => 'Nav izmaiņu, ko saglabāt.';

  @override
  String get noDirectExpenseLink => 'Nav tiešas saites ar vienu izdevumu. Šis norēķins ir aprēķināts no kopējās ceļojuma bilances.';

  @override
  String get noExpenseImpactForMember => 'Šim dalībniekam nav izdevumu ietekmes.';

  @override
  String noExpensesByUserYet(Object name) {
    return 'Lietotājam $name vēl nav izdevumu.';
  }

  @override
  String get noExpensesYet => 'Izdevumu vēl nav.';

  @override
  String get noExtraUsersToAdd => 'Nav papildu lietotāju, ko pievienot.';

  @override
  String get noInternetDeleteQueued => 'Nav interneta. Dzēšana ievietota rindā.';

  @override
  String get noInternetExpenseQueued => 'Nav interneta. Izdevums ievietots rindā.';

  @override
  String get noInternetUpdateQueued => 'Nav interneta. Atjauninājums ievietots rindā.';

  @override
  String get noMatchingRows => 'Nav atbilstošu rindu.';

  @override
  String get noMembersFound => 'Dalībnieki nav atrasti.';

  @override
  String get noNewMembersAdded => 'Šie cilvēki jau ir dalībnieki vai gaida uzaicinājuma apstiprināšanu.';

  @override
  String get noNotePlaceholder => 'Nav piezīmes';

  @override
  String get notificationsToday => 'Šodien';

  @override
  String get notificationsEmptyBody => 'Šeit parādīsies jaunumi par ceļojumiem, izdevumiem un draugiem.';

  @override
  String get notificationsCached => 'Bezsaistē — redzami saglabātie paziņojumi.';

  @override
  String get notificationsRefreshFailed => 'Neizdevās atjaunināt. Redzami iepriekš ielādētie paziņojumi.';

  @override
  String get notificationsJustNow => 'Tikko';

  @override
  String notificationsMinutesAgo(int count) {
    return 'Pirms $count min';
  }

  @override
  String notificationsHoursAgo(int count) {
    return 'Pirms $count h';
  }

  @override
  String get notificationsUnread => 'Nelasīts';

  @override
  String get noNotificationsYet => 'Paziņojumu vēl nav.';

  @override
  String get noParticipantData => 'Nav dalībnieku datu.';

  @override
  String get noParticipantsSelected => 'Nav izvēlētu dalībnieku.';

  @override
  String get noPaymentRowsInTrip => 'Šajā ceļojumā nav maksājumu rindu.';

  @override
  String get noPaymentsNeeded => 'Maksājumi nav nepieciešami.';

  @override
  String get noPicksYet => 'Izložu vēl nav.';

  @override
  String get noSettlementActivityForMember => 'Šim dalībniekam nav norēķinu aktivitātes.';

  @override
  String get noSettlementRowsYet => 'Norēķinu rindu vēl nav.';

  @override
  String get noSettlements => 'Nav norēķinu';

  @override
  String get noTransferNeededForFilter => 'Izvēlētajam filtram pārskaitījumi nav nepieciešami.';

  @override
  String get noTransferRowsToShow => 'Nav pārskaitījumu rindu, ko rādīt.';

  @override
  String get noTripDataLoaded => 'Ceļojuma dati nav ielādēti.';

  @override
  String get noTripsYet => 'Ceļojumu vēl nav.';

  @override
  String get noUsersFoundYet => 'Lietotāji vēl nav atrasti.';

  @override
  String get notSetValue => 'Nav iestatīts';

  @override
  String get notYetConfirmedTitle => 'Vēl nav apstiprināts';

  @override
  String get noteHint => 'Vakariņas, taksis, biļetes...';

  @override
  String get noteLabel => 'Piezīme';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'Piezīme nedrīkst pārsniegt $max rakstzīmes.';
  }

  @override
  String get notificationFallbackTitle => 'Paziņojums';

  @override
  String get notificationsTitle => 'Paziņojumi';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name pievienoja izdevumu';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name tev nosūtīja $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name grib būt tavs draugs';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name tagad ir tavs draugs';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name tevi pieminēja';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name komentēja';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Ielūgums uz ceļojumu $trip';
  }

  @override
  String get notificationAnswerReceived => 'Saņemts';

  @override
  String get notificationAnswerNotReceived => 'Nav saņemts';

  @override
  String get notificationAnswerAccepted => 'Pieņemts';

  @override
  String get notificationAnswerDeclined => 'Noraidīts';

  @override
  String get notificationFriendInviteTitle => 'Draudzības uzaicinājums';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name tev nosūtīja drauga uzaicinājumu.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Tu saņēmi drauga uzaicinājumu.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Uzaicinājums pieņemts';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name apstiprināja tavu drauga uzaicinājumu.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Tavs drauga uzaicinājums tika apstiprināts.';

  @override
  String get notificationFriendInviteRejectedTitle => 'Uzaicinājums noraidīts';

  @override
  String notificationFriendInviteRejectedBody(Object name) {
    return '$name noraidīja tavu drauga uzaicinājumu.';
  }

  @override
  String get notificationFriendInviteRejectedBodyGeneric => 'Tavs drauga uzaicinājums tika noraidīts.';

  @override
  String get notificationTripAddedTitle => 'Pievienots ceļojumam';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name tevi pievienoja ceļojumam \"$trip\".';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Tu tiki pievienots ceļojumam \"$trip\".';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Tu tiki pievienots ceļojumam.';

  @override
  String get notificationExpenseAddedTitle => 'Pievienots jauns izdevums';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name pievienoja izdevumu $amount ceļojumā \"$trip\".';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name pievienoja izdevumu $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'Pievienots jauns izdevums.';

  @override
  String get notificationCommentMentionTitle => 'Tevi pieminēja komentārā';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name tevi pieminēja komentārā pie \"$note\".';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name tevi pieminēja komentārā.';
  }

  @override
  String get notificationTripFinishedTitle => 'Ceļojums pabeigts';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name pabeidza \"$trip\". Norēķini ir gatavi.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name pabeidza \"$trip\". Ceļojums ir arhivēts.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '\"$trip\" ir pabeigts.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Ceļojuma statuss tika atjaunināts.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Dalībnieks atzīmēja gatavību';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name ir gatavs norēķināties ceļojumā \"$trip\".';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Kāds dalībnieks ir gatavs norēķināties ceļojumā \"$trip\".';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Kāds dalībnieks ir gatavs norēķināties.';

  @override
  String get notificationTripReadyToSettleTitle => 'Visi dalībnieki ir gatavi';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Visi dalībnieki atzīmēja gatavību ceļojumā \"$trip\". Vari sākt norēķinus.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Visi dalībnieki ir gatavi. Vari sākt norēķinus.';

  @override
  String get notificationSettlementReminderTitle => 'Atgādinājums par norēķinu';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor atgādināja $target atzīmēt $amount kā nosūtītu.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor atgādināja $target apstiprināt $amount saņemšanu.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Saņemts atgādinājums par norēķinu.';

  @override
  String get notificationPaymentReminderTitle => 'Maksājuma atgādinājums';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Atgādinājums: lūdzu atzīmē $amount kā nosūtītu lietotājam $target ceļojumā \"$trip\".';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Atgādinājums: lūdzu atzīmē maksājumu kā nosūtītu.';

  @override
  String get notificationConfirmationReminderTitle => 'Apstiprinājuma atgādinājums';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Atgādinājums: lūdzu apstiprini $amount saņemšanu no $payer ceļojumā \"$trip\".';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Atgādinājums: lūdzu apstiprini maksājuma saņemšanu.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Ceļojums sākas rīt';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '“$trip” sākas rīt.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Tavs ceļojums sākas rīt.';

  @override
  String get notificationQuickSplitAddedTitle => 'Ātrā dalīšana';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name tevi pievienoja ātrajai dalīšanai: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name tevi pievienoja ātrajai dalīšanai par $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Tevi pievienoja ātrajai dalīšanai.';

  @override
  String get notificationSettlementSentTitle => 'Pārskaitījums atzīmēts kā nosūtīts';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name atzīmēja $amount kā nosūtītu tev.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Pārskaitījums tika atzīmēts kā nosūtīts.';

  @override
  String get notificationSettlementConfirmedTitle => 'Pārskaitījums apstiprināts';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name apstiprināja, ka saņēma $amount no tevis.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'Pārskaitījums tika apstiprināts.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neapstrādātas izmaiņas',
      one: '$count neapstrādāta izmaiņa',
      zero: '$count neapstrādātu izmaiņu',
    );
    return 'Bezsaistes rinda: $_temp0';
  }

  @override
  String get syncAllSynced => 'Viss sinhronizēts';

  @override
  String syncChangesWaiting(Object count) {
    return '$count gaida sinhronizāciju';
  }

  @override
  String get syncFailedTapToRetry => 'Sinhronizācija neizdevās, pieskaries lai mēģinātu vēlreiz';

  @override
  String get offlineQueueStatus => 'Bezsaistes rinda';

  @override
  String get offlineStatus => 'Bezsaistē';

  @override
  String get onlineStatus => 'Tiešsaistē';

  @override
  String get onlyCreatorCanFinishTrip => 'Tikai ceļojuma izveidotājs var pabeigt ceļojumu.';

  @override
  String get openLabel => 'Atvērts';

  @override
  String get openReceiptAction => 'Atvērt čeku';

  @override
  String get openSettlements => 'Atvērt norēķinus';

  @override
  String get overviewTitle => 'Pārskats';

  @override
  String get owesLabel => 'Jāmaksā';

  @override
  String get paidByLabel => 'Samaksāja';

  @override
  String get paidLabel => 'Samaksāts';

  @override
  String paidOwesLine(Object owes, Object paid) {
    return 'Samaksāts $paid - Jāmaksā $owes';
  }

  @override
  String get participantsEmptyMeansAll => 'Dalībnieki (tukšs = visi dalībnieki)';

  @override
  String get participantsTitle => 'Dalībnieki';

  @override
  String get passwordLabel => 'Parole';

  @override
  String get passwordComplexityHelper => 'Izmanto vismaz 1 lielo burtu, 1 ciparu un 1 simbolu.';

  @override
  String get passwordComplexityValidation => 'Parolei jāietver 1 lielais burts, 1 cipars un 1 simbols.';

  @override
  String get passwordMinLength => 'Parolei jābūt vismaz 8 rakstzīmēm.';

  @override
  String get passwordMinLengthShort => 'Parolei jābūt vismaz 6 rakstzīmēm.';

  @override
  String get passwordResetComingSoon => 'Paroles atjaunošana drīzumā.';

  @override
  String get passwordsDoNotMatch => 'Paroles nesakrīt.';

  @override
  String payerName(Object name) {
    return '$name (maksātājs)';
  }

  @override
  String get pendingLabel => 'Gaida';

  @override
  String get pendingPaymentsSubtitle => 'Maksājumi vēl gaida pilnu apstiprinājumu.';

  @override
  String get percentLabel => 'Procenti';

  @override
  String get percentSplitMustBe100 => 'Procentu sadalei jābūt tieši 100%.';

  @override
  String percentWithValue(Object value) {
    return '$value';
  }

  @override
  String get percentagesLabel => 'Procenti';

  @override
  String get pickAtLeastOneParticipant => 'Izvēlies vismaz vienu dalībnieku.';

  @override
  String get pickMembersGenerateTurn => 'Izvēlies dalībniekus un izlozē nākamo personu.';

  @override
  String pickedCycleCompleted(Object name) {
    return 'Izlozēts $name. Cikls pabeigts.';
  }

  @override
  String pickedUser(Object name) {
    return 'Izlozēts $name.';
  }

  @override
  String get profileRefreshCachedData => 'Neizdevās atjaunot profilu. Tiek rādīti saglabātie dati.';

  @override
  String get profileTitle => 'Profils';

  @override
  String get profileUpdated => 'Profils atjaunināts.';

  @override
  String get uploadAvatarAction => 'Augšupielādēt avataru';

  @override
  String get takePhotoAction => 'Uzņemt bildi';

  @override
  String get chooseFromLibraryAction => 'Izvēlēties no galerijas';

  @override
  String get removeAvatarAction => 'Noņemt avataru';

  @override
  String get avatarUpdatedMessage => 'Avatars atjaunināts.';

  @override
  String get avatarRemovedMessage => 'Avatars noņemts.';

  @override
  String get avatarFileTooLarge => 'Avatar faila izmērs ir par lielu (maks. 5 MB).';

  @override
  String get avatarPickFailed => 'Neizdevās ielādēt avatar attēlu.';

  @override
  String get queueAddExpense => 'Pievienot izdevumu';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'Rindā: pievienot izdevumu $amount';
  }

  @override
  String get queueDeleteExpense => 'Dzēst izdevumu';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'Rindā: dzēst izdevumu #$id';
  }

  @override
  String get queuePendingStatus => 'Rindā gaida';

  @override
  String get queueUpdateExpense => 'Atjaunināt izdevumu';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'Rindā: atjaunināt izdevumu #$id';
  }

  @override
  String get queuedChange => 'Rindā esoša izmaiņa';

  @override
  String queuedChangesTitle(Object count) {
    return 'Rindā esošās izmaiņas ($count)';
  }

  @override
  String queuedCountLabel(Object count) {
    return 'Rindā ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Cikls $cycleNo, izloze $drawNo - atlikuši $remaining';
  }

  @override
  String get receiptFallbackName => 'čeks';

  @override
  String get receiptLinkInvalid => 'Čeka saite nav derīga.';

  @override
  String get receiptOptionalLabel => 'Čeks (neobligāti)';

  @override
  String get recentPicksTitle => 'Pēdējās izlozes';

  @override
  String get reloadProfile => 'Pārlādēt profilu';

  @override
  String get rememberMe => 'Atcerēties mani';

  @override
  String get removeCurrentReceipt => 'Noņemt esošo čeku';

  @override
  String get repeatNewPasswordLabel => 'Atkārtot jauno paroli';

  @override
  String get repeatPasswordLabel => 'Atkārtot paroli';

  @override
  String get requestFailedTryAgain => 'Pieprasījums neizdevās. Mēģini vēlreiz.';

  @override
  String get retryAction => 'Mēģināt vēlreiz';

  @override
  String get rowsLabel => 'Rindas';

  @override
  String get backToLoginAction => 'Atpakaļ uz pieslēgšanos';

  @override
  String get saveAction => 'Saglabāt';

  @override
  String get saveCredentialsButton => 'Saglabāt piekļuves datus';

  @override
  String get saveProfileButton => 'Saglabāt profilu';

  @override
  String get sendResetLinkButton => 'Nosūtīt atiestatīšanas saiti';

  @override
  String get searchUsersHint => 'Meklē cilvēkus pēc vārda vai e-pasta';

  @override
  String get selectedPeopleLabel => 'Izvēlētie cilvēki';

  @override
  String get noSearchMatches => 'Atbilstoši lietotāji nav atrasti.';

  @override
  String get savingButton => 'Saglabā...';

  @override
  String get selectAtLeastTwoMembers => 'Izvēlies vismaz divus dalībniekus.';

  @override
  String get selectMembersHint => 'Izvēlies dalībniekus';

  @override
  String selectedFileLabel(Object name) {
    return 'Izvēlēts: $name';
  }

  @override
  String get selectedLabel => 'Izvēlēts';

  @override
  String get selectedUserFallback => 'Izvēlētais lietotājs';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get settleUpAction => 'Norēķināties';

  @override
  String get settledLabel => 'Norēķināts';

  @override
  String get settledStatus => 'Norēķināts';

  @override
  String get settlementActivitySubtitle => 'Pārskaitījumi, kas saistīti ar šo dalībnieku.';

  @override
  String get settlementActivityTitle => 'Norēķinu aktivitāte';

  @override
  String get settlementCompletedTitle => 'Norēķini pabeigti';

  @override
  String settlementConfirmedProgress(Object confirmed, Object total) {
    return '$confirmed/$total apstiprināti';
  }

  @override
  String settlementCountLabel(Object count) {
    return 'Norēķini: $count';
  }

  @override
  String get settlementImpactTitle => 'Norēķinu ietekme';

  @override
  String settlementImpactWithFilter(Object name) {
    return 'Norēķinu ietekme: $name';
  }

  @override
  String get settlementInProgress => 'Norēķini procesā';

  @override
  String get settlementInProgressTitle => 'Norēķini procesā';

  @override
  String get settlementLabel => 'Norēķins';

  @override
  String get settlementOverviewArchivedSubtitle => 'Ceļojums arhivēts. Visi norēķini pabeigti.';

  @override
  String get settlementOverviewInProgressSubtitle => 'Seko norēķinu apstiprinājumiem.';

  @override
  String get settlementOverviewPreviewSubtitle => 'Pārskaitījumu priekšskatījums pēc ceļojuma beigām.';

  @override
  String get settlementPreview => 'Norēķinu priekšskatījums';

  @override
  String get settlementPreviewTitle => 'Norēķinu priekšskatījums';

  @override
  String get settlementProgressTripArchived => 'Ceļojums arhivēts';

  @override
  String settlementWithId(Object id) {
    return 'Norēķins #$id';
  }

  @override
  String get settlements => 'Norēķini';

  @override
  String get settlementsAlreadyCompletedSubtitle => 'Norēķini jau pabeigti.';

  @override
  String get settlementsDone => 'Norēķini pabeigti';

  @override
  String get settlingStatus => 'Norēķini';

  @override
  String get shareUnit => 'daļa';

  @override
  String get sharesLabel => 'Daļas';

  @override
  String get sharesMustBePositiveIntegers => 'Daļu skaitam jābūt pozitīvam veselam skaitlim.';

  @override
  String sharesWithValue(Object value) {
    return 'Daļas: $value';
  }

  @override
  String get showActiveTrips => 'Rādīt aktīvos ceļojumus';

  @override
  String get signUpButton => 'Reģistrēties';

  @override
  String get splitBreakdownSubtitle => 'Kā izdevums ir sadalīts';

  @override
  String get splitBreakdownTitle => 'Sadalījuma detalizācija';

  @override
  String get splitHintEqual => 'Vienādi sadalīt starp izvēlētajiem dalībniekiem.';

  @override
  String get splitHintExact => 'Ievadi precīzu summu katram dalībniekam. Summai jāatbilst kopējai summai.';

  @override
  String get splitHintPercent => 'Ievadi procentus katram dalībniekam. Summai jābūt 100%.';

  @override
  String get splitHintShares => 'Ievadi daļu vienības (1, 2, 3...). Izmaksas tiek sadalītas proporcionāli.';

  @override
  String get splitLabel => 'Sadalījums';

  @override
  String splitLabelValue(Object value) {
    return 'Sadalījums: $value';
  }

  @override
  String splitModeEqual(Object target) {
    return 'Vienāda sadale ($target)';
  }

  @override
  String splitModeExact(Object target) {
    return 'Precīzās summas ($target)';
  }

  @override
  String get splitModeLabel => 'Sadalīšanas režīms';

  @override
  String splitModePercent(Object target) {
    return 'Procenti ($target)';
  }

  @override
  String splitModeShares(Object target) {
    return 'Daļas ($target)';
  }

  @override
  String get statusConfirmed => 'Apstiprināts';

  @override
  String get statusPending => 'Gaida';

  @override
  String get statusSent => 'Nosūtīts';

  @override
  String get statusSuggested => 'Ieteikts';

  @override
  String statusWithValue(Object status) {
    return 'Statuss: $status';
  }

  @override
  String get suggestedTransferDirections => 'Ieteiktie maksājumu virzieni';

  @override
  String get suggestedTransferFromExpense => 'Ieteikts pārskaitījums no izdevuma';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ieteiktās pārskaitījuma rindas',
      one: '$count ieteiktā pārskaitījuma rinda',
      zero: '$count ieteikto pārskaitījumu rindu',
    );
    return '$_temp0';
  }

  @override
  String get suggestedTransfersSubtitle => 'Sagaidāmās maksātājs -> saņēmējs rindas.';

  @override
  String get suggestedTransfersTitle => 'Ieteiktie pārskaitījumi';

  @override
  String get summarySettledUp => 'Norēķināts';

  @override
  String get summaryYouAreOwed => 'Tev ir parādā';

  @override
  String get summaryYouOwe => 'Tev jāmaksā';

  @override
  String get syncAction => 'Sinhronizēt';

  @override
  String get syncNowAction => 'Sinhronizēt tagad';

  @override
  String get syncingStatus => 'Sinhronizējas';

  @override
  String get tapToViewDetails => 'Pieskaries, lai skatītu detaļas';

  @override
  String get themeModeDark => 'Tumšs';

  @override
  String get themeModeDarkSubtitle => 'Maigi tumšs (ne pilnīgi melns)';

  @override
  String get themeModeLight => 'Gaišs';

  @override
  String get themeModeSystem => 'Sistēma';

  @override
  String get themeModeSystemSubtitle => 'Izmantot ierīces izskata režīmu';

  @override
  String toDirection(Object name) {
    return 'Saņēmējs: $name';
  }

  @override
  String get totalLabel => 'Kopā';

  @override
  String get travelerFallbackName => 'Ceļotājs';

  @override
  String get tripAlreadyClosed => 'Ceļojums jau ir slēgts.';

  @override
  String get tripArchivedReadOnly => 'Ceļojums ir arhivēts. Tikai lasīšanas režīms.';

  @override
  String get tripClosedExpenseEditingDisabled => 'Ceļojums ir slēgts. Izdevumu rediģēšana ir atslēgta.';

  @override
  String get tripClosedExpensesReadOnly => 'Ceļojums ir slēgts. Izdevumi ir tikai lasāmi.';

  @override
  String get tripClosedRandomDisabled => 'Ceļojums ir slēgts. Izloze ir atslēgta.';

  @override
  String tripCreated(Object name) {
    return 'Ceļojums \"$name\" izveidots.';
  }

  @override
  String get tripFinished => 'Ceļojums pabeigts.';

  @override
  String get tripFinishedCompleteSettlements => 'Ceļojums ir pabeigts. Pabeidz norēķinus.';

  @override
  String get tripFinishedSettlementStarted => 'Ceļojums pabeigts. Norēķini sākās.';

  @override
  String get tripFullySettledArchived => 'Ceļojums pilnībā norēķināts un arhivēts.';

  @override
  String get tripNameHint => 'Austrijas slēpošanas ceļojums';

  @override
  String get tripNameLabel => 'Ceļojuma nosaukums';

  @override
  String get tripNameLengthValidation => 'Ceļojuma nosaukumam jābūt vismaz 2 rakstzīmēm.';

  @override
  String get tripSnapshotTitle => 'Ceļojuma kopsavilkums';

  @override
  String get tripTitleShort => 'Ceļojums';

  @override
  String tripStatusWithValue(Object status) {
    return 'Ceļojuma statuss: $status';
  }

  @override
  String tripWithId(Object id) {
    return 'Ceļojums #$id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Neparedzēta kļūda, ielādējot profilu';

  @override
  String get unexpectedErrorLoadingTripData => 'Neparedzēta kļūda, ielādējot ceļojuma datus';

  @override
  String get unexpectedErrorLoadingTrips => 'Neparedzēta kļūda, ielādējot ceļojumus';

  @override
  String get unexpectedErrorSavingChanges => 'Neparedzēta kļūda, saglabājot izmaiņas';

  @override
  String get unexpectedErrorSavingCredentials => 'Neparedzēta kļūda, saglabājot piekļuves datus';

  @override
  String get unexpectedErrorUpdatingProfile => 'Neparedzēta kļūda, atjauninot profilu';

  @override
  String get unknownError => 'Nezināma kļūda';

  @override
  String get unknownLabel => 'Nezināms';

  @override
  String get unreadLabel => 'Nelasīts';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nelasīti atjauninājumi',
      one: '$count nelasīts atjauninājums',
      zero: '$count nelasītu atjauninājumu',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Trūkst ceļojuma maršruta arguments.';

  @override
  String userIdLabel(Object id) {
    return 'Lietotāja ID: $id';
  }

  @override
  String userPaidOwesNetLine(Object net, Object owes, Object paid) {
    return 'Samaksāts $paid - Jāmaksā $owes - Neto $net';
  }

  @override
  String userWithId(Object id) {
    return 'Lietotājs $id';
  }

  @override
  String get valueLabel => 'Vērtība';

  @override
  String get viewAllTrips => 'Skatīt visus ceļojumus';

  @override
  String get viewByPersonTitle => 'Skatīt pēc personas';

  @override
  String get whoOwesWhatSubtitle => 'Kas samaksāja un kam jāmaksā.';

  @override
  String get whoOwesWhatTitle => 'Kas kam ir parādā';

  @override
  String whoOwesWhatWithFilter(Object name) {
    return 'Kas kam ir parādā: $name';
  }

  @override
  String get whyPaymentExistsSubtitle => 'Izdevumu rindas, kas veido šo pārskaitījumu.';

  @override
  String get whyPaymentExistsTitle => 'Kāpēc šis maksājums pastāv';

  @override
  String get youLabel => 'Tu';

  @override
  String get youSettledForExpense => 'Tu esi norēķinājies par savu daļu šajā izdevumā.';

  @override
  String youShouldPay(Object amount) {
    return 'Tev jāmaksā $amount';
  }

  @override
  String youShouldReceive(Object amount) {
    return 'Tev jāsaņem $amount';
  }

  @override
  String get yourShare => 'Tava daļa';

  @override
  String get yourTrips => 'Tavi ceļojumi';

  @override
  String get homeYourActiveTrips => 'Tavi aktīvie ceļojumi';

  @override
  String get quickSplitsTitle => 'Ātrās dalīšanas';

  @override
  String get homeYourQuickSplits => 'Tavas ātrās dalīšanas';

  @override
  String get quickSplitLabel => 'Ātrā dalīšana';

  @override
  String get quickSplitTargetHint => 'Bez ceļojuma';

  @override
  String get expenseTargetTitle => 'Kur pievienot';

  @override
  String get expenseTargetChange => 'mainīt';

  @override
  String get quickSplitSplitAction => 'Sadalīt';

  @override
  String get quickSplitAddPerson => 'Pievienot';

  @override
  String get quickSplitAddPersonTitle => 'Pievienot cilvēku';

  @override
  String get quickSplitNameHint => 'Vārds (lietotne nav vajadzīga)';

  @override
  String get quickSplitFriendsFailed => 'Neizdevās ielādēt draugus. Vārdu vari pievienot.';

  @override
  String get quickSplitNeedTwoPeople => 'Pievieno vēl vismaz vienu cilvēku.';

  @override
  String get quickSplitShareResult => 'Dalīties ar rezultātu';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Kopā $amount, maksāja $name';
  }

  @override
  String get quickSplitShareFailed => 'Neizdevās dalīties.';

  @override
  String get quickSplitShareLinkTitle => 'Dalīties ar saiti';

  @override
  String get quickSplitShareLinkBody => 'Ikviens ar saiti redzēs šo rēķinu: kurš samaksāja un cik maksā katrs. Lietotne nav vajadzīga. Saite darbojas 90 dienas.';

  @override
  String get quickSplitShareIncludeReceipt => 'Pievienot čeka foto';

  @override
  String get quickSplitShareLinkAction => 'Dalīties ar saiti';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Kopīgots ar saiti līdz $date';
  }

  @override
  String get quickSplitStopSharing => 'Pārtraukt kopīgošanu';

  @override
  String get quickSplitStopSharingDone => 'Saite vairs nedarbojas.';

  @override
  String get quickSplitStopSharingFailed => 'Neizdevās pārtraukt kopīgošanu.';

  @override
  String quickSplitPaidBy(String name) {
    return 'maksāja $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'no $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'tava daļa $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Pievienot ceļojumam';

  @override
  String get quickSplitAddToTripHint => 'Kļūst par ceļojuma izdevumu';

  @override
  String get quickSplitAddToTripOnlyPayer => 'Ceļojumam to var pievienot tikai tas, kurš maksāja.';

  @override
  String get quickSplitNoActiveTrip => 'Tev nav aktīva ceļojuma.';

  @override
  String get quickSplitStillListed => 'Pievienots ceļojumam, bet vēl redzams ātrajās dalīšanās.';

  @override
  String get quickSplitDeleteTitle => 'Dzēst ātro dalīšanu?';

  @override
  String get quickSplitDeleteMessage => 'Tā pazudīs visiem, kas tajā ir.';

  @override
  String get quickSplitDeleted => 'Ātrā dalīšana izdzēsta';

  @override
  String get quickSplitsEmpty => 'Šeit būs ātrās dalīšanas, kurās esi.';

  @override
  String get quickSplitsLoadFailed => 'Neizdevās ielādēt ātrās dalīšanas.';

  @override
  String get quickSplitsOffline => 'Ātrajām dalīšanām vajag internetu.';

  @override
  String get quickSplitsShowMore => 'Rādīt vairāk';

  @override
  String get receiptButtonTooltip => 'Skenēt vai izvēlēties čeku';

  @override
  String get scanReceiptAction => 'Skenēt čeku';

  @override
  String get homeYourArchivedTrips => 'Tavi arhivētie ceļojumi';

  @override
  String get authIntroSplitSmarter => 'Dali gudrāk.';

  @override
  String get authIntroTravelFree => 'Ceļo brīvāk.';

  @override
  String get authIntroTrackSharedCostsAcrossCurrenciesSettleInstantlyNo => 'Seko kopīgajiem izdevumiem dažādās valūtās un norēķinies uzreiz - bez neērtiem parādiem.';

  @override
  String get authIntroPlanTogether => 'Plāno kopā.';

  @override
  String get authIntroPayClearly => 'Maksā skaidri.';

  @override
  String get authIntroCreateTripsSecondsAddFriendsKeepEveryExpense => 'Izveido ceļojumu sekundēs, pievieno draugus un padari katru izdevumu caurspīdīgu visiem.';

  @override
  String get authIntroSettleFast => 'Norēķinies ātri.';

  @override
  String get authIntroStayFriends => 'Paliec draugos.';

  @override
  String get authIntroFromSharedDinnersFullTripsSplytoKeepsBalances => 'No kopīgām vakariņām līdz pilniem ceļojumiem - Splyto palīdz saglabāt taisnīgus un vienkāršus norēķinus.';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Apple pieslēgšanās neizdevās. Mēģini vēlreiz.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Google pieslēgšanās neizdevās. Mēģini vēlreiz.';

  @override
  String get authIntroCreateAccount => 'Izveido savu kontu.';

  @override
  String get authIntroChooseSign => 'Izvēlies, kā vēlies reģistrēties.';

  @override
  String get authIntroContinueGoogle => 'Turpināt ar Google';

  @override
  String get authIntroContinueApple => 'Turpināt ar Apple';

  @override
  String get authIntroBack => 'Atpakaļ';

  @override
  String get authIntroSplitSettled => 'Norēķins pabeigts';

  @override
  String get authIntroParis3Friends => 'Parīze · 3 draugi';

  @override
  String get authIntroGetStarted => 'Sākt';

  @override
  String get authIntroAlreadyHaveAccount => 'Jau ir konts? ';

  @override
  String get authIntroSignIn => 'Ienākt';

  @override
  String get authIntroSignUpWithEmail => 'Reģistrēties ar e-pastu';

  @override
  String get authIntroOr => 'VAI';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'Google pieteikšanās neatgrieza identitātes marķieri.';

  @override
  String get authAppleSignAvailableIosDevices => 'Apple pieslēgšanās ir pieejama iOS ierīcēs.';

  @override
  String get authAppleSignNotAvailableDevice => 'Apple pieslēgšanās šajā ierīcē nav pieejama.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'Apple pieteikšanās neatgrieza identitātes marķieri.';

  @override
  String get authCancel => 'Atcelt';

  @override
  String get authSendLink => 'Sūtīt saiti';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'E-pasts nav verificēts. Ievadi e-pastu, lai pieprasītu verifikācijas saiti.';

  @override
  String get authEmailNotVerified => 'E-pasts nav verificēts';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Nosūtīt verifikācijas saiti uz $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Verifikācijas saite nosūtīta. Pārbaudi e-pastu.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'Neizdevās nosūtīt verifikācijas saiti. Mēģini vēlreiz.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Verifikācijas e-pasts nosūtīts. Pirms ielogošanās verificē e-pastu.';

  @override
  String get authVerifyEmail => 'Verificē savu e-pastu';

  @override
  String get authEmailLabel => 'E-pasts:';

  @override
  String get authClose => 'Aizvērt';

  @override
  String get authResendLink => 'Sūtīt vēlreiz';

  @override
  String get profileAppSettingsSectionTitle => 'LIETOTNES IESTATĪJUMI';

  @override
  String get profileEmailVerified => 'Apstiprināts';

  @override
  String get profileEmailNotVerified => 'Nav apstiprināts';

  @override
  String get profileEmailSendVerification => 'Nosūtīt saiti';

  @override
  String get profileEmailVerificationSent => 'Apstiprinājuma e-pasts nosūtīts. Pārbaudi iesūtni.';

  @override
  String get profileAccountSectionTitle => 'KONTS';

  @override
  String get profileAccountSettings => 'Konta iestatījumi';

  @override
  String get profileChangePhoto => 'Mainīt profila attēlu';

  @override
  String get profileAppearance => 'Izskats';

  @override
  String get profileThemeDisplayMode => 'Tēma un attēlošanas režīms';

  @override
  String get profileLanguage => 'Valoda';

  @override
  String get profileDisplayLanguage => 'Lietotnes valoda';

  @override
  String get profileNotificationsSectionHeading => 'PAZIŅOJUMI';

  @override
  String get profileAppBanners => 'Baneri lietotnē';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Rādīt jaunus paziņojumu banerus lietotnē';

  @override
  String get profilePushNotificationsTitle => 'Push paziņojumi';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Paziņojumi telefonā par tēriņiem, draugiem, ceļojumiem un norēķiniem';

  @override
  String get profileSupportSectionHeading => 'ATBALSTS';

  @override
  String get profileContactUs => 'Sazināties ar mums';

  @override
  String get profileReportBugSuggestion => 'Ziņot par kļūdu / Ieteikums';

  @override
  String get profileRateSplyto => 'Novērtēt Splyto';

  @override
  String get profileLeaveStoreRating => 'Atstāt vērtējumu veikalā';

  @override
  String get profileSecuritySectionHeading => 'DROŠĪBA';

  @override
  String get profileAccountAndSecurity => 'Konts un drošība';

  @override
  String get profileHelpTitle => 'Palīdzība';

  @override
  String get profileChangePassword => 'Mainīt paroli';

  @override
  String get profileUpdateAccountPassword => 'Atjaunināt konta paroli';

  @override
  String get profileDangerZoneSectionHeading => 'BĪSTAMĀ ZONA';

  @override
  String get profileManageAccountAccess => 'Pārvaldīt konta piekļuvi';

  @override
  String get profileMadeWithLabel => 'Veidots ar';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'Vērtēšanas darbība veikalā tiks pieslēgta nākamajā solī.';

  @override
  String get profileFailedSaveNotificationSettings => 'Neizdevās saglabāt paziņojumu iestatījumus.';

  @override
  String get profilePushNotificationsSectionTitle => 'PUSH PAZIŅOJUMI';

  @override
  String get profileInAppBannersSectionTitle => 'BANERI LIETOTNĒ';

  @override
  String get profileInAppTripMemberAddedTitle => 'Dalībnieks pievienots ceļojumam';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Automātisks norēķina atgādinājums';

  @override
  String get profileExpenseUpdates => 'Tēriņu atjauninājumi';

  @override
  String get profileExpenseAddedBannersInsideApp => 'Baneri lietotnē par pievienotiem tēriņiem';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Paziņojumi telefonā par pievienotiem tēriņiem';

  @override
  String get profileFriendInvites => 'Draugu uzaicinājumi';

  @override
  String get profileFriendInvitesBannersInsideApp => 'Baneri lietotnē par draugu pieprasījumiem un atbildēm';

  @override
  String get profileFriendRequestResponseNotifications => 'Paziņojumi par draugu pieprasījumiem un atbildēm';

  @override
  String get profileTripUpdates => 'Ceļojumu atjauninājumi';

  @override
  String get profileTripUpdatesBannersInsideApp => 'Baneri lietotnē par ceļojuma statusu un dalībnieku izmaiņām';

  @override
  String get profileTripLifecycleMemberStatusChanges => 'Ceļojuma statusa un dalībnieku izmaiņas';

  @override
  String get profileSettlementUpdates => 'Norēķinu atjauninājumi';

  @override
  String get profileSettlementUpdatesBannersInsideApp => 'Baneri lietotnē par atzīmētiem un apstiprinātiem maksājumiem';

  @override
  String get profileMarkedSentConfirmedPaymentUpdates => 'Atzīmēts kā nosūtīts un apstiprināts saņemts';

  @override
  String get profileRemoveImage => 'Noņemt attēlu';

  @override
  String get profileAddDetailsAttachScreenshotBeforeSending => 'Pirms sūtīšanas pievieno aprakstu vai ekrānattēlu';

  @override
  String get profileCouldNotOpenWebsite => 'Neizdevās atvērt mājaslapu.';

  @override
  String get profileOpenWebsiteQuestion => 'Atvērt mājaslapu?';

  @override
  String get profileOpenPortfolioAction => 'Atvērt portfolio.egm.lv';

  @override
  String get profileImageFormatNotSupportedDevicePleaseChooseJpg => 'Šis attēla formāts šajā ierīcē netiek atbalstīts. Lūdzu, izvēlies JPG vai PNG.';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Paroles maiņai nepieciešama derīga konta e-pasta adrese. Ja tās trūkst vai tā ir nepareiza, sazinies ar atbalstu.';

  @override
  String get profileEditDeletionLinkSentEmail => 'Dzēšanas saite nosūtīta uz tavu e-pastu.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'Neizdevās nosūtīt dzēšanas saiti. Mēģini vēlreiz.';

  @override
  String get profileEditEnterCurrentPasswordChangeEmail => 'Lai mainītu e-pastu, ievadi pašreizējo paroli.';

  @override
  String get profileEditVerificationWasSentNewEmailSecurityNoticeWas => 'Verifikācijas saite nosūtīta uz jauno e-pastu. Drošības paziņojums nosūtīts uz pašreizējo e-pastu.';

  @override
  String get profileEditOverviewCurrency => 'Tava valūta';

  @override
  String get profileEditPaymentMethod => 'Maksājuma metode';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Bankas pārskaitījums, Revolut, PayPal.me';

  @override
  String get profileEditEnterPasswordOptionalGoogleApple => 'Ievadi paroli (Google/Apple nav obligāti)';

  @override
  String get profileEditSendDeletionLinkEmail => 'Nosūtīt dzēšanas saiti uz e-pastu';

  @override
  String get profileEditBackProfile => 'Atpakaļ uz profilu';

  @override
  String get profileEditSetValidEmailProfileChangingPassword => 'Pirms paroles maiņas iestati derīgu e-pastu profilā.';

  @override
  String get profileEditPasswordUpdated => 'Parole atjaunināta.';

  @override
  String get profileEditFailedUpdatePassword => 'Neizdevās atjaunināt paroli.';

  @override
  String profileEditEmail(Object email) {
    return 'Konts: $email';
  }

  @override
  String get profileEditPrimary => 'Primārais';

  @override
  String get profileEditSearchCurrency => 'Meklēt valūtu';

  @override
  String get profileEditNoCurrenciesFound => 'Valūtas netika atrastas';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Sākumlapā tava daļa tiek saskaitīta arī šajā valūtā, un jauni ceļojumi sākas ar to.';

  @override
  String get profileEditPaymentInfoUpdated => 'Maksājumu info atjaunināta.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Neizdevās saglabāt maksājumu info. Mēģini vēlreiz.';

  @override
  String get profileEditCurrentPassword => 'Pašreizējā parole';

  @override
  String get profileEditBankTransferIbanSwift => 'Bankas pārskaitījums (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'paypal.me saite';

  @override
  String get profileEditChoosePaymentMethod => 'Izvēlies maksājuma metodi';

  @override
  String get profileEditTapChange => 'Pieskaries, lai mainītu';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'UK pārskaitījumiem sort code jābūt 6 cipariem un account number 8 cipariem.';

  @override
  String get profileEditPaymentInfo => 'Maksājumu info';

  @override
  String get profileEditSaveDetails => 'Saglabāt datus';

  @override
  String get profileEditBankRegion => 'Bankas reģions';

  @override
  String get profileEditEurope => 'Eiropa';

  @override
  String get profileEditSortCode => 'Sort code';

  @override
  String get profileEditExample112233 => 'Piemērs: 112233';

  @override
  String get profileEditNumber => 'Konta numurs';

  @override
  String get profileEdit8Digits => '8 cipari';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'UK iekšzemes pārskaitījumiem izmanto sort code + account number.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Piemērs: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 vai 11 simboli';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'Konta turētāja vārds tiek ņemts no profila pilnā vārda.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/lietotajs vai lietotajs';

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
  String get imageCropperAdjustAvatar => 'Pielāgot avataru';

  @override
  String get imageCropperAdjustTripImage => 'Pielāgot ceļojuma attēlu';

  @override
  String get receiptCropHint => 'Pavelc malas, lai ietvertu visu čeku.';

  @override
  String get imageCropRotate => 'Pagriezt attēlu';

  @override
  String get imageCropReset => 'Atiestatīt apgriešanu';

  @override
  String get imageCropEditAction => 'Rediģēt kadrējumu';

  @override
  String get imageCropZoomIn => 'Pietuvināt';

  @override
  String get imageCropZoomOut => 'Attālināt';

  @override
  String get imageCropZoomOnly => 'Šai bildei saglabāta tikai nokadrētā versija, tāpēc to var tikai pietuvināt.';

  @override
  String get imageCropLoadFailed => 'Neizdevās atvērt šo bildi.';

  @override
  String get imageCropSaveFailed => 'Neizdevās saglabāt jauno kadrējumu. Mēģini vēlreiz.';

  @override
  String get imageCropChanged => 'Šī bilde pa to laiku ir mainīta. Aizver šo ekrānu un atver to vēlreiz.';

  @override
  String get copyAction => 'Kopēt';

  @override
  String get currencyNameEur => 'Eiro';

  @override
  String get currencyNameGbp => 'Britu mārciņa';

  @override
  String get currencyNameChf => 'Šveices franks';

  @override
  String get currencyNameNok => 'Norvēģijas krona';

  @override
  String get currencyNameSek => 'Zviedrijas krona';

  @override
  String get currencyNameDkk => 'Dānijas krona';

  @override
  String get currencyNamePln => 'Polijas zlots';

  @override
  String get currencyNameCzk => 'Čehijas krona';

  @override
  String get currencyNameHuf => 'Ungārijas forints';

  @override
  String get currencyNameRon => 'Rumānijas leja';

  @override
  String get currencyNameBgn => 'Bulgārijas levs';

  @override
  String get currencyNameIsk => 'Islandes krona';

  @override
  String get currencyNameAll => 'Albānijas leks';

  @override
  String get currencyNameBam => 'Bosnijas un Hercegovinas marka';

  @override
  String get currencyNameByn => 'Baltkrievijas rublis';

  @override
  String get currencyNameMdl => 'Moldovas leja';

  @override
  String get currencyNameMkd => 'Ziemeļmaķedonijas denārs';

  @override
  String get currencyNameRsd => 'Serbijas dinārs';

  @override
  String get currencyNameUah => 'Ukrainas grivna';

  @override
  String get currencyNameGel => 'Gruzijas lari';

  @override
  String get currencyNameTry => 'Turcijas lira';

  @override
  String get currencyNameUsd => 'ASV dolārs';

  @override
  String get currencyNameJpy => 'Japānas jena';

  @override
  String get currencyNameCny => 'Ķīnas juaņa';

  @override
  String get currencyNameCad => 'Kanādas dolārs';

  @override
  String get currencyNameAud => 'Austrālijas dolārs';

  @override
  String get currencyNameRub => 'Krievijas rublis';

  @override
  String get currencyNameMxn => 'Meksikas peso';

  @override
  String get currencyNameBrl => 'Brazīlijas reāls';

  @override
  String get currencyNameArs => 'Argentīnas peso';

  @override
  String get currencyNameClp => 'Čīles peso';

  @override
  String get currencyNameCop => 'Kolumbijas peso';

  @override
  String get currencyNamePen => 'Peru sols';

  @override
  String get currencyNameUyu => 'Urugvajas peso';

  @override
  String get currencyNameBob => 'Bolīvijas boliviano';

  @override
  String get currencyNamePyg => 'Paragvajas guarani';

  @override
  String get currencyNameCrc => 'Kostarikas kolons';

  @override
  String get currencyNameDop => 'Dominikānas peso';

  @override
  String get currencyNameGtq => 'Gvatemalas ketsals';

  @override
  String get currencyNamePab => 'Panamas balboa';

  @override
  String get currencyNameHnl => 'Hondurasas lempīra';

  @override
  String get currencyNameNio => 'Nikaragvas kordoba';

  @override
  String get currencyNameJmd => 'Jamaikas dolārs';

  @override
  String get currencyNameBbd => 'Barbadosas dolārs';

  @override
  String get currencyNameBsd => 'Bahamu dolārs';

  @override
  String get currencyNameTtd => 'Trinidādas un Tobāgo dolārs';

  @override
  String get currencyNameXcd => 'Austrumkarību dolārs';

  @override
  String get currencyNameBzd => 'Belizas dolārs';

  @override
  String get currencyNameAwg => 'Arubas guldenis';

  @override
  String get currencyNameBmd => 'Bermudu dolārs';

  @override
  String get currencyNameKyd => 'Kaimanu salu dolārs';

  @override
  String get currencyNameKrw => 'Dienvidkorejas vona';

  @override
  String get currencyNameInr => 'Indijas rūpija';

  @override
  String get currencyNameThb => 'Taizemes bāts';

  @override
  String get currencyNameVnd => 'Vjetnamas dongs';

  @override
  String get currencyNameIdr => 'Indonēzijas rūpija';

  @override
  String get currencyNameMyr => 'Malaizijas ringits';

  @override
  String get currencyNameSgd => 'Singapūras dolārs';

  @override
  String get currencyNamePhp => 'Filipīnu peso';

  @override
  String get currencyNameHkd => 'Honkongas dolārs';

  @override
  String get currencyNameTwd => 'Taivānas jaunais dolārs';

  @override
  String get currencyNameLkr => 'Šrilankas rūpija';

  @override
  String get currencyNameNpr => 'Nepālas rūpija';

  @override
  String get currencyNameBdt => 'Bangladešas taka';

  @override
  String get currencyNamePkr => 'Pakistānas rūpija';

  @override
  String get currencyNameKhr => 'Kambodžas riels';

  @override
  String get currencyNameLak => 'Laosas kips';

  @override
  String get currencyNameMmk => 'Mjanmas kjats';

  @override
  String get currencyNameMnt => 'Mongolijas tugriks';

  @override
  String get currencyNameMop => 'Makao pataka';

  @override
  String get currencyNameBnd => 'Brunejas dolārs';

  @override
  String get currencyNameMvr => 'Maldīvijas rūfija';

  @override
  String get currencyNameBtn => 'Butānas ngultrums';

  @override
  String get currencyNameKzt => 'Kazahstānas tenge';

  @override
  String get currencyNameUzs => 'Uzbekistānas sums';

  @override
  String get currencyNameKgs => 'Kirgizstānas soms';

  @override
  String get currencyNameTjs => 'Tadžikistānas somons';

  @override
  String get currencyNameAzn => 'Azerbaidžānas manats';

  @override
  String get currencyNameAmd => 'Armēnijas drams';

  @override
  String get currencyNameAed => 'Apvienoto Arābu Emirātu dirhēms';

  @override
  String get currencyNameSar => 'Saūda Arābijas riāls';

  @override
  String get currencyNameQar => 'Kataras riāls';

  @override
  String get currencyNameOmr => 'Omānas riāls';

  @override
  String get currencyNameKwd => 'Kuveitas dinārs';

  @override
  String get currencyNameBhd => 'Bahreinas dinārs';

  @override
  String get currencyNameJod => 'Jordānas dinārs';

  @override
  String get currencyNameIls => 'Izraēlas šekelis';

  @override
  String get currencyNameLbp => 'Libānas mārciņa';

  @override
  String get currencyNameIqd => 'Irākas dinārs';

  @override
  String get currencyNameZar => 'Dienvidāfrikas rends';

  @override
  String get currencyNameEgp => 'Ēģiptes mārciņa';

  @override
  String get currencyNameMad => 'Marokas dirhēms';

  @override
  String get currencyNameTnd => 'Tunisijas dinārs';

  @override
  String get currencyNameDzd => 'Alžīrijas dinārs';

  @override
  String get currencyNameKes => 'Kenijas šiliņš';

  @override
  String get currencyNameTzs => 'Tanzānijas šiliņš';

  @override
  String get currencyNameUgx => 'Ugandas šiliņš';

  @override
  String get currencyNameRwf => 'Ruandas franks';

  @override
  String get currencyNameEtb => 'Etiopijas birs';

  @override
  String get currencyNameGhs => 'Ganas sedi';

  @override
  String get currencyNameNgn => 'Nigērijas naira';

  @override
  String get currencyNameXof => 'Rietumāfrikas CFA franks';

  @override
  String get currencyNameXaf => 'Centrālāfrikas CFA franks';

  @override
  String get currencyNameMur => 'Maurīcijas rūpija';

  @override
  String get currencyNameScr => 'Seišelu salu rūpija';

  @override
  String get currencyNameNad => 'Namībijas dolārs';

  @override
  String get currencyNameBwp => 'Botsvanas pula';

  @override
  String get currencyNameZmw => 'Zambijas kvača';

  @override
  String get currencyNameMzn => 'Mozambikas metikals';

  @override
  String get currencyNameAoa => 'Angolas kvanza';

  @override
  String get currencyNameMga => 'Madagaskaras ariari';

  @override
  String get currencyNameCve => 'Kaboverdes eskudo';

  @override
  String get currencyNameGmd => 'Gambijas dalasi';

  @override
  String get currencyNameNzd => 'Jaunzēlandes dolārs';

  @override
  String get currencyNameFjd => 'Fidži dolārs';

  @override
  String get currencyNameXpf => 'CFP franks';

  @override
  String get currencyNameWst => 'Samoa tala';

  @override
  String get currencyNameVuv => 'Vanuatu vatu';

  @override
  String get currencyNameTop => 'Tongas paanga';

  @override
  String get currencyNamePgk => 'Papua-Jaungvinejas kina';

  @override
  String get expenseCategoryFood => 'Ēdiens';

  @override
  String get expenseCategoryGroceries => 'Pārtika';

  @override
  String get expenseCategoryFuel => 'Degviela';

  @override
  String get expenseCategoryTransport => 'Transports';

  @override
  String get expenseCategoryAccommodation => 'Naktsmītne';

  @override
  String get expenseCategoryActivities => 'Aktivitātes';

  @override
  String get expenseCategoryTickets => 'Biļetes';

  @override
  String get expenseCategoryShopping => 'Iepirkšanās';

  @override
  String get expenseCategoryParty => 'Ballīte';

  @override
  String get expenseCategoryParking => 'Stāvvieta';

  @override
  String get expenseCategoryOther => 'Cits';

  @override
  String get shellTripAlreadyInListOpened => 'Ceļojums jau ir tavā sarakstā. Atvēru to tev.';

  @override
  String get shellJoinedTripFromInviteLink => 'Veiksmīgi pievienojies ceļojumam no saites.';

  @override
  String get shellFailedToOpenInviteLink => 'Neizdevās atvērt ielūguma saiti.';

  @override
  String get shellFailedToOpenFriendLink => 'Neizdevās atvērt drauga saiti.';

  @override
  String get shellTripInviteTitle => 'Ceļojuma ielūgums';

  @override
  String get shellNoAction => 'Nē';

  @override
  String get shellYesAction => 'Jā';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Šo ceļojumu drīkst dzēst tikai izveidotājs.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Dzēst var tikai aktīvus ceļojumus.';

  @override
  String shellDeleteTriplabelAllowedOnlyBeforeAnyExpensesAdded(Object tripLabel) {
    return 'Dzēst \"$tripLabel\"? Tas ir atļauts tikai pirms ceļojumam pievienoti izdevumi.';
  }

  @override
  String get shellTripDeleted => 'Ceļojums izdzēsts.';

  @override
  String get shellFailedToDeleteTrip => 'Neizdevās izdzēst ceļojumu.';

  @override
  String get shellFailedToLoadNotifications => 'Neizdevās ielādēt paziņojumus.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Jauns paziņojums: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Neizdevās atjaunot paziņojumus.';

  @override
  String get shellMarkAllAsReadAction => 'Atzīmēt visu kā lasītu';

  @override
  String get shellNewSection => 'Jaunie';

  @override
  String get shellEarlierSection => 'Iepriekšējie';

  @override
  String get shellShowMoreEarlierAction => 'Rādīt vairāk iepriekšējos';

  @override
  String get shellLoadingMore => 'Ielādē vēl...';

  @override
  String get shellLoadMoreNotificationsAction => 'Ielādēt vēl paziņojumus';

  @override
  String get shellTripNoLongerAvailable => 'Šis ceļojums vairs nav pieejams.';

  @override
  String get shellFailedToOpenTrip => 'Neizdevās atvērt ceļojumu.';

  @override
  String get pushExpenseNotFound => 'Šī izdevuma ceļojumā vairs nav.';

  @override
  String get shellYesterday => 'Vakar';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Tu jau esi ceļojuma \"$tripName\" dalībnieks. Atvērt šo ceļojumu tagad?\n\nUzaicināja: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Vai tiešām pievienoties ceļojumam \"$tripName\"?\n\nUzaicināja: $inviterName';
  }

  @override
  String tripsSelectedImage(Object arg1) {
    return 'Izvēlētais attēls: $arg1';
  }

  @override
  String get tripsTripImageAlreadySet => 'Tripa attēls jau ir iestatīts.';

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Ceļojums izveidots, bet attēla augšupielāde neizdevās.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Ceļojums izveidots, bet attēla augšupielāde neizdevās: $arg1';
  }

  @override
  String get tripsJoinTripViaInvite => 'Pievienoties ceļojumam ar ielūgumu';

  @override
  String get tripsTotalTrips => 'Ceļojumi kopā';

  @override
  String get tripsTotalSpent => 'Kopā iztērēts';

  @override
  String get tripsMixedCurrencies => 'Jauktas valūtas';

  @override
  String get tripsShowActive => 'Rādīt aktīvos';

  @override
  String get tripsSeeAll => 'Skatīt visus';

  @override
  String get tripsGridView => 'Režģa skats';

  @override
  String get tripsListView => 'Saraksta skats';

  @override
  String get tripsAddNewTrip => 'Pievienot ceļojumu';

  @override
  String get tripsLoadMore => 'Ielādēt vēl';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return 'Dzēst \"$arg1\"? Tas ir atļauts tikai pirms ceļojumam pievienoti izdevumi.';
  }

  @override
  String get tripsTripDates => 'Ceļojuma datumi';

  @override
  String get tripsFrom => 'No';

  @override
  String get tripsSelectDate => 'Izvēlies datumu';

  @override
  String get tripsTo => 'Līdz';

  @override
  String get tripsMainCurrency => 'Galvenā valūta';

  @override
  String get tripsSelectStartDate => 'Izvēlies, kad ceļojums sākas.';

  @override
  String get tripsEndDateOptional => 'Nav obligāti';

  @override
  String get tripsClearEndDate => 'Noņemt beigu datumu';

  @override
  String get tripsTripEndDateMustBeOnOrAfterStartDate => 'Ceļojuma beigu datumam jābūt vienādam vai vēlākam par sākuma datumu.';

  @override
  String get tripsTripPeriodFormatIsInvalidPleasePickDatesAgain => 'Ceļojuma perioda formāts nav derīgs. Izvēlies datumus vēlreiz.';

  @override
  String get tripsYouAreAlreadyAMemberOfThisTrip => 'Tu jau esi šī ceļojuma dalībnieks.';

  @override
  String get tripsJoinedTripSuccessfully => 'Veiksmīgi pievienojies ceļojumam.';

  @override
  String get tripsFailedToJoinTripFromInvite => 'Neizdevās pievienoties ceļojumam no ielūguma.';

  @override
  String get tripsJoinTrip => 'Pievienoties ceļojumam';

  @override
  String get tripsPasteInviteLinkOrInviteToken => 'Ielīmē ielūguma saiti vai ielūguma tokenu.';

  @override
  String get tripsHttpsInviteNorthSeaAbc123def4 => 'https://.../?invite=north-sea-abc123def4';

  @override
  String get tripsEnterAValidInviteLinkOrToken => 'Ievadi derīgu ielūguma saiti vai tokenu.';

  @override
  String get tripsClipboardIsEmpty => 'Starpliktuve ir tukša.';

  @override
  String get tripsPaste => 'Ielīmēt';

  @override
  String get tripsJoin => 'Pievienoties';

  @override
  String get workspaceTripMembers => 'Ceļojuma dalībnieki';

  @override
  String get workspaceFailedToLoadFriends => 'Neizdevās ielādēt draugus.';

  @override
  String get workspaceFailedToGenerateInviteLink => 'Neizdevās izveidot ielūguma saiti.';

  @override
  String get workspaceInviteLink => 'Ielūguma saite';

  @override
  String get workspaceGeneratingInviteLink => 'Veido ielūguma saiti...';

  @override
  String get workspaceInviteLinkUnavailable => 'Ielūguma saite nav pieejama.';

  @override
  String get workspaceCopyInviteLink => 'Kopēt ielūguma saiti';

  @override
  String get workspaceInviteLinkCopied => 'Ielūguma saite nokopēta.';

  @override
  String workspaceExpiresUtc(Object arg1) {
    return 'Derīga līdz: $arg1 UTC';
  }

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'Draugu saraksts ir tukšs. Vispirms pievieno draugus.';

  @override
  String get workspaceSettle => 'Norēķini';

  @override
  String get workspaceOwesToTheGroup => 'Parādā grupai';

  @override
  String get workspaceGetsBackFromGroup => 'Jāsaņem nauda no grupas';

  @override
  String get workspaceShowingTop4ByBalanceDifference => 'Rādīti 4 dalībnieki ar lielāko atlikumu starpību.';

  @override
  String get workspaceOpenFlow => 'Detaļas';

  @override
  String get workspaceFriend => 'Draugs';

  @override
  String get workspaceSettlementTransfer => 'Norēķina pārskaitījums';

  @override
  String get workspaceCompleted => 'Pabeigts';

  @override
  String get workspaceWaitingForConfirmation => 'Gaida apstiprinājumu';

  @override
  String get workspaceWaitingForPayment => 'Gaida maksājumu';

  @override
  String get workspaceActionNeeded => 'Nepieciešama darbība';

  @override
  String workspacePaymentSToMarkAsSentToConfirmAsReceived(Object arg1, Object arg2) {
    return 'Maksājumi, kas jāatzīmē kā nosūtīti: $arg1; jāapstiprina kā saņemti: $arg2.';
  }

  @override
  String get workspaceReadyToSettle => 'Gatavi norēķiniem';

  @override
  String get workspaceAllMembersAreReadyYouCanStartSettlements => 'Visi dalībnieki gatavi. Var sākt norēķinus.';

  @override
  String get workspaceWaitingForEveryoneToMarkReady => 'Gaidām, kamēr visi atzīmē gatavību.';

  @override
  String get workspaceIMReady => 'Esmu gatavs/-a';

  @override
  String get workspaceConfirmThatYouAddedAllYourExpenses => 'Apstiprini, ka visi tavi izdevumi ir pievienoti.';

  @override
  String get workspaceFinishButtonUnlocksOnceEveryoneMarksReady => 'Poga aktivizēsies, kad visi atzīmēs gatavību.';

  @override
  String get workspaceGetsBackFromTheGroup => 'Jāsaņem nauda no grupas';

  @override
  String get workspaceSettledWithTheGroup => 'Norēķināts ar grupu';

  @override
  String get workspaceTotalPaid => 'Kopā samaksāts';

  @override
  String get workspaceTotalOwes => 'Kopā parādā';

  @override
  String get workspaceTransactionHistory => 'Transakciju vēsture';

  @override
  String get workspaceNoTransactionsYetForThisMember => 'Šim dalībniekam vēl nav transakciju.';

  @override
  String workspaceSettlements(Object arg1) {
    return 'Norēķini: $arg1';
  }

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Pirms norēķinu sākšanas visiem dalībniekiem jāatzīmē gatavība.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Tu atzīmēji sevi kā gatavu norēķiniem.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Gatavības atzīme noņemta.';

  @override
  String get workspaceReminderSent => 'Atgādinājums nosūtīts.';

  @override
  String get workspaceInviteLinkOrAddFromFriends => 'Ielūguma saite vai pievienošana no draugiem';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Šo ceļojumu drīkst labot tikai izveidotājs.';

  @override
  String get workspaceTripUpdated => 'Ceļojums atjaunināts.';

  @override
  String get workspaceFailedToUpdateTrip => 'Neizdevās atjaunināt ceļojumu.';

  @override
  String get workspaceNoMembersSelectedYet => 'Neviens dalībnieks vēl nav izvēlēts.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Nav interneta. Izdevums tiks saglabāts bez čeka attēla.';

  @override
  String get workspaceRandomPicker => 'Izloze';

  @override
  String get workspaceCurrency => 'Valūta';

  @override
  String get workspaceCategory => 'Kategorija';

  @override
  String get workspaceCustomCategory => 'Sava kategorija';

  @override
  String get workspaceCategoryName => 'Kategorijas nosaukums';

  @override
  String get workspaceApartmentRentParkingEtc => 'Dzīvokļa īre, stāvvieta u.c.';

  @override
  String get workspaceEnterACustomCategory => 'Ievadi savu kategoriju.';

  @override
  String get workspacePickAnExpenseCategory => 'Izvēlies izdevuma kategoriju.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'Kategorijai jābūt vismaz 2 rakstzīmēm.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'Kategorija var būt līdz 64 rakstzīmēm.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'Procentu sadalei jāsummējas līdz 100%.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Katram dalībniekam daļu skaitam jābūt lielākam par 0.';

  @override
  String get workspaceTotalAmount => 'Kopējā summa';

  @override
  String get workspaceOriginal => 'Sākotnēji';

  @override
  String get workspaceTotalCost => 'Kopējās izmaksas';

  @override
  String workspaceStarted(Object arg1) {
    return 'Sākts $arg1';
  }

  @override
  String workspaceEnded(Object arg1) {
    return 'Noslēgts $arg1';
  }

  @override
  String get workspaceArchivedTrip => 'Arhivēts ceļojums';

  @override
  String get workspaceActiveTrip => 'Aktīvs ceļojums';

  @override
  String get workspaceMemberProfile => 'Dalībnieka profils';

  @override
  String get workspaceTripOwner => 'Ceļojuma īpašnieks';

  @override
  String get workspaceMember => 'Dalībnieks';

  @override
  String get workspaceReadyForSettlement => 'Gatavs norēķiniem';

  @override
  String get workspaceNotReadyForSettlement => 'Nav gatavs norēķiniem';

  @override
  String get workspaceBankDetails => 'Bankas dati';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'IBAN un izmaksu dati šeit tiks pievienoti nākamajā atjauninājumā.';

  @override
  String get workspacePaymentDetails => 'Maksājumu dati';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Šis dalībnieks vēl nav pievienojis izmaksu datus.';

  @override
  String get workspaceBankTransfer => 'Bankas pārskaitījums';

  @override
  String get workspaceHolder => 'Turētājs';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'Neizdevās atvērt maksājuma saiti.';

  @override
  String get workspaceTripActivity => 'Ceļojuma aktivitāte';

  @override
  String get workspacePaidExpenses => 'Apmaksāti izdevumi';

  @override
  String get workspacePaidTotal => 'Apmaksāts kopā';

  @override
  String get workspaceInvolvedIn => 'Iesaistīts';

  @override
  String get workspaceCurrentTrip => 'Pašreizējais trips';

  @override
  String get workspaceCommonTrips => 'Kopīgie ceļojumi';

  @override
  String get workspaceLoadingCommonTrips => 'Ielādē kopīgos ceļojumus…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Kopīgi ceļojumi vēl nav atrasti.';

  @override
  String get workspaceCouldNotLoadAllCommonTripsShowingCurrentOne => 'Neizdevās ielādēt visus kopīgos ceļojumus. Tiek rādīts pašreizējais ceļojums.';

  @override
  String get workspaceMembers => 'dalībnieki';

  @override
  String get workspaceExpense => 'Izdevums';

  @override
  String get workspacePaid => 'apmaksāja';

  @override
  String get workspaceLoadingMoreExpenses => 'Ielādē vēl izdevumus...';

  @override
  String get workspaceScrollDownToLoadMore => 'Ritini uz leju, lai ielādētu vairāk';

  @override
  String get workspaceTripFinished => 'Trip pabeigts';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'Norēķini šim tripam ir atvērti.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Pabeidz trip, lai sāktu norēķinus.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 atzīmēja pārskaitījumu kā nosūtītu.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Gaida, kad $arg1 atzīmēs kā apmaksātu.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 apstiprināja maksājuma saņemšanu.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Gaida, kad $arg1 apstiprinās.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Visi trip norēķini ir pilnībā pabeigti.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Gala stāvoklis, kad visi pārskaitījumi apstiprināti.';

  @override
  String get workspaceSettlementFlow => 'Norēķina plūsma';

  @override
  String get workspaceActions => 'Darbības';

  @override
  String get workspaceQuickPay => 'Ātrais maksājums';

  @override
  String get workspacePayWithRevolut => 'Maksāt ar Revolut';

  @override
  String get workspacePayWithPaypal => 'Maksāt ar PayPal';

  @override
  String get workspacePayWithWise => 'Maksāt ar Wise';

  @override
  String get workspaceTransferIsConfirmed => 'Pārskaitījums ir apstiprināts.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Gaida, kad otrs dalībnieks pabeigs nākamo soli.';

  @override
  String get workspaceSendReminder => 'Nosūtīt atgādinājumu';

  @override
  String get workspaceInProgress => 'Procesā';

  @override
  String get workspaceTimeUnknown => 'Laiks nav zināms';

  @override
  String get workspaceRemind => 'Atgādināt';

  @override
  String get workspaceYourPosition => 'Tava pozīcija';

  @override
  String get workspaceRecentActivity => 'Pēdējās aktivitātes';

  @override
  String get workspaceNoRecentActivityYet => 'Pagaidām nav nesenu aktivitāšu.';

  @override
  String get workspaceAddAtLeastOneMemberToStartSplittingExpenses => 'Pievieno vismaz vienu dalībnieku, lai sāktu dalīt izdevumus.';

  @override
  String get workspaceMarkYourselfReadyToSettleAfterAddingAllYourExpenses => 'Atzīmē sevi kā gatavu norēķiniem, kad esi pievienojis visus izdevumus.';

  @override
  String workspaceWaitingForMemberSToMarkReady(Object arg1) {
    return 'Dalībnieki, kuri vēl nav atzīmējuši gatavību: $arg1.';
  }

  @override
  String get workspaceAllMembersAreReadyYouCanFinishTheTripAnd => 'Visi dalībnieki ir gatavi. Vari pabeigt ceļojumu un sākt norēķinus.';

  @override
  String get workspaceAllMembersAreReadyWaitingForTheTripOwnerTo => 'Visi dalībnieki ir gatavi. Gaida, kad ceļojuma veidotājs sāks norēķinus.';

  @override
  String workspaceSettlementInProgressConfirmed(Object arg1, Object arg2) {
    return 'Norēķini procesā: apstiprināti $arg1/$arg2.';
  }

  @override
  String get workspaceNoActionsPendingThisTripIsSettled => 'Nav gaidošu darbību. Šis ceļojums ir noslēgts.';

  @override
  String get workspaceNoActionsNeededRightNow => 'Pašlaik darbības nav nepieciešamas.';

  @override
  String workspaceYouShouldReceive(Object arg1) {
    return 'Tev jāsaņem $arg1.';
  }

  @override
  String workspaceYouShouldPay(Object arg1) {
    return 'Tev jāsamaksā $arg1.';
  }

  @override
  String get workspaceYouAreCurrentlySettledInThisTrip => 'Šobrīd šajā ceļojumā esi norēķinājies.';

  @override
  String get workspaceUnknownTime => 'Nezināms laiks';

  @override
  String get workspaceJustNow => 'Tikko';

  @override
  String workspaceMinAgo(Object arg1) {
    return 'Pirms $arg1 min';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return 'Pirms $arg1 h';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return 'Pirms $arg1 d';
  }

  @override
  String get friendsRemoveFriend => 'Noņemt draugu';

  @override
  String get friendsRemoveThisFriend => 'Noņemt šo draugu?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 tiks noņemts no tavas draugu listes. Vēlāk varēsi viņu pievienot atkal.';
  }

  @override
  String get friendsContinue => 'Turpināt';

  @override
  String get friendsFriendRemoved => 'Draugs noņemts.';

  @override
  String get friendsCouldNotRemoveFriend => 'Neizdevās noņemt draugu.';

  @override
  String get friendsFriendProfile => 'Drauga profils';

  @override
  String get friendsMoreActions => 'Vairāk darbību';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Šis draugs vēl nav pievienojis izmaksu datus.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'Pašlaik neizdevās ielādēt kopīgos ceļojumus.';

  @override
  String get friendsFinished => 'Pabeigts';

  @override
  String friendsTrip(Object arg1) {
    return 'Trips #$arg1';
  }

  @override
  String friendsMembers(Object arg1) {
    return 'Dalībnieki: $arg1';
  }

  @override
  String get friendsNoDate => 'Nav datuma';

  @override
  String get friendsIncomingRequests => 'SAŅEMTIE PIEPRASĪJUMI';

  @override
  String get friendsSentInvites => 'NOSŪTĪTIE UZAICINĀJUMI';

  @override
  String get friendsMyFriends => 'MANI DRAUGI';

  @override
  String get friendsRequests => 'Pieprasījumi';

  @override
  String get friendsIncoming => 'Saņemtie';

  @override
  String get friendsIncomingRequestSubtitle => 'vēlas būt draugos';

  @override
  String get friendsOutgoingInviteSubtitle => 'Uzaicinājums nosūtīts';

  @override
  String get friendsNoPendingActivity => 'Nav draugu pieprasījumu';

  @override
  String friendsInviteSentTo(Object arg1) {
    return 'Uzaicinājums nosūtīts lietotājam $arg1.';
  }

  @override
  String get friendsNoIncomingRequests => 'Nav saņemtu pieprasījumu';

  @override
  String get friendsDecline => 'Noraidīt';

  @override
  String get friendsAccept => 'Apstiprināt';

  @override
  String get friendsNoSentInvites => 'Nav nosūtītu uzaicinājumu';

  @override
  String get friendsNoFriendsYet => 'Draugu vēl nav';

  @override
  String get friendsScrollDownToLoadMoreFriends => 'Ritini uz leju, lai ielādētu vēl draugus.';

  @override
  String get friendsUser => 'Lietotājs';

  @override
  String get friendsSearchUsers => 'Meklēt lietotājus';

  @override
  String get friendsFindByNameOrEmailAndSendInvite => 'Meklē pēc vārda vai e-pasta un nosūti uzaicinājumu';

  @override
  String get friendsScanQr => 'Skenēt QR';

  @override
  String get friendsScanAnotherUserToAddFriend => 'Noskenē cita lietotāja QR, lai pievienotu draugu';

  @override
  String get friendsMyQr => 'Mans QR';

  @override
  String get friendsShowOrShareYourQrCode => 'Parādi vai nošēro savu QR kodu';

  @override
  String get friendsScanFriendQrTitle => 'Skenēt drauga QR';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Novieto drauga QR kodu rāmī';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Paturi QR kodu rāmī';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return 'Pievienot $arg1 draugos?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 saņems tavu drauga uzaicinājumu.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return 'Apstiprināt $arg1 drauga pieprasījumu?';
  }

  @override
  String get friendsMyFriendQrTitle => 'Mans drauga QR';

  @override
  String get friendsOpenFriendsScanQrOnAnotherPhoneAndScanThisCode => 'Noskenē šo QR vai nošēro saiti, lai mani pievienotu Splyto draugos.';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Pievieno mani Splyto draugos.';

  @override
  String get friendsTripSplitFriendCode => 'Splyto drauga saite';

  @override
  String get shareAction => 'Kopīgot';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'QR kods nav derīgs drauga kods.';

  @override
  String get friendsYouCannotAddYourself => 'Tu nevari pievienot pats sevi.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Šis lietotājs jau ir tavā draugu sarakstā.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'Uzaicinājums šim lietotājam jau ir nosūtīts.';

  @override
  String get friendsFriendRequestProcessed => 'Drauga pieprasījums apstrādāts.';

  @override
  String get friendsFailedToProcessFriendQr => 'Neizdevās apstrādāt drauga QR.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Neizdevās ielādēt tavu profilu.';

  @override
  String get friendsMyProfile => 'Mans profils';

  @override
  String get friendsUnexpectedErrorLoadingFriends => 'Negaidīta kļūda ielādējot draugus.';

  @override
  String get friendsFriendAdded => 'Draugs pievienots.';

  @override
  String get friendsRequestDeclined => 'Pieprasījums noraidīts.';

  @override
  String get friendsFailedToUpdateRequest => 'Neizdevās atjaunināt pieprasījumu.';

  @override
  String get friendsCancelInvite => 'Atcelt uzaicinājumu';

  @override
  String friendsCancelInviteTo(Object arg1) {
    return 'Atcelt uzaicinājumu lietotājam $arg1?';
  }

  @override
  String get friendsKeep => 'Atstāt';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Uzaicinājums lietotājam $arg1 atcelts.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Neizdevās atcelt uzaicinājumu.';

  @override
  String get analyticsOther => 'Pārējās';

  @override
  String get analyticsSelectATripForAnalytics => 'Izvēlies ceļojumu analītikai';

  @override
  String analyticsMembers(Object arg1, Object arg2, Object arg3, Object arg4) {
    return '$arg1 • Dalībnieki: $arg2 • $arg3 • $arg4';
  }

  @override
  String get analyticsDailySpending => 'Dienas tēriņi';

  @override
  String get analyticsMyDaily => 'Mani dienas izdevumi';

  @override
  String get analyticsGroupDaily => 'Grupas dienas izdevumi';

  @override
  String get analyticsByMember => 'Pēc dalībnieka';

  @override
  String get analyticsShowLess => 'Rādīt mazāk';

  @override
  String get analyticsByCategory => 'Pa kategorijām';

  @override
  String get analyticsQuickInsights => 'Ātrie ieskati';

  @override
  String analyticsBiggestExpense(Object arg1, Object arg2) {
    return 'Lielākā kategorija: $arg1 ($arg2)';
  }

  @override
  String analyticsTopSpender(Object arg1, Object arg2) {
    return 'Lielākais tērētājs: $arg1 ($arg2)';
  }

  @override
  String analyticsHighestGroupDay(Object arg1, Object arg2) {
    return 'Lielākais grupas tēriņš: $arg1 ($arg2)';
  }

  @override
  String get analyticsNoDates => 'Nav datumu';

  @override
  String get friendsSearchFailedTryAgain => 'Meklēšana neizdevās. Mēģini vēlreiz.';

  @override
  String get friendsFailedToSendInvite => 'Neizdevās nosūtīt uzaicinājumu.';

  @override
  String get friendsAddFriend => 'Pievienot draugu';

  @override
  String get friendsSearchByNameOrEmail => 'Meklēt pēc vārda vai e-pasta';

  @override
  String get friendsTypeAtLeast2CharactersToSearch => 'Ievadi vismaz 2 simbolus, lai meklētu.';

  @override
  String get friendsNoUsersFound => 'Lietotāji nav atrasti';

  @override
  String get friendsInviteAction => 'Uzaicināt';

  @override
  String get workspacePaidForGroup => 'Apmaksāts grupai';

  @override
  String workspacePaidForGroupDate(Object arg1) {
    return 'Apmaksāts grupai • $arg1';
  }

  @override
  String get workspaceShareOfExpense => 'Dalība izdevumā';

  @override
  String workspaceShareOfExpenseDate(Object arg1) {
    return 'Dalība izdevumā • $arg1';
  }

  @override
  String get paymentHolderNameCopied => 'Turētāja vārds nokopēts.';

  @override
  String get paymentIbanCopied => 'IBAN nokopēts.';

  @override
  String get paymentSwiftCopied => 'SWIFT nokopēts.';

  @override
  String get paymentRevtagCopied => 'Revtag nokopēts.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Neizdevās nokopēt starpliktuvē.';

  @override
  String get paymentCopied => 'Nokopēts.';

  @override
  String get paymentRequestAction => 'Pieprasīt maksājumu';

  @override
  String get paymentRecordAction => 'Reģistrēt maksājumu';

  @override
  String get paymentRequestSheetTitle => 'Pieprasīt maksājumu';

  @override
  String get paymentRecordSheetTitle => 'Reģistrēt maksājumu';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Pieprasi lietotājam $arg1 samaksāt summu, ko viņš tev pašlaik ir parādā.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Izmanto šo pēc tam, kad samaksāji lietotājam $arg1 ārpus Splyto. Viņš apstiprinās saņemšanu.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Maksimāli $arg1';
  }

  @override
  String get paymentNoteHint => 'Bankas pārskaitījums, Revolut, skaidra nauda...';

  @override
  String get paymentAmountPositiveError => 'Summai jābūt lielākai par nulli.';

  @override
  String get paymentAmountTooHighError => 'Summa nedrīkst pārsniegt atlikušo parādu.';

  @override
  String get paymentRequestCreated => 'Maksājuma pieprasījums nosūtīts.';

  @override
  String get paymentRecordedWaiting => 'Maksājums reģistrēts. Gaida apstiprinājumu.';

  @override
  String get paymentConfirmTitle => 'Apstiprināt maksājumu';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Apstiprini, ka saņēmi $arg1 no $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Maksājums apstiprināts.';

  @override
  String get paymentCancelRecordTitle => 'Atcelt maksājuma ierakstu';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'Atcelt ierakstu par tavu $arg1 maksājumu personai $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Maksājuma ieraksts atcelts.';

  @override
  String get paymentNotReceivedTitle => 'Maksājums nav saņemts';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'Atzīmēt $arg1 maksājumu no $arg2 kā nesaņemtu?';
  }

  @override
  String get paymentMarkedNotReceived => 'Maksājums atzīmēts kā nesaņemts.';

  @override
  String get paymentActivityTitle => 'Maksājumu aktivitāte';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Atvērti maksājumu pieprasījumi: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Maksājumi, kas gaida apstiprinājumu: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Reģistrētie maksājumi';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 pieprasīja maksājumu no $arg2';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 samaksāja lietotājam $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Maksājums pieprasīts';

  @override
  String get paymentAwaitingConfirmationStatus => 'Gaida apstiprinājumu';

  @override
  String get paymentReviewRequestAction => 'Apskatīt pieprasījumu';

  @override
  String get paymentViewDetailsAction => 'Maksājuma rekvizīti';

  @override
  String get paymentMarkPaidAction => 'Esmu samaksājis';

  @override
  String get paymentDeclineAction => 'Noraidīt';

  @override
  String get paymentRequestReviewTitle => 'Maksājuma pieprasījums';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 pieprasīja no tevis $arg2. Samaksā ārpus Splyto un pēc tam atzīmē kā samaksātu.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Atzīmēt kā samaksātu?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Apstiprini tikai pēc tam, kad esi samaksājis $arg1 lietotājam $arg2 ārpus Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Atzīmēts kā samaksāts. Gaida apstiprinājumu.';

  @override
  String get paymentRequestCancelTitle => 'Atcelt maksājuma pieprasījumu?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Atcelt savu $arg1 pieprasījumu lietotājam $arg2?';
  }

  @override
  String get paymentRequestCancelled => 'Maksājuma pieprasījums atcelts.';

  @override
  String get paymentRequestDeclineTitle => 'Noraidīt maksājuma pieprasījumu?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Noraidīt $arg2 maksājuma pieprasījumu par $arg1? Šī persona saņems paziņojumu.';
  }

  @override
  String get paymentRequestDeclined => 'Maksājuma pieprasījums noraidīts.';

  @override
  String get paymentPendingBeforeFinish => 'Pirms gala norēķina atrisini atvērtos maksājumu pieprasījumus un neapstiprinātos maksājumus.';

  @override
  String get paymentFinishBlockedByPending => 'Ceļojumu varēs pabeigt, kad būs atrisināti maksājumu pieprasījumi un neapstiprinātie maksājumi.';

  @override
  String get notificationPaymentRequestedTitle => 'Pieprasīts maksājums';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 pieprasīja no tevis $arg2.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Tu saņēmi maksājuma pieprasījumu.';

  @override
  String get notificationPaymentRequestSentTitle => 'Pieprasītais maksājums nosūtīts';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 atzīmēja tavu $arg2 maksājuma pieprasījumu kā samaksātu.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Tavs maksājuma pieprasījums atzīmēts kā samaksāts.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Maksājuma pieprasījums atcelts';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 atcēla $arg2 maksājuma pieprasījumu.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Maksājuma pieprasījums tika atcelts.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Maksājuma pieprasījums noraidīts';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 noraidīja tavu $arg2 maksājuma pieprasījumu.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Tavs maksājuma pieprasījums tika noraidīts.';

  @override
  String get notificationPaymentSentTitle => 'Maksājums atzīmēts kā nosūtīts';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 atzīmēja $arg2 kā samaksātu tev.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Maksājums tika atzīmēts kā nosūtīts tev.';

  @override
  String get notificationPaymentConfirmedTitle => 'Maksājums apstiprināts';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 apstiprināja, ka saņēma $arg2 no tevis.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Tavs maksājums tika apstiprināts.';

  @override
  String get notificationPaymentCancelledTitle => 'Maksājums atcelts';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 atcēla $arg2 maksājuma atzīmi.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Maksājuma atzīme tika atcelta.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Maksājums nav saņemts';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 atzīmēja $arg2 maksājumu kā nesaņemtu.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Maksājums tika atzīmēts kā nesaņemts.';

  @override
  String get quickStartTitle => 'Īsā pamācība';

  @override
  String get quickStartCreateTitle => 'Viens vai ar draugiem';

  @override
  String get quickStartCreateBody => 'Izveido ceļojumu sev vai grupai. Pievieno draugus ar saiti vai QR kodu un uzaicini viņus.';

  @override
  String get quickStartInviteTitle => 'Ceļo kopā vai vienatnē';

  @override
  String get quickStartInviteBody => 'Uzaicini draugus kopīgā ceļojumā vai sāc personīgo ceļojumu patstāvīgi.';

  @override
  String get quickStartExpenseTitle => 'Izdevumi dažādās valūtās';

  @override
  String get quickStartExpenseBody => 'Norādi, kurš maksāja un kā dalīt. Citas valūtas tiek konvertētas pēc pirkuma dienas kursa, pat ja pievieno vēlāk.';

  @override
  String get quickStartSettleTitle => 'Norēķinies vienkārši';

  @override
  String get quickStartSettleBody => 'Redzi, kurš kuram parādā, samaksā sev ērtā veidā un apstiprini to lietotnē.';

  @override
  String get quickStartAnalyticsTitle => 'Budžets un tēriņi';

  @override
  String get quickStartAnalyticsBody => 'Iestati budžetu ceļojumam vai grupai un redzi tēriņus pa kategorijām, ceļojumiem un dienām.';

  @override
  String get quickStartMapTitle => 'Saglabā savas vietas';

  @override
  String get quickStartMapBody => 'Pievieno apmeklētās pilsētas savai privātajai ceļojumu kartei. To redzi tikai tu.';

  @override
  String get quickStartLiveTitle => 'Atrodiet cits citu';

  @override
  String get quickStartLiveBody => 'Grupas ceļojumos kopīgo savu atrašanās vietu reāllaikā uz izvēlēto laiku. To redz ceļojuma dalībnieki, un vari apturēt jebkurā brīdī.';

  @override
  String get quickStartNext => 'Tālāk';

  @override
  String get quickStartBack => 'Atpakaļ';

  @override
  String get quickStartSkip => 'Izlaist';

  @override
  String get quickStartCreateAction => 'Izveidot ceļojumu';

  @override
  String get quickStartSignUpAction => 'Reģistrēties';

  @override
  String get quickStartClose => 'Aizvērt pamācību';

  @override
  String get quickStartSubtitle => 'Uzzini, kā lietot ceļojumus un izdevumus';

  @override
  String quickStartStep(int step, int total) {
    return '$step. solis no $total';
  }

  @override
  String get workspaceTripTotal => 'Ceļojuma kopsumma';

  @override
  String get workspacePersonalTotal => 'Kopā iztērēts';

  @override
  String get workspaceBalanceEven => 'Tavs atlikums ir izlīdzināts';

  @override
  String workspaceBalanceOwe(String amount) {
    return 'Tev jāmaksā $amount';
  }

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Tev jāsaņem $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Dalībnieki: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Meklēt izdevumus';

  @override
  String get workspaceExpensesToday => 'Šodien';

  @override
  String get workspaceClearSearch => 'Notīrīt meklēšanu';

  @override
  String get workspaceSearchLoadedHint => 'Meklēšana aptver ielādētos izdevumus. Ielādē vairāk, lai meklētu arī senākos.';

  @override
  String get workspaceNoExpenseMatches => 'Nav atbilstošu izdevumu';

  @override
  String get workspaceNoExpenseMatchesBody => 'Maini meklēto tekstu vai notīri meklēšanu, lai redzētu visus ielādētos izdevumus.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Pievieno pirmo izdevumu, lai sekotu saviem tēriņiem.';

  @override
  String get workspaceEmptyGroupExpenses => 'Pievieno pirmo kopīgo izdevumu, lai redzētu katra dalībnieka daļu.';

  @override
  String get workspaceLoadMoreExpenses => 'Ielādēt vairāk izdevumu';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Sākotnējā summa: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Komentāri: $count';
  }

  @override
  String get workspaceExpenseActions => 'Izdevuma darbības';

  @override
  String get workspaceLoadErrorTitle => 'Ceļojumu neizdevās ielādēt';

  @override
  String get workspaceCachedWarning => 'Redzami saglabātie dati. Tie var būt novecojuši.';

  @override
  String get workspaceActivityTab => 'Aktivitāte';

  @override
  String get workspaceLoadingTrip => 'Ielādē ceļojumu';

  @override
  String get workspaceRefreshFailed => 'Neizdevās atjaunināt';

  @override
  String get expenseDetailsTitle => 'Izdevuma detaļas';

  @override
  String get expenseQuickCategories => 'Ātrā kategoriju izvēle';

  @override
  String get expenseReceiptUploading => 'Augšupielādē čeku…';

  @override
  String get expenseReceiptUploadOnSave => 'Čeks tiks augšupielādēts, kad saglabāsi.';

  @override
  String get expenseCommentsLoadFailed => 'Komentārus neizdevās ielādēt. Mēģini vēlreiz.';

  @override
  String get expenseReplyAction => 'Atbildēt';

  @override
  String get expenseReplyHint => 'Raksti atbildi…';

  @override
  String expenseReplyTo(String name) {
    return 'Atbilde lietotājam $name';
  }

  @override
  String get balanceEmptyBody => 'Bilances parādīsies pēc izdevumu pievienošanas.';

  @override
  String get balanceAfterPayments => 'Bilancēs iekļauti apstiprinātie maksājumi.';

  @override
  String get balanceExpenseShare => 'Izdevumu daļa';

  @override
  String get balanceHistoryScope => 'Ielādētie izdevumi un apstiprinātie maksājumi. Sarakstā var nebūt visa ceļojuma vēsture.';

  @override
  String balancePaymentTo(String name) {
    return 'Maksājums saņēmējam $name';
  }

  @override
  String balancePaymentFrom(String name) {
    return 'Maksājums no $name';
  }

  @override
  String get settlementEmptyActive => 'Pirms noslēguma norēķiniem visiem jāatzīmē gatavība.';

  @override
  String get settlementEmptyClosed => 'Šim ceļojumam nav norādītu pārskaitījumu.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return 'Apstiprināti $count no $total pārskaitījumiem';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return 'Gatavi $count no $total dalībniekiem';
  }

  @override
  String get settlementMemberReady => 'Gatavs';

  @override
  String get settlementMemberNotReady => 'Vēl nav gatavs';

  @override
  String get settlementSuggested => 'Ieteiktais pārskaitījums';

  @override
  String get activityLoadFailed => 'Aktivitāti neizdevās atjaunot. Redzamie ieraksti var būt novecojuši.';

  @override
  String get activityMember => 'Ceļojuma dalībnieks';

  @override
  String get friendsEmptyBody => 'Atrodi draugu pēc vārda vai e-pasta vai izmanto QR kodu.';

  @override
  String get friendsDeclineAction => 'Noraidīt';

  @override
  String get friendsLoading => 'Ielādē draugus';

  @override
  String friendsCommonTripsCount(int count) {
    return 'Kopīgie ceļojumi: $count';
  }

  @override
  String get memberActivityScope => 'Dati par ielādētajiem izdevumiem; tie var neaptvert visu ceļojumu.';

  @override
  String get sharedTripsLoadedLimit => 'Parādīti līdz 20 kopīgajiem ceļojumiem.';

  @override
  String get memberRemoveTitle => 'Noņemt dalībnieku?';

  @override
  String memberRemoveBody(String name) {
    return 'Noņemt $name no šī ceļojuma? Tas iespējams tikai tad, ja dalībniekam nav izdevumu, norēķinu vai atlikuma.';
  }

  @override
  String get memberRemoveAction => 'Noņemt no ceļojuma';

  @override
  String memberRemoved(String name) {
    return '$name noņemts no ceļojuma.';
  }

  @override
  String get profilePaymentNotAdded => 'Vēl nav pievienoti';

  @override
  String get friendRelationshipLabel => 'Draugs';

  @override
  String get sharedTripsEmptyBody => 'Šeit būs redzami ceļojumi, kuros piedalāties abi.';

  @override
  String get analyticsAllTrips => 'Visi ceļojumi';

  @override
  String get analyticsByTrip => 'Pa ceļojumam';

  @override
  String get analyticsYourSpending => 'Tavi izdevumi';

  @override
  String get analyticsActiveArchived => 'Aktīvie un arhivētie ceļojumi';

  @override
  String get analyticsTrips => 'Ceļojumi';

  @override
  String get analyticsAveragePerTrip => 'Vidēji ceļojumā';

  @override
  String get analyticsPaidByMember => 'Samaksāts pa dalībniekiem';

  @override
  String get analyticsYouPaid => 'Tu samaksāji';

  @override
  String get analyticsYouGetBack => 'Tev jāsaņem';

  @override
  String get analyticsYouOwe => 'Tev jāmaksā';

  @override
  String get analyticsPaidForOthers => 'Samaksāji par citiem';

  @override
  String get analyticsOthersPaidForYou => 'Citi samaksāja par tevi';

  @override
  String get analyticsParticipants => 'Dalībnieki';

  @override
  String get analyticsYourCategories => 'Tavi izdevumi pa kategorijām';

  @override
  String get analyticsTripTotalByCategory => 'Ceļojuma kopsumma pa kategorijām';

  @override
  String get analyticsLargestShares => 'Manas lielākās izdevumu daļas';

  @override
  String get analyticsLargestExpenses => 'Lielākie izdevumi';

  @override
  String get analyticsSpendingByTrip => 'Tavi izdevumi pa ceļojumiem';

  @override
  String get analyticsEmptyTitle => 'Vēl nav izdevumu';

  @override
  String get analyticsEmptyBody => 'Pievieno izdevumus ceļojumam, un šeit redzēsi to pārskatu.';

  @override
  String get analyticsPeriodEmptyBody => 'Šajā skatā nav izdevumu. Izvēlies citu ceļojumu vai periodu.';

  @override
  String get analyticsLoadFailed => 'Neizdevās ielādēt pilnu izdevumu pārskatu. Mēģini vēlreiz.';

  @override
  String get analyticsLastLoaded => 'Redzams pēdējais veiksmīgi ielādētais pārskats.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izdevumi',
      one: '$count izdevums',
      zero: '$count izdevumu',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Ceļojuma darbības';

  @override
  String get editTripAction => 'Labot ceļojumu';

  @override
  String get deleteTripAction => 'Dzēst ceļojumu';

  @override
  String get inviteTripMembersAction => 'Uzaicināt dalībniekus';

  @override
  String get tripCoverPhoto => 'Vāka attēls';

  @override
  String get tripInviteLaterHint => 'Dalībniekus vari uzaicināt pēc ceļojuma izveides.';

  @override
  String get inviteClipboardFailed => 'Neizdevās piekļūt starpliktuvei. Mēģini vēlreiz.';

  @override
  String get friendInviteToTrip => 'Uzaicināt ceļojumā';

  @override
  String get friendChooseTrip => 'Izvēlies ceļojumu';

  @override
  String get friendNoInvitableTrips => 'Nav pieejamu ceļojumu. Draugus vari uzaicināt aktīvos grupas ceļojumos, kurus pārvaldi, ja viņi vēl nav dalībnieki un viņiem nav gaidoša uzaicinājuma.';

  @override
  String get friendTripInviteSent => 'Uzaicinājums nosūtīts.';

  @override
  String get friendTripUnavailable => 'Šī darbība ceļojumā vairs nav pieejama. Atjauno sarakstu un mēģini vēlreiz.';

  @override
  String get friendTripActionFailed => 'Neizdevās veikt darbību. Mēģini vēlreiz.';

  @override
  String get profileContactDescription => 'Radusies problēma, ir ieteikums vai jautājums par Splyto? Raksti mums e-pastā — labprāt palīdzēsim.';

  @override
  String get profileContactEmailAction => 'Rakstīt e-pastu';

  @override
  String get profileContactEmailUnavailable => 'Neizdevās atvērt e-pasta lietotni. Nokopē adresi un raksti mums no savas e-pasta lietotnes.';

  @override
  String get profilePrivacyPolicy => 'Privātuma politika';

  @override
  String get privacyLoadFailed => 'Neizdevās ielādēt privātuma politiku. Mēģiniet vēlreiz.';

  @override
  String get addReceiptAction => 'Pievienot čeku';

  @override
  String get receiptPickFailed => 'Neizdevās ielādēt čeku. Mēģini vēlreiz.';

  @override
  String get receiptPdfUnreadable => 'Neizdevās atvērt šo PDF. Tas var būt bojāts vai aizsargāts ar paroli.';

  @override
  String get receiptPdfTooLarge => 'Šis PDF ir par lielu. Izvēlies failu, kas mazāks par 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'No PDF pievienotās lapas: $added no $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Atjaunini Splyto';

  @override
  String get appUpdateRequiredBody => 'Šī Splyto versija vairs netiek atbalstīta. Atjaunini lietotni, lai turpinātu to lietot. Tavi ceļojumi un izdevumi ir drošībā.';

  @override
  String get appUpdateRecommendedBody => 'Ir pieejama jauna Splyto versija.';

  @override
  String get appUpdateRecommendedTitle => 'Pieejams atjauninājums';

  @override
  String get appUpdateAction => 'Atjaunināt';

  @override
  String get appUpdateLaterAction => 'Vēlāk';

  @override
  String get receiptPhotoAccessDenied => 'Iestatījumos atļauj Splyto piekļuvi kamerai vai fotoattēliem un mēģini vēlreiz.';

  @override
  String get receiptPhotoLabel => 'Čeka foto';

  @override
  String get replaceReceiptAction => 'Nomainīt čeku';

  @override
  String get removeReceiptAction => 'Noņemt čeku';

  @override
  String get restoreReceiptAction => 'Atjaunot iepriekšējo čeku';

  @override
  String get expenseSplitBetween => 'Sadalīt starp';

  @override
  String get expenseEditParticipants => 'Izvēlēties dalībniekus';

  @override
  String get expenseCustomSplit => 'Pielāgots sadalījums';

  @override
  String get expenseAdjustmentsLabel => 'Pielāgojumi';

  @override
  String get expenseAdjustmentFieldLabel => '+ vai −';

  @override
  String get expenseAdjustmentsHint => 'Pieskaiti vai atņem katram cilvēkam. Pārējais sadalās vienādi.';

  @override
  String get expenseAdjustmentsMustFit => 'Pielāgojumi nedrīkst pārsniegt kopsummu, un nevienam daļa nedrīkst būt mazāka par nulli.';

  @override
  String get expenseItemsLabel => 'Pozīcijas';

  @override
  String get expenseAddItem => 'Pievienot pozīciju';

  @override
  String get expenseRemoveItem => 'Noņemt pozīciju';

  @override
  String get expenseItemName => 'Pozīcija';

  @override
  String get expenseItemExtra => 'Nodoklis vai dzeramnauda';

  @override
  String get expenseItemExtraHint => 'Sadalās proporcionāli katra cilvēka pozīcijām.';

  @override
  String get expenseItemsPeople => 'Cilvēki';

  @override
  String get expenseItemsEntered => 'Ievadīts no čeka';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered no $total';
  }

  @override
  String get expenseItemList => 'Pozīciju saraksts';

  @override
  String expenseItemEach(String price) {
    return '$price gabalā';
  }

  @override
  String get expenseItemPriceEach => 'Cena gabalā';

  @override
  String get expenseItemQty => 'Daudz.';

  @override
  String get expenseNextItem => 'Nākamā pozīcija';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Pozīcijas $items + nodoklis vai dzeramnauda $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Līdz čeka summai trūkst $amount';
  }

  @override
  String expenseItemsOver(String amount) {
    return 'Par $amount vairāk nekā čeka summa';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atlikuši $count',
      one: 'Atlicis $count',
      zero: 'Atlikuši $count',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count no $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Kopā ar $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Vēl nav sadalīts';

  @override
  String get expenseItemsNextPerson => 'Nākamais cilvēks';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Visas pozīcijas sadalītas · $total';
  }

  @override
  String get expenseItemsExtraShort => 'Pēc daļām';

  @override
  String get expenseItemShared => 'Kopīgs';

  @override
  String get expenseItemsInvalid => 'Katrai pozīcijai vajag nosaukumu, summu un vismaz vienu cilvēku.';

  @override
  String expenseItemsTotal(String total) {
    return 'Kopā no pozīcijām: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Pozīcijām kopā jābūt $total.';
  }

  @override
  String get tripGuestAddAction => 'Pievienot cilvēku bez lietotnes';

  @override
  String get tripGuestNameLabel => 'Vārds';

  @override
  String get tripGuestAddHint => 'Viņam lietotne nav vajadzīga. Tu ievadi, ko viņš samaksāja, un atzīmē viņa maksājumus.';

  @override
  String get tripGuestBadge => 'Bez lietotnes';

  @override
  String get tripGuestRenameAction => 'Mainīt vārdu';

  @override
  String tripGuestAdded(String name) {
    return '$name pievienots';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Visa summa $amount sadalīta';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Vēl jāsadala $amount';
  }

  @override
  String expenseSplitOver(String amount) {
    return 'Par $amount vairāk nekā kopsumma';
  }

  @override
  String get profilePaymentSharingTitle => 'Rādīt maksājumu metodes manos ceļojumos';

  @override
  String get profilePaymentSharingDescription => 'Atļaut apstiprinātajiem dalībniekiem redzēt manas maksājumu metodes ceļojumos, kurus izveidoju vai kuriem pievienojos. Attiecas uz esošajiem un turpmākajiem ceļojumiem. Kopīgošanu vari izslēgt jebkurā brīdī, lai liegtu turpmāku piekļuvi.';

  @override
  String get memberPaymentDetailsNotShared => 'Maksājumu metodes nav kopīgotas vai pašlaik nav pieejamas.';

  @override
  String get homeTripInvitations => 'Ceļojumu ielūgumi';

  @override
  String get homeNoTripInvitations => 'Nav neatbildētu ceļojumu ielūgumu';

  @override
  String get homeInvitationsLoadFailed => 'Neizdevās ielādēt ielūgumus. Mēģiniet vēlreiz.';

  @override
  String get homeInvitationResponseFailed => 'Neizdevās atbildēt uz ielūgumu. Mēģiniet vēlreiz.';

  @override
  String get homeTripShareFailed => 'Neizdevās kopīgot ceļojumu. Mēģiniet vēlreiz.';

  @override
  String get settleStillToReceive => 'Vēl jāsaņem';

  @override
  String get settleStillToPay => 'Vēl jāsamaksā';

  @override
  String get settleEstimateCaption => 'Aprēķins pēc pašreizējiem izdevumiem. Summas līdz ceļojuma noslēgšanai var mainīties.';

  @override
  String get settleOutstandingCaption => 'Gaida pārskaitījumu vai saņemšanas apstiprinājumu.';

  @override
  String get settleWaitingForYou => 'Gaida tavu gatavības apstiprinājumu.';

  @override
  String get settleWhoPaysWhom => 'Kurš kam maksā';

  @override
  String get settlePreviewCaption => 'Priekšskatījums · gala summas pēc ceļojuma noslēgšanas';

  @override
  String get settleOpenPaymentCaption => 'Atver maksājumu, lai skatītu detaļas un pieejamās darbības.';

  @override
  String get settleStepReady => 'Gatavi';

  @override
  String get settleStepTripEnds => 'Ceļojums beidzas';

  @override
  String get settleStepPay => 'Maksājumi';

  @override
  String get settleEstimateBadge => 'aplēse';

  @override
  String get settleAddedAllMyExpenses => 'Visi mani izdevumi pievienoti';

  @override
  String get settleToYou => 'Tev';

  @override
  String get settleYouPaySection => 'Tu maksā';

  @override
  String get settleBetweenOthers => 'Starp citiem';

  @override
  String get settlePaysYou => 'maksā tev';

  @override
  String get settleYouPayRow => 'tu maksā';

  @override
  String get settleRequestShort => 'Pieprasīt';

  @override
  String get settleRecordShort => 'Samaksāju';

  @override
  String get memberHistoryPayment => 'Maksājums';

  @override
  String get memberHistoryShare => 'daļa';

  @override
  String get memberHistorySent => 'nosūtīts';

  @override
  String get memberHistoryReceived => 'saņemts';

  @override
  String get memberPaymentsSent => 'Nosūtīts';

  @override
  String get memberPaymentsReceived => 'Saņemts';

  @override
  String get expenseReceiptChip => 'Čeks';

  @override
  String get expenseTypeRestaurant => 'Restorāns';

  @override
  String get expenseTypeCafe => 'Kafejnīca';

  @override
  String get expenseTypeBar => 'Bārs';

  @override
  String get expenseTypeFastFood => 'Ātrā ēdināšana';

  @override
  String get expenseTypeSnacks => 'Uzkodas';

  @override
  String get expenseTypeTaxi => 'Taksometrs';

  @override
  String get expenseTypeFlight => 'Lidojums';

  @override
  String get expenseTypeTrain => 'Vilciens';

  @override
  String get expenseTypeBus => 'Autobuss';

  @override
  String get expenseTypeCarRental => 'Auto noma';

  @override
  String get expenseTypeFerry => 'Prāmis';

  @override
  String get expenseTypePublicTransport => 'Sabiedriskais transports';

  @override
  String get expenseTypeButton => 'Tips';

  @override
  String get expenseTypeTitleFood => 'Ēdiena tips';

  @override
  String get expenseTypeTitleTransport => 'Transporta tips';

  @override
  String get expenseTypeOptional => 'nav obligāti';

  @override
  String get expenseTypeNoneFood => 'Tikai ēdiens';

  @override
  String get expenseTypeNoneTransport => 'Tikai transports';

  @override
  String get expenseTypeCustom => 'Savs tips…';

  @override
  String get expenseTypeCustomHint => 'Tavs tips';

  @override
  String get expenseTypeHotel => 'Viesnīca';

  @override
  String get expenseTypeHostel => 'Hostelis';

  @override
  String get expenseTypeApartment => 'Dzīvoklis';

  @override
  String get expenseTypeCamping => 'Kempings';

  @override
  String get expenseTypeTitleAccommodation => 'Naktsmītnes tips';

  @override
  String get expenseTypeTitleActivities => 'Aktivitātes tips';

  @override
  String get expenseTypeTitleShopping => 'Pirkuma tips';

  @override
  String get expenseTypeNoneAccommodation => 'Tikai naktsmītne';

  @override
  String get expenseTypeNoneActivities => 'Tikai aktivitāte';

  @override
  String get expenseTypeNoneShopping => 'Tikai iepirkšanās';

  @override
  String memberHistoryPaid(String amount) {
    return 'samaksāja $amount';
  }

  @override
  String get tripBudgetEnable => 'Iestatīt budžetu';

  @override
  String get tripBudgetSoloHint => 'Izvēles tēriņu limits šim ceļojumam.';

  @override
  String get tripBudgetGroupHint => 'Viens kopīgs budžets visai grupai.';

  @override
  String get tripBudgetAmount => 'Budžeta summa';

  @override
  String get tripBudgetInvalid => 'Ievadi summu no 0,01 līdz 999999999,99, ar ne vairāk kā divām zīmēm aiz komata.';

  @override
  String get tripBudgetTitle => 'Ceļojuma budžets';

  @override
  String get tripBudgetGroupTitle => 'Grupas budžets';

  @override
  String get tripBudgetRemaining => 'Atlicis';

  @override
  String get tripBudgetOver => 'Virs budžeta';

  @override
  String get tripBudgetSpent => 'Iztērēts';

  @override
  String get tripBudgetLimit => 'Budžets';

  @override
  String get travelMapTitle => 'Mana ceļojumu karte';

  @override
  String get travelMapSubtitle => 'Apmeklētās vietas — tikai tev.';

  @override
  String get travelMapHere => 'Esmu šeit';

  @override
  String get travelMapAdd => 'Pievienot vietu';

  @override
  String get travelMapSearch => 'Meklēt pilsētu un valsti';

  @override
  String get travelMapSearchAction => 'Meklēt';

  @override
  String get travelMapSearchHint => 'Piemēram, Lisabona, Portugāle';

  @override
  String get travelMapEmpty => 'Šeit sākas tavas ceļojumu atmiņas';

  @override
  String get travelMapEmptyBody => 'Pievieno apmeklētu pilsētu vai atzīmē, kur esi šobrīd.';

  @override
  String get travelMapConfirm => 'Saglabāt šo apmeklējumu?';

  @override
  String get travelMapConfirmBody => 'Pārbaudi pilsētu un datumu pirms saglabāšanas savā privātajā kartē.';

  @override
  String get travelMapDate => 'Apmeklējuma datums';

  @override
  String get travelMapSave => 'Saglabāt manā kartē';

  @override
  String get travelMapCancel => 'Atcelt';

  @override
  String get travelMapClose => 'Aizvērt';

  @override
  String get travelMapNoResults => 'Pilsēta nav atrasta. Pievieno meklējumam valsts nosaukumu.';

  @override
  String get travelMapLookupError => 'Neizdevās noteikt pilsētu. Pārbaudi savienojumu vai pievieno vietu manuāli.';

  @override
  String get travelMapDenied => 'Piekļuve atrašanās vietai nav atļauta. Pilsētu vari pievienot manuāli.';

  @override
  String get travelMapDisabled => 'Ieslēdz atrašanās vietas pakalpojumus vai pievieno pilsētu manuāli.';

  @override
  String get travelMapError => 'Neizdevās ielādēt ceļojumu karti. Mēģini vēlreiz.';

  @override
  String get travelMapSaveError => 'Neizdevās saglabāt apmeklējumu. Mēģini vēlreiz.';

  @override
  String get travelMapUnavailable => 'Ceļojumu kartei nepieciešams servera atjauninājums.';

  @override
  String get travelMapOffline => 'Bezsaistē · saglabātās vietas';

  @override
  String get travelMapRetry => 'Mēģināt vēlreiz';

  @override
  String get travelMapDelete => 'Noņemt apmeklējumu';

  @override
  String get travelMapDeleteConfirm => 'Noņemt šo apmeklējumu no tavas privātās kartes?';

  @override
  String get travelMapFit => 'Rādīt visas vietas';

  @override
  String get travelMapSaved => 'Apmeklējums saglabāts';

  @override
  String get travelMapVisited => 'Apmeklēts';

  @override
  String get travelMapLimit => 'Kartē sasniegti 1000 apmeklējumi. Pirms jauna pievienošanas noņem kādu vecāku apmeklējumu.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries valstis',
      one: '$countries valsts',
      zero: '$countries valstu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities pilsētas',
      one: '$cities pilsēta',
      zero: '$cities pilsētu',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apmeklējumi',
      one: '$count apmeklējums',
      zero: '$count apmeklējumu',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Galamērķi (pēc izvēles)';

  @override
  String get travelAddDestination => 'Pievienot galamērķi';

  @override
  String get travelRemoveDestination => 'Noņemt galamērķi';

  @override
  String get travelFromTrip => 'No ceļojuma';

  @override
  String get travelChooseTrip => 'Izvēlies ceļojumu';

  @override
  String get travelNoTrips => 'Vēl nav pieejamu ceļojumu. Vietu vari pievienot manuāli.';

  @override
  String get travelAddToMap => 'Pievienot manai kartei';

  @override
  String get travelTripConfirm => 'Saglabā tikai vietas, kurās tiešām biji. Apmeklējums nonāks tavā privātajā kartē.';

  @override
  String get travelVisitTitle => 'Nosaukums (pēc izvēles)';

  @override
  String get travelAddPhoto => 'Pievienot bildi';

  @override
  String get travelChangePhoto => 'Mainīt bildi';

  @override
  String get travelRemovePhoto => 'Noņemt bildi';

  @override
  String get travelPhotoError => 'Neizdevās sagatavot šo attēlu. Lūdzu, izvēlies citu.';

  @override
  String get travelEditVisit => 'Labot apmeklējumu';

  @override
  String get travelOpenTrip => 'Atvērt ceļojumu';

  @override
  String get travelPreviousVisit => 'Iepriekšējais apmeklējums';

  @override
  String get travelNextVisit => 'Nākamais apmeklējums';

  @override
  String get travelDuplicate => 'Šis apmeklējums jau ir tavā kartē.';

  @override
  String get liveMapTitle => 'Dzīvā karte';

  @override
  String get liveShareTitle => 'Kopīgot manu lokāciju';

  @override
  String get liveShareShort => 'Ceļojuma dalībnieki redz, kur tu esi. Vari apturēt jebkurā brīdī.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Redz $count dalībnieki ceļojumā $trip',
      one: 'Redz $count dalībnieks ceļojumā $trip',
      zero: 'Redz $count dalībnieku ceļojumā $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Cik ilgi';

  @override
  String liveSharingUntil(String time) {
    return 'Kopīgošana līdz $time, tad tā beigsies automātiski.';
  }

  @override
  String get liveStart => 'Sākt kopīgot';

  @override
  String get liveStop => 'Pārtraukt kopīgošanu';

  @override
  String get liveNotification => 'Tava lokācija tiek kopīgota ar ceļojuma grupu. Atver Splyto, lai pārtrauktu.';

  @override
  String get livePermissionError => 'Lai kopīgotu lokāciju, tālruņa iestatījumos atļauj piekļuvi atrašanās vietai.';

  @override
  String get liveStartError => 'Neizdevās sākt kopīgošanu. Pārbaudi lokācijas atļauju, internetu un tālruņa datumu un laiku.';

  @override
  String get liveStopPending => 'Atjaunošana apturēta. Gaidām internetu, lai noņemtu pēdējo lokāciju; bez atjauninājumiem tā pazūd no kartes 2 minūšu laikā.';

  @override
  String get liveSharing => 'kopīgo atrašanās vietu';

  @override
  String get liveUnavailable => 'Šī dzīvā karte nav pieejama. Atgriezies ceļojumā un atsvaidzini.';

  @override
  String get liveMapLoadError => 'Karti neizdevās ielādēt. Pārbaudi savienojumu un atver karti vēlreiz.';

  @override
  String get liveLoadError => 'Neizdevās atsvaidzināt lokācijas. Redzami tikai nesenie atjauninājumi.';

  @override
  String get liveFit => 'Rādīt visus kartē';

  @override
  String get liveEmpty => 'Pagaidām neviens nekopīgo aktuālu lokāciju.';

  @override
  String get liveRecent => 'Tikko atjaunots';

  @override
  String get liveLastKnown => 'Pēdējoreiz atjaunots';

  @override
  String get liveAccuracy => 'Precizitāte';

  @override
  String get liveUntil => 'Kopīgošana līdz';

  @override
  String get liveOtherSession => 'Ieslēgts citā sesijā. Šeit vari to pārtraukt.';

  @override
  String get liveUpdatesPaused => 'Atjaunošana pauzēta. Pārbaudi lokācijas atļauju un internetu.';

  @override
  String get livePrivateUntilShared => 'Tava lokācija ir privāta, līdz pats izvēlies to kopīgot.';

  @override
  String get activityEventExpenseCreated => 'pievienoja izdevumu';

  @override
  String get activityEventExpenseUpdated => 'atjaunoja izdevumu';

  @override
  String get activityEventExpenseDeleted => 'izdzēsa izdevumu';

  @override
  String get activityEventExpenseCommentAdded => 'komentēja izdevumu';

  @override
  String get activityEventTripCreated => 'izveidoja ceļojumu';

  @override
  String get activityEventTripUpdated => 'atjaunoja ceļojuma detaļas';

  @override
  String get activityEventTripRenamed => 'pārdēvēja ceļojumu';

  @override
  String get activityEventTripCurrencyChanged => 'nomainīja ceļojuma valūtu';

  @override
  String get activityEventTripPhotoChanged => 'nomainīja ceļojuma attēlu';

  @override
  String get activityEventTripBudgetChanged => 'mainīja ceļojuma budžetu';

  @override
  String get activityEventTripDestinationsChanged => 'mainīja ceļojuma galamērķus';

  @override
  String get activityEventTripMembersAdded => 'pievienoja dalībniekus';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'nosūtīja uzaicinājumus: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'pievienojās ceļojumam';

  @override
  String get activityEventTripInvitationDeclined => 'noraidīja ceļojuma uzaicinājumu';

  @override
  String get activityEventTripInvitationRevoked => 'atsauca ceļojuma uzaicinājumu';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'noņēma $name no ceļojuma';
  }

  @override
  String get activityEventTripMemberLeft => 'pameta ceļojumu';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'nomainīja $name lomu uz $role';
  }

  @override
  String get activityEventTripMemberReady => 'atzīmēja gatavību norēķiniem';

  @override
  String get activityEventTripMemberNotReady => 'noņēma gatavību norēķiniem';

  @override
  String get activityEventTripAllMembersReady => 'Visi dalībnieki ir gatavi norēķiniem';

  @override
  String get activityEventTripFinished => 'pabeidza ceļojumu';

  @override
  String get activityEventTripSettled => 'Visi pārskaitījumi ir apstiprināti, norēķini pabeigti';

  @override
  String get activityEventSettlementMarkedSent => 'atzīmēja pārskaitījumu kā nosūtītu';

  @override
  String get activityEventSettlementConfirmed => 'apstiprināja pārskaitījumu';

  @override
  String get activityEventSettlementSentCancelled => 'atcēla nosūtīšanas statusu';

  @override
  String get activityEventSettlementNotReceived => 'atzīmēja, ka pārskaitījums nav saņemts';

  @override
  String get activityEventSettlementReminderSent => 'nosūtīja norēķina atgādinājumu';

  @override
  String get activityEventPaymentMarkedSent => 'atzīmēja maksājumu kā nosūtītu';

  @override
  String get activityEventPaymentRequested => 'pieprasīja maksājumu';

  @override
  String get activityEventPaymentRequestMarkedSent => 'atzīmēja pieprasīto maksājumu kā nosūtītu';

  @override
  String get activityEventPaymentRequestCancelled => 'atcēla maksājuma pieprasījumu';

  @override
  String get activityEventPaymentRequestDeclined => 'noraidīja maksājuma pieprasījumu';

  @override
  String get activityEventPaymentConfirmed => 'apstiprināja maksājumu';

  @override
  String get activityEventPaymentCancelled => 'atcēla maksājuma ierakstu';

  @override
  String get activityEventPaymentNotReceived => 'atzīmēja maksājumu kā nesaņemtu';

  @override
  String get activityEventUnknown => 'veica izmaiņas';

  @override
  String get privacyEnglishFallback => 'Privātuma politika pašlaik ir pieejama angļu valodā.';

  @override
  String get activityRoleAdmin => 'Administrators';

  @override
  String get accountDeleteTitle => 'Dzēst kontu';

  @override
  String get accountDeleteIntro => 'Dzēšanu apstiprināsi e-pastā. Pēc apstiprināšanas to nevar atsaukt.';

  @override
  String get accountDeleteConsequences => 'Dzēšana ir neatgriezeniska. Tavs profils tiks anonimizēts un piekļuve kontam pārtraukta. Kopīgo ceļojumu un izdevumu ieraksti saglabāsies pārējiem dalībniekiem.';

  @override
  String get accountDeleteReasonsTitle => 'Ko mēs varējām izdarīt labāk?';

  @override
  String get accountDeleteReasonsHint => 'Iemesls (nav obligāti)';

  @override
  String get accountDeleteReasonNotUsing => 'Maniem ceļojumiem Splyto vairs nav vajadzīgs';

  @override
  String get accountDeleteReasonAnotherWay => 'Kopīgos izdevumus pārvaldu citā veidā';

  @override
  String get accountDeleteReasonComplicated => 'Lietošana man šķiet pārāk sarežģīta';

  @override
  String get accountDeleteReasonTechnical => 'Saskāros ar kļūdām vai tehniskām problēmām';

  @override
  String get accountDeleteReasonPrivacy => 'Vēlos dzēst sava konta datus';

  @override
  String get accountDeleteReasonOther => 'Vēlos dzēst kontu cita iemesla dēļ';

  @override
  String get accountDeleteEmailStep => 'Nākamajā solī dzēšanu apstiprināsi e-pastā.';

  @override
  String get accountDeletePasswordHint => 'Ievadi pašreizējo Splyto paroli, lai saņemtu apstiprinājuma e-pastu. Tavs konts joprojām ir aktīvs.';

  @override
  String get accountDeleteInboxTitle => 'Atlicis apstiprināt e-pastā';

  @override
  String accountDeleteSentBody(String email) {
    return 'Apstiprinājuma saite nosūtīta uz $email.';
  }

  @override
  String get accountDeleteSentHint => 'Konts paliek aktīvs, līdz apstiprini dzēšanu.';

  @override
  String get accountDeleteSending => 'Sūta apstiprinājuma e-pastu';

  @override
  String get friendsShowMore => 'Rādīt vairāk';

  @override
  String get tripReportTitle => 'Ceļojuma atskaite';

  @override
  String get tripReportDetailedTitle => 'Detalizēta ceļojuma atskaite';

  @override
  String get tripReportDates => 'Datumi';

  @override
  String get tripReportDestinations => 'Galamērķi';

  @override
  String get tripReportTotalSpent => 'Kopā iztērēts';

  @override
  String get tripReportExpenses => 'Izdevumi';

  @override
  String get tripReportYouPaid => 'Tu samaksāji';

  @override
  String get tripReportYourShare => 'Tava daļa';

  @override
  String get tripReportYourBalance => 'Tava bilance';

  @override
  String get tripReportYourSettlements => 'Tavi norēķini';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Tu maksā: $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 maksā tev';
  }

  @override
  String get tripReportStatus => 'Statuss';

  @override
  String get tripReportStatusPending => 'Gaida';

  @override
  String get tripReportStatusSent => 'Nosūtīts';

  @override
  String get tripReportStatusConfirmed => 'Apstiprināts';

  @override
  String get tripReportNoSettlements => 'Tev nekas nav jānorēķinās.';

  @override
  String get tripReportByCategory => 'Izdevumi pa kategorijām';

  @override
  String get tripReportCategory => 'Kategorija';

  @override
  String get tripReportAmount => 'Summa';

  @override
  String get tripReportMembers => 'Dalībnieki';

  @override
  String get tripReportMember => 'Dalībnieks';

  @override
  String get tripReportPaid => 'Samaksāts';

  @override
  String get tripReportShare => 'Daļa';

  @override
  String get tripReportBalance => 'Bilance';

  @override
  String get tripReportAllExpenses => 'Visi izdevumi';

  @override
  String get tripReportDate => 'Datums';

  @override
  String get tripReportDescription => 'Apraksts';

  @override
  String get tripReportPaidBy => 'Samaksāja';

  @override
  String get tripReportOriginalAmount => 'Sākotnējā summa';

  @override
  String get tripReportCurrency => 'Valūta';

  @override
  String get tripReportRate => 'Kurss';

  @override
  String get tripReportPayments => 'Maksājumi';

  @override
  String get tripReportFrom => 'No';

  @override
  String get tripReportTo => 'Kam';

  @override
  String get tripReportFooter => 'Izveidots ar Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Tava ceļojuma atskaite: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Tava ceļojuma atskaite ir gatava';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Sveiki, $arg1!';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return 'Ceļojums $arg1 ir pabeigts. Tava atskaite ir pielikumā PDF formātā.';
  }

  @override
  String get tripReportEmailOptOut => 'Šos e-pastus vari izslēgt sadaļā Profils, pie Paziņojumiem.';

  @override
  String get tripReportEmailSetting => 'Ceļojuma atskaite e-pastā';

  @override
  String get tripReportEmailSettingSubtitle => 'Saņem PDF kopsavilkumu, kad ceļojums ir pabeigts.';

  @override
  String get tripExportAction => 'Eksportēt ceļojuma detaļas';

  @override
  String get tripExportPdf => 'Detalizēts PDF';

  @override
  String get tripExportCsv => 'Izklājlapa (CSV)';

  @override
  String get tripExportFailed => 'Neizdevās izveidot eksportu. Mēģini vēlreiz.';

  @override
  String get yearSummaryTitle => 'Tavs ceļojumu gads';

  @override
  String get yearSummarySubtitle => 'Tavi gada ceļojumi, vietas un izdevumi.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return '$arg1. gadā nav pabeigtu ceļojumu.';
  }

  @override
  String get yearSummaryLoadFailed => 'Neizdevās ielādēt tavu ceļojumu gadu.';

  @override
  String get yearSummarySpending => 'Tavi izdevumi';

  @override
  String get yearSummaryBiggestTrip => 'Lielākais ceļojums';

  @override
  String get yearSummaryTopCategory => 'Galvenā kategorija';

  @override
  String get yearSummaryTopCompanion => 'Visvairāk ceļojumu ar';

  @override
  String get yearSummaryPartial => 'Dažu summu trūkst, jo valūtas kurss nebija pieejams.';

  @override
  String get yearSummaryShareFailed => 'Neizdevās kopīgot attēlu.';

  @override
  String get yearSummaryRetry => 'Mēģināt vēlreiz';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Tavs $year ceļojumos';
  }

  @override
  String get yearSummaryBannerBody => 'Apskati savu gadu un dalies ar to';

  @override
  String get yearSummaryBannerNew => 'JAUNS';

  @override
  String get yearSummaryExpensesAdded => 'Pievienotie izdevumi';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ceļojumi',
      one: 'ceļojums',
      zero: 'ceļojumu',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dienas',
      one: 'diena',
      zero: 'dienu',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'valstis',
      one: 'valsts',
      zero: 'valstu',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pilsētas',
      one: 'pilsēta',
      zero: 'pilsētu',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Laimīgu Jauno $year. gadu';
  }

  @override
  String get yearSummaryShareAction => 'Dalīties ar savu gadu';

  @override
  String get notificationCommentAddedTitle => 'Jauns komentārs pie tava izdevuma';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name komentēja izdevumu \"$note\".';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name komentēja tavu izdevumu.';
  }

  @override
  String get profilePushCommentsTitle => 'Komentāri un pieminējumi';

  @override
  String get profilePushCommentsSubtitle => 'Jauni komentāri pie taviem izdevumiem un tavi pieminējumi';

  @override
  String get profilePushTripInvitesTitle => 'Ceļojumu ielūgumi un dalībnieki';

  @override
  String get profilePushTripInvitesSubtitle => 'Ielūgumi un dalībnieki, kas pievienojas vai pamet ceļojumu';

  @override
  String get profilePushTripStatusTitle => 'Ceļojuma statuss';

  @override
  String get profilePushTripStatusSubtitle => 'Ceļojums pabeigts un gatavs norēķiniem';

  @override
  String get profilePushPaymentRequestsTitle => 'Maksājumu pieprasījumi';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Tev nosūtīti, noraidīti vai atcelti pieprasījumi';

  @override
  String get profilePushPaymentsTitle => 'Maksājumi';

  @override
  String get profilePushPaymentsSubtitle => 'Maksājumi atzīmēti kā nosūtīti, apstiprināti vai nesaņemti';

  @override
  String get profilePushRemindersTitle => 'Atgādinājumi';

  @override
  String get profilePushRemindersSubtitle => 'Atgādinājumi par nenokārtotiem maksājumiem';

  @override
  String get notificationLiveLocationTitle => 'Kopīgota atrašanās vieta';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name sāka kopīgot savu atrašanās vietu ceļojumā \"$trip\".';
  }

  @override
  String get profilePushLocationTitle => 'Atrašanās vieta';

  @override
  String get profilePushLocationSubtitle => 'Kad kāds ceļojumā sāk kopīgot savu atrašanās vietu';

  @override
  String get expenseSplitMethodTitle => 'Sadalījuma veids';

  @override
  String get expenseSplitExactHint => 'Ievadi, cik maksā katrs';

  @override
  String get expenseSplitPercentHint => 'Katrs maksā noteiktu procentu';

  @override
  String get expenseSplitSharesHint => 'Sadala daļās, piem. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'Vienādi, ar plusu vai mīnusu katram';

  @override
  String get expenseSplitItemsHint => 'Katrs maksā par savām pozīcijām';

  @override
  String get tripsSearchFriends => 'Meklēt draugus';

  @override
  String get expenseSplitEvenly => 'Sadalīt vienādi';

  @override
  String expensePaidByName(Object name) {
    return '$name maksāja';
  }

  @override
  String get workspaceChooseCategory => 'Izvēlies kategoriju';

  @override
  String get workspaceExpenseFilters => 'Izdevumu filtri';

  @override
  String get workspaceClearFilters => 'Notīrīt filtrus';

  @override
  String get workspaceFiltersLoadedHint => 'Filtri attiecas uz ielādētajiem izdevumiem. Ielādē vairāk, lai iekļautu senākus izdevumus.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Maini vai notīri filtrus, lai redzētu visus ielādētos izdevumus.';

  @override
  String get receiptAiFillAction => 'Aizpildīt no čeka';

  @override
  String get receiptAiReading => 'Lasa čeku…';

  @override
  String get receiptAiFailed => 'Neizdevās nolasīt čeku. Pozīcijas vari ievadīt ar roku.';

  @override
  String get receiptAiNotReceipt => 'Šis foto neizskatās pēc čeka.';

  @override
  String get receiptAiNoItems => 'Čekā netika atrastas pozīcijas.';

  @override
  String get receiptAiTotalsMismatch => 'Summas nesakrīt, pārbaudi pozīcijas.';

  @override
  String get receiptAiCheckItems => 'Dažas rindas bija grūti nolasīt, pārbaudi tās.';

  @override
  String get receiptAiNoticeTitle => 'Nolasīt čeku ar AI?';

  @override
  String get receiptAiNoticeBody => 'Čeka foto tiek nosūtīts OpenAI, lai nolasītu pozīcijas. Tiek sūtīts tikai foto, ne tavs vārds, e-pasts vai ceļojums. Pirms saglabāšanas tu visu pārbaudi. Vairāk privātuma politikā.';

  @override
  String get receiptAiNoticeContinue => 'Turpināt';

  @override
  String get expenseItemsAddFirst => 'Vispirms pievieno pozīcijas, tad izvēlies, kurš ko ņēma.';

  @override
  String get quickSplitFromAction => 'No ātrās dalīšanas';

  @override
  String get quickSplitFromTitle => 'Pievienot ātro dalīšanu';

  @override
  String get quickSplitNoneLoaded => 'Neizdevās ielādēt tavas ātrās dalīšanas. Mēģini vēlreiz.';

  @override
  String get quickSplitUnfitOnlyYou => 'Tajā esi tikai tu';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return 'Lietotājam $name nav SPLYTO konta';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name nav šajā ceļojumā';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name un vēl $count nav šajā ceļojumā',
      one: '$name un vēl $count nav šajā ceļojumā',
      zero: '$name un vēl $count nav šajā ceļojumā',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Nevar pievienot šim ceļojumam';

  @override
  String get expenseSplitAmountFirst => 'Vispirms ievadi summu vai izvēlies “Pozīcijas”.';

  @override
  String get tripExportPdfAfterFinish => 'PDF eksportēšana būs pieejama pēc ceļojuma pabeigšanas.';

  @override
  String get yearSummarySeasonNotice => 'Iepriekšējā gada kopsavilkums ir pieejams no 1. janvāra līdz 31. martam.';

  @override
  String get expenseItemsClearAll => 'Dzēst visas pozīcijas';

  @override
  String get receiptRetakePhoto => 'Fotografēt vēlreiz';

  @override
  String get receiptUsePhoto => 'Izmantot foto';

  @override
  String get expenseSplitPersonal => 'Personīgs';

  @override
  String get expenseSplitPersonalHint => 'Tikai maksātājam. Neietilpst ceļojuma kopsummā un parādos.';

  @override
  String get expenseFilterOnlyPersonal => 'Tikai personīgie';

  @override
  String get expensePersonalLabel => 'Personīgs izdevums';

  @override
  String get expenseLockedPersonal => 'Personīgs izdevums';

  @override
  String get expensePersonalNoDebts => 'Neietekmē parādus';

  @override
  String get expenseLockedExplain => 'To var atvērt tikai tas, kas to pievienoja.';

  @override
  String get expensePersonalDetailsNote => 'Personīgs: neietilpst ceļojuma kopsummā un parādos. Citi redz tikai summu.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Personīgie $personal · Kopā iztērēts $total';
  }

  @override
  String analyticsPersonalLine(String amount) {
    return 'Personīgie izdevumi $amount';
  }

  @override
  String get analyticsNoType => 'Bez tipa';

  @override
  String get memberStillToSettle => 'Vēl jānokārto';

  @override
  String get memberSettlePaysYou => 'Maksā tev';

  @override
  String memberSettlePaysName(String name) {
    return 'Maksā dalībniekam $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Saņem no tevis';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Saņem no dalībnieka $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'pievienoja $name (bez lietotnes)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'pievienoja cilvēku bez lietotnes';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'pārdēvēja $previous par $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'pārdēvēja cilvēku bez lietotnes';

  @override
  String activityChangedParts(String parts) {
    return 'mainīts: $parts';
  }

  @override
  String get activityChangePayer => 'maksātājs';

  @override
  String get activityChangeCategory => 'kategorija';

  @override
  String get activityChangeNote => 'apraksts';

  @override
  String get activityChangeDate => 'datums';

  @override
  String get activityChangeSplit => 'sadalījums';

  @override
  String get activityChangeReceipt => 'čeks';
}
