// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get homeFirstTrip => 'Twoja pierwsza wycieczka';

  @override
  String get homeYourShareAllTrips => 'Twój udział we wszystkich podróżach';

  @override
  String get homeAllTime => 'Cały okres';

  @override
  String get homeShareByCurrencyTitle => 'Twój udział według waluty';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Przeliczono na $currency po kursie każdego wydatku';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podróży',
      many: '$count podróży',
      few: '$count podróże',
      one: '$count podróż',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Razem';

  @override
  String get homeSolo => 'Solo';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osób',
      many: '$count osób',
      few: '$count osoby',
      one: '$count osoba',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Czynności związane z podróżą: $name';
  }

  @override
  String get homeNoActiveTrips => 'Brak aktywnych podróży';

  @override
  String get homeNoArchivedTrips => 'Brak zarchiwizowanych podróży';

  @override
  String get homeLoadingTrips => 'Ładowanie Twoich wycieczek';

  @override
  String get homeLoadErrorTitle => 'Nie udało się załadować Twoich wycieczek';

  @override
  String get homeLoadErrorBody => 'Spróbuj ponownie za chwilę.';

  @override
  String get homeOfflineTitle => 'Jesteś offline';

  @override
  String get homeOfflineNoData => 'Twoje wycieczki nie są jeszcze dostępne na tym urządzeniu.';

  @override
  String get homeOfflineCached => 'Tryb offline. Wyświetlanie zapisanych wycieczek.';

  @override
  String get homeRefreshError => 'Nie udało się odświeżyć. Wyświetlane są wcześniej załadowane wycieczki.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Udostępnij moje zapisane dane do płatności osobie $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Tylko dopóki ta prośba oczekuje na płatność. Anulowanie prośby powoduje zakończenie dostępu.';

  @override
  String get paymentDetailsUnavailable => 'Szczegóły płatności są niedostępne. Połącz się z internetem i sprawdź, czy żądanie jest nadal otwarte.';

  @override
  String get paymentDetailsRetry => 'Spróbuj ponownie';

  @override
  String get tripModeSolo => 'Tylko ja';

  @override
  String get tripModeGroup => 'Z innymi';

  @override
  String get premiumFree => 'Bezpłatne';

  @override
  String get premiumStatusUnavailable => 'Status planu niedostępny';

  @override
  String premiumGrantedUntil(String date) {
    return 'Dostęp do wersji Premium przyznany do dnia $date';
  }

  @override
  String get premiumBillingNotActive => 'Brak aktywnej subskrypcji';

  @override
  String get premiumRefreshStatus => 'Odśwież status planu';

  @override
  String get activeStatus => 'Aktywne';

  @override
  String get activeTrips => 'Aktywne wycieczki';

  @override
  String get addAction => 'Dodaj';

  @override
  String get addExpenseTitle => 'Dodaj wydatek';

  @override
  String get addExpensesAction => 'Dodaj wydatki';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wysłanych zaproszeń',
      many: '$count wysłanych zaproszeń',
      few: '$count wysłane zaproszenia',
      one: '$count wysłane zaproszenie',
    );
    return '$_temp0.';
  }

  @override
  String get tripInvitationDeclined => 'Zaproszenie na wycieczkę zostało odrzucone.';

  @override
  String get tripInviteAction => 'Zaproś';

  @override
  String get tripInvitationsPending => 'Oczekuję na odpowiedź';

  @override
  String get tripInvitationsRetry => 'Zaproszenia niedostępne. Spróbuj ponownie';

  @override
  String get tripInvitationRevoke => 'Anuluj zaproszenie';

  @override
  String get tripInvitationRevokeFailed => 'Nie udało się anulować zaproszenia. Spróbuj ponownie.';

  @override
  String get tripInvitationBody => 'Zostałeś zaproszony na wycieczkę. Otwórz zaproszenie, aby odpowiedzieć.';

  @override
  String get allFilter => 'Wszystkie';

  @override
  String get allTrips => 'Wszystkie wycieczki';

  @override
  String get amountLabel => 'Kwota';

  @override
  String get amountMustBeGreaterThanZero => 'Kwota musi być większa od 0.';

  @override
  String get appearance => 'Wygląd';

  @override
  String get archivedStatus => 'Archiwizowane';

  @override
  String get authSubtitleLogin => 'Podziel się kosztami podróży z przyjaciółmi';

  @override
  String get authSubtitleRegister => 'Załóż konto i zacznij dzielić koszty podróży';

  @override
  String get cancelAction => 'Anuluj';

  @override
  String get chooseReceiptFile => 'Wybierz plik z potwierdzeniem';

  @override
  String get completeAccountSetupDescription => 'Ustaw swój adres e-mail i hasło, aby zakończyć tworzenie konta.';

  @override
  String get completeAccountSetupTitle => 'Zakończ konfigurację konta';

  @override
  String get confirmReceivedAction => 'Potwierdź otrzymanie';

  @override
  String get confirmedAllSettlementsArchived => 'Wszystkie rozliczenia potwierdzone. Wycieczka zarchiwizowana.';

  @override
  String get confirmedAsReceived => 'Potwierdzono odbiór.';

  @override
  String get couldNotOpenReceiptLink => 'Nie udało się otworzyć linku do paragonu.';

  @override
  String get createAction => 'Utwórz';

  @override
  String get createNewTripTitle => 'Utwórz nową wycieczkę';

  @override
  String get createTripAction => 'Utwórz wycieczkę';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date -  Utworzone przez $creator';
  }

  @override
  String get currentReceiptAttached => 'Aktualny dowód wpłaty znajduje się w załączniku.';

  @override
  String get dateLabel => 'Data';

  @override
  String get dateMustMatchFormat => 'Data musi być podana w formacie YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Data nieznana';

  @override
  String get deleteAction => 'Usuń';

  @override
  String get deleteExpenseConfirmQuestion => 'Usunąć ten wydatek?';

  @override
  String get deleteExpenseTitle => 'Usuń wydatek';

  @override
  String get editExpenseConfirmTitle => 'Zapisać zmiany w wydatkach?';

  @override
  String get editExpenseConfirmText => 'Spowoduje to aktualizację sald wszystkich uczestników wycieczki.';

  @override
  String get doneStatus => 'Gotowe';

  @override
  String get editAction => 'Edytuj';

  @override
  String get editExpenseTitle => 'Edytuj wydatek';

  @override
  String get emailAddressLabel => 'Adres e-mail';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailRequired => 'Adres e-mail jest wymagany.';

  @override
  String get enterValidExactAmounts => 'Wprowadź prawidłowe, dokładne kwoty dla wszystkich uczestników.';

  @override
  String get enterValidPercentages => 'Wprowadź prawidłowe wartości procentowe dla wszystkich uczestników.';

  @override
  String get equalSplitLabel => 'Podział po równo';

  @override
  String get exactAmountsLabel => 'Dokładne kwoty';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'Dokładny podział musi dać w sumie $amount.';
  }

  @override
  String get expenseAdded => 'Dodano wydatek.';

  @override
  String get expenseDeleted => 'Wydatek usunięty.';

  @override
  String get expenseCommentsTitle => 'Komentarze';

  @override
  String get expenseNoComments => 'Brak komentarzy.';

  @override
  String get expenseAddCommentHint => 'Dodaj komentarz...';

  @override
  String get expenseCommentSend => 'Wyślij';

  @override
  String get expenseMentionNoMatches => 'Brak pasujących uczestników';

  @override
  String get expenseMentionMembersLabel => 'Uczestnicy wycieczki do oznaczenia';

  @override
  String get expenseDeleteCommentTitle => 'Usunąć komentarz?';

  @override
  String get expenseUpdated => 'Zaktualizowano wydatki.';

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydatków',
      many: '$count wydatków',
      few: '$count wydatki',
      one: '$count wydatek',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Wydatki';

  @override
  String get failedToCreateTrip => 'Nie udało się utworzyć wycieczki.';

  @override
  String get finishSoloTripConfirmationText => 'Chcesz zakończyć tę podróż i przenieść ją do archiwum? Twoje wydatki pozostaną dostępne do wglądu.';

  @override
  String get soloTripArchived => 'Wycieczka zakończona i zarchiwizowana.';

  @override
  String get finishTripSyncPending => 'Zsynchronizuj oczekujące zmiany przed zakończeniem tej podróży.';

  @override
  String get finishTripAction => 'Zakończ wycieczkę';

  @override
  String get finishTripConfirmationText => 'Zakończyć tę podróż i rozpocząć rozliczenia?';

  @override
  String get finishTripStartSettlementsAction => 'Zakończ i rozpocznij rozliczenia';

  @override
  String get finishTripTitle => 'Zakończ wycieczkę';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get profileSetPassword => 'Ustaw hasło';

  @override
  String get profileManagePassword => 'Ustaw lub zmień hasło';

  @override
  String get profilePasswordByEmail => 'Ustaw hasło za pomocą wiadomości e-mail';

  @override
  String get passwordEmailBackToProfile => 'Powrót do profilu';

  @override
  String get forgotPasswordSuccessMessage => 'Jeśli istnieje konto z tym adresem e-mail, wysłaliśmy link do zresetowania hasła.';

  @override
  String get passwordResetSentTitle => 'Sprawdź skrzynkę odbiorczą';

  @override
  String get passwordResetSentHint => 'Link jest ważny przez 1 godzinę. Jeśli nie widzisz wiadomości, sprawdź folder spam.';

  @override
  String get forgotPasswordTitle => 'Zresetuj hasło';

  @override
  String get generateTurnAction => 'Wylosuj następną osobę';

  @override
  String get hasAccountQuestion => 'Masz już konto?';

  @override
  String get iSentAction => 'Wysłałem';

  @override
  String get invalidEmailFormat => 'Nieprawidłowy format adresu e-mail.';

  @override
  String get languageAction => 'Język';

  @override
  String get languageEnglish => 'angielski';

  @override
  String get languageSystem => 'System';

  @override
  String get languageSystemSubtitle => 'Używaj języka urządzenia';

  @override
  String get logInButton => 'Zaloguj się';

  @override
  String get logOutButton => 'Wyloguj się';

  @override
  String get logoutFromDeviceQuestion => 'Wylogować się z tego urządzenia?';

  @override
  String get logoutRevocationUnconfirmed => 'Wylogowano się na tym urządzeniu. Nie udało się potwierdzić unieważnienia sesji serwerowej.';

  @override
  String get markedAsSent => 'Oznaczone jako wysłane.';

  @override
  String get markSettlementSentConfirmTitle => 'Oznaczyć przelew jako wysłany?';

  @override
  String get markSettlementSentConfirmText => 'Użyj tej opcji dopiero po faktycznym wysłaniu płatności. Odbiorca zostanie poproszony o potwierdzenie.';

  @override
  String get settlementCancelSentAction => 'Oznacz jako niewysłane';

  @override
  String get settlementCancelSentConfirmTitle => 'Anulować status „wysłano”?';

  @override
  String get settlementCancelSentConfirmText => 'Spowoduje to przywrócenie statusu przelewu do „oczekującego” i powiadomienie odbiorcy.';

  @override
  String get settlementSentCancelled => 'Przelew został przywrócony do statusu „oczekujące”.';

  @override
  String get settlementNotReceivedAction => 'Nie otrzymałem tej wiadomości';

  @override
  String get settlementNotReceivedConfirmTitle => 'Zgłosić nieotrzymaną płatność?';

  @override
  String get settlementNotReceivedConfirmText => 'Spowoduje to przywrócenie statusu przelewu do „oczekującego” i powiadomienie płatnika.';

  @override
  String get settlementMarkedNotReceived => 'Oznaczone jako nieodebrane.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Czy potwierdzasz odbiór?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Potwierdź dopiero po pojawieniu się środków na Twoim koncie. Ta czynność może zakończyć rozliczenie.';

  @override
  String get membersLabel => 'Uczestnicy';

  @override
  String moreCount(Object count) {
    return '+jeszcze $count';
  }

  @override
  String get fullNameHint => 'Jan Kowalski';

  @override
  String get fullNameLabel => 'Imię i nazwisko';

  @override
  String get fullNameValidation => 'Wprowadź imię i nazwisko (co najmniej 2 znaki w każdym polu).';

  @override
  String get navActivities => 'Statystyki';

  @override
  String get navBalances => 'Salda';

  @override
  String get navExpenses => 'Wydatki';

  @override
  String get navFriends => 'Znajomi';

  @override
  String get navHome => 'Strona główna';

  @override
  String get navProfile => 'Profil';

  @override
  String get newPasswordLabel => 'Nowe hasło';

  @override
  String get noAccountQuestion => 'Nie masz jeszcze konta?';

  @override
  String get noBalancesYet => 'Brak sald.';

  @override
  String get noChangesToSave => 'Brak zmian do zapisania.';

  @override
  String get noExpensesYet => 'Na razie nie ma żadnych wydatków.';

  @override
  String get noInternetDeleteQueued => 'Brak połączenia z internetem. Usunięto z kolejki.';

  @override
  String get noInternetExpenseQueued => 'Brak połączenia z internetem. Wydatek w kolejce.';

  @override
  String get noInternetUpdateQueued => 'Brak połączenia z internetem. Aktualizacja w kolejce.';

  @override
  String get noNewMembersAdded => 'Osoby te są już członkami lub mają zaproszenia oczekujące na akceptację.';

  @override
  String get notificationsToday => 'Dzisiaj';

  @override
  String get notificationsEmptyBody => 'W tym miejscu będą pojawiać się aktualizacje dotyczące wycieczek, wydatków i znajomych.';

  @override
  String get notificationsCached => 'Tryb offline — wyświetlanie zapisanych powiadomień.';

  @override
  String get notificationsRefreshFailed => 'Nie udało się odświeżyć. Wyświetlane są wcześniej załadowane powiadomienia.';

  @override
  String get notificationsJustNow => 'Właśnie teraz';

  @override
  String notificationsMinutesAgo(int count) {
    return '$count min temu';
  }

  @override
  String notificationsHoursAgo(int count) {
    return '$count godz. temu';
  }

  @override
  String get notificationsUnread => 'Nieprzeczytane';

  @override
  String get noNotificationsYet => 'Brak powiadomień.';

  @override
  String get noPicksYet => 'Brak dotychczasowych wyborów.';

  @override
  String get noSettlements => 'Brak rozliczeń';

  @override
  String get noTripDataLoaded => 'Nie załadowano żadnych danych dotyczących podróży.';

  @override
  String get notSetValue => 'Nie ustalono';

  @override
  String get noteHint => 'Kolacja, taksówka, bilety...';

  @override
  String get noteLabel => 'Uwaga';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'Notatka może zawierać maksymalnie $max znaków.';
  }

  @override
  String get notificationFallbackTitle => 'Powiadomienie';

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name dodał(a) wydatek';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name wysłał(a) ci $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name chce zostać twoim znajomym';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name jest teraz twoim znajomym';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name wspomniał(a) o tobie';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name skomentował(a)';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Zaproszenie do podróży $trip';
  }

  @override
  String get notificationAnswerReceived => 'Otrzymano';

  @override
  String get notificationAnswerNotReceived => 'Nie otrzymano';

  @override
  String get notificationAnswerAccepted => 'Zaakceptowano';

  @override
  String get notificationAnswerDeclined => 'Odrzucono';

  @override
  String get notificationFriendInviteTitle => 'Zaproszenie do znajomych';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name wysłał(a) Ci zaproszenie do grona znajomych.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Otrzymałeś zaproszenie do grona znajomych.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Zaproszenie zaakceptowane';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name zaakceptował Twoje zaproszenie do grona znajomych.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Twoje zaproszenie do grona znajomych zostało zaakceptowane.';

  @override
  String get notificationTripAddedTitle => 'Dodano do wycieczki';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name dodał(a) Cię do wycieczki „$trip”.';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Zostałeś dodany do wycieczki „$trip”.';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Zostałeś dodany do wycieczki.';

  @override
  String get notificationExpenseAddedTitle => 'Dodano nowy wydatek';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name dodał wydatek w wysokości $amount w ramach „$trip”.';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name dodał wydatek w wysokości $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'Dodano nowy wydatek.';

  @override
  String get notificationCommentMentionTitle => 'Oznaczono Cię w komentarzu';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name oznaczył(a) Cię w komentarzu do „$note”.';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name oznaczył(a) Cię w komentarzu.';
  }

  @override
  String get notificationTripFinishedTitle => 'Wycieczka zakończona';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name zakończył „$trip”. Rozliczenia są gotowe.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name zakończył(a) „$trip”. Wycieczka została zarchiwizowana.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '„$trip” zostało ukończone.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Zaktualizowano status wycieczki.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Uczestnik oznaczony jako gotowy';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name jest gotowy do udziału w „$trip”.';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Uczestnik jest gotowy do rozliczenia się w ramach „$trip”.';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Uczestnik jest gotowy do rozliczenia.';

  @override
  String get notificationTripReadyToSettleTitle => 'Wszyscy członkowie są gotowi';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Wszyscy uczestnicy zostali oznaczeni jako gotowi w „$trip”. Możesz rozpocząć rozliczenia.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Wszyscy członkowie są gotowi. Możesz rozpocząć rozliczenia.';

  @override
  String get notificationSettlementReminderTitle => 'Przypomnienie o rozliczeniu';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor przypomniał $target, aby oznaczył kwotę $amount jako wysłaną.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor przypomniał $target o potwierdzeniu otrzymania kwoty $amount.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Otrzymałeś przypomnienie o rozliczeniu.';

  @override
  String get notificationPaymentReminderTitle => 'Przypomnienie o płatności';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Przypomnienie: proszę oznaczyć kwotę $amount jako wysłaną do $target w ramach „$trip”.';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Przypomnienie: prosimy o oznaczenie płatności jako wysłanej.';

  @override
  String get notificationConfirmationReminderTitle => 'Przypomnienie o potwierdzeniu';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Przypomnienie: proszę potwierdzić otrzymanie kwoty $amount od $payer w ramach „$trip”.';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Przypomnienie: proszę potwierdzić otrzymanie płatności.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Podróż zaczyna się jutro';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '„$trip” zaczyna się jutro.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Twoja podróż zaczyna się jutro.';

  @override
  String get notificationQuickSplitAddedTitle => 'Szybki podział';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name dodał(a) Cię do szybkiego podziału: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name dodał(a) Cię do szybkiego podziału na $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Dodano Cię do szybkiego podziału.';

  @override
  String get notificationSettlementSentTitle => 'Przelew oznaczony jako wysłany';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name oznaczył kwotę $amount jako wysłaną do Ciebie.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Przelew został oznaczony jako wysłany.';

  @override
  String get notificationSettlementConfirmedTitle => 'Przelew potwierdzony';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name potwierdził otrzymanie od Ciebie kwoty $amount.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'Przelew został potwierdzony.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oczekujących zmian',
      many: '$count oczekujących zmian',
      few: '$count oczekujące zmiany',
      one: '$count oczekująca zmiana',
    );
    return 'Kolejka offline: $_temp0';
  }

  @override
  String get syncAllSynced => 'Wszystkie zsynchronizowane';

  @override
  String syncChangesWaiting(Object count) {
    return '$count oczekuje na synchronizację';
  }

  @override
  String get offlineQueueStatus => 'Kolejka offline';

  @override
  String get offlineStatus => 'Tryb offline';

  @override
  String get onlineStatus => 'Online';

  @override
  String get onlyCreatorCanFinishTrip => 'Tylko organizator wycieczki może zakończyć wycieczkę.';

  @override
  String get openLabel => 'Otwórz';

  @override
  String get openReceiptAction => 'Otwórz paragon';

  @override
  String get paidByLabel => 'Opłacone przez';

  @override
  String get paidLabel => 'Płatne';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get passwordComplexityValidation => 'Hasło musi zawierać 1 wielką literę, 1 cyfrę i 1 znak specjalny.';

  @override
  String get passwordMinLength => 'Hasło musi składać się z co najmniej 8 znaków.';

  @override
  String get passwordMinLengthShort => 'Hasło musi składać się z co najmniej 6 znaków.';

  @override
  String get passwordsDoNotMatch => 'Hasła nie są zgodne.';

  @override
  String payerName(Object name) {
    return '$name (płatnik)';
  }

  @override
  String get percentLabel => 'Procent';

  @override
  String get percentagesLabel => 'Procenty';

  @override
  String get pickAtLeastOneParticipant => 'Wybierz co najmniej jednego uczestnika.';

  @override
  String get pickMembersGenerateTurn => 'Wybierz uczestników i wylosuj następną osobę.';

  @override
  String pickedCycleCompleted(Object name) {
    return 'Wybrano $name. Cykl zakończony.';
  }

  @override
  String pickedUser(Object name) {
    return 'Wybrano $name.';
  }

  @override
  String get profileRefreshCachedData => 'Nie udało się odświeżyć profilu. Wyświetlane są dane z pamięci podręcznej.';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileUpdated => 'Profil zaktualizowany.';

  @override
  String get takePhotoAction => 'Zrób zdjęcie.';

  @override
  String get chooseFromLibraryAction => 'Wybierz z biblioteki';

  @override
  String get removeAvatarAction => 'Usuń awatar';

  @override
  String get avatarUpdatedMessage => 'Zaktualizowano awatara.';

  @override
  String get avatarRemovedMessage => 'Usunięto awatar.';

  @override
  String get avatarFileTooLarge => 'Plik awatara jest zbyt duży (maks. 5 MB).';

  @override
  String get avatarPickFailed => 'Nie udało się załadować obrazu awatara.';

  @override
  String get queueAddExpense => 'Dodaj wydatek';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'W kolejce: dodaj wydatek $amount';
  }

  @override
  String get queueDeleteExpense => 'Usuń wydatek';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'W kolejce: usuń wydatek nr $id';
  }

  @override
  String get queuePendingStatus => 'Kolejka oczekujących';

  @override
  String get queueUpdateExpense => 'Zaktualizuj wydatki';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'W kolejce: aktualizacja wydatku nr $id';
  }

  @override
  String get queuedChange => 'Zmiany w kolejce';

  @override
  String queuedChangesTitle(Object count) {
    return 'Zmiany w kolejce ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Cykl $cycleNo, losowanie $drawNo – pozostało $remaining';
  }

  @override
  String get receiptFallbackName => 'paragon';

  @override
  String get receiptLinkInvalid => 'Link do potwierdzenia płatności jest nieprawidłowy.';

  @override
  String get recentPicksTitle => 'Ostatnie losowania';

  @override
  String get repeatNewPasswordLabel => 'Powtórz nowe hasło';

  @override
  String get repeatPasswordLabel => 'Powtórz hasło';

  @override
  String get requestFailedTryAgain => 'Żądanie nie powiodło się. Spróbuj ponownie.';

  @override
  String get retryAction => 'Spróbuj ponownie';

  @override
  String get backToLoginAction => 'Powrót do logowania';

  @override
  String get saveAction => 'Zapisz';

  @override
  String get saveCredentialsButton => 'Zapisz dane uwierzytelniające';

  @override
  String get sendResetLinkButton => 'Wyślij link do resetowania';

  @override
  String get selectedPeopleLabel => 'Wybrane osoby';

  @override
  String get savingButton => 'Zapisywanie...';

  @override
  String get selectAtLeastTwoMembers => 'Wybierz co najmniej dwóch uczestników.';

  @override
  String get selectedLabel => 'Wybrane';

  @override
  String get settings => 'Ustawienia';

  @override
  String get settledLabel => 'Rozliczone';

  @override
  String get settledStatus => 'Rozliczone';

  @override
  String get settlements => 'Rozliczenia';

  @override
  String get settlingStatus => 'Rozliczanie';

  @override
  String get shareUnit => 'udział';

  @override
  String get sharesLabel => 'Udziały';

  @override
  String get signUpButton => 'Zarejestruj się';

  @override
  String get splitBreakdownTitle => 'Podział kosztów';

  @override
  String get splitHintEqual => 'Podziel równo między wybranych uczestników.';

  @override
  String get splitLabel => 'Podziel';

  @override
  String get splitModeLabel => 'Tryb podziału';

  @override
  String get statusConfirmed => 'Potwierdzone';

  @override
  String get statusPending => 'Oczekujące';

  @override
  String get statusSent => 'Wysłany';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sugerowanych przelewów',
      many: '$count sugerowanych przelewów',
      few: '$count sugerowane przelewy',
      one: '$count sugerowany przelew',
    );
    return '$_temp0';
  }

  @override
  String get syncNowAction => 'Zsynchronizuj teraz';

  @override
  String get syncingStatus => 'Synchronizacja';

  @override
  String get themeModeDark => 'Ciemny';

  @override
  String get themeModeLight => 'Jasny';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeSystemSubtitle => 'Wykorzystaj wygląd urządzenia';

  @override
  String get totalLabel => 'Razem';

  @override
  String get travelerFallbackName => 'Podróżny';

  @override
  String get tripAlreadyClosed => 'Wycieczka została już zamknięta.';

  @override
  String get tripArchivedReadOnly => 'Wycieczka jest archiwizowana. Tryb tylko do odczytu.';

  @override
  String get tripClosedExpenseEditingDisabled => 'Wycieczka została zamknięta. Edycja wydatków jest wyłączona.';

  @override
  String get tripClosedExpensesReadOnly => 'Wycieczka została zamknięta. Wydatki są dostępne tylko do odczytu.';

  @override
  String get tripClosedRandomDisabled => 'Wycieczka została zamknięta. Losowanie jest wyłączone.';

  @override
  String tripCreated(Object name) {
    return 'Wycieczka „$name” została utworzona.';
  }

  @override
  String get tripFinished => 'Wycieczka zakończona.';

  @override
  String get tripFinishedCompleteSettlements => 'Wycieczka została zakończona. Dokonaj rozliczeń.';

  @override
  String get tripFinishedSettlementStarted => 'Wycieczka zakończona. Rozpoczęto rozliczenie.';

  @override
  String get tripFullySettledArchived => 'Wycieczka w pełni rozliczona i zarchiwizowana.';

  @override
  String get tripNameHint => 'Wycieczka narciarska do Austrii';

  @override
  String get tripNameLabel => 'Nazwa wycieczki';

  @override
  String get tripNameLengthValidation => 'Nazwa wycieczki musi składać się z co najmniej 2 znaków.';

  @override
  String get tripTitleShort => 'Wycieczka';

  @override
  String tripWithId(Object id) {
    return 'Wycieczka nr $id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Wystąpił nieoczekiwany błąd podczas ładowania profilu';

  @override
  String get unexpectedErrorLoadingTripData => 'Wystąpił nieoczekiwany błąd podczas ładowania danych dotyczących wycieczki';

  @override
  String get unexpectedErrorLoadingTrips => 'Wystąpił nieoczekiwany błąd podczas ładowania wycieczek';

  @override
  String get unexpectedErrorSavingChanges => 'Nieoczekiwany błąd podczas zapisywania zmian';

  @override
  String get unexpectedErrorSavingCredentials => 'Nieoczekiwany błąd podczas zapisywania danych uwierzytelniających';

  @override
  String get unexpectedErrorUpdatingProfile => 'Wystąpił nieoczekiwany błąd podczas aktualizacji profilu';

  @override
  String get unknownLabel => 'Nieznane';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanych aktualizacji',
      many: '$count nieprzeczytanych aktualizacji',
      few: '$count nieprzeczytane aktualizacje',
      one: '$count nieprzeczytana aktualizacja',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Brak argumentu trasy podróży.';

  @override
  String userWithId(Object id) {
    return 'Użytkownik $id';
  }

  @override
  String get youLabel => 'Ty';

  @override
  String get yourShare => 'Twój udział';

  @override
  String get yourTrips => 'Twoje wycieczki';

  @override
  String get homeYourActiveTrips => 'Twoje aktywne wycieczki';

  @override
  String get quickSplitsTitle => 'Szybkie podziały';

  @override
  String get homeYourQuickSplits => 'Twoje szybkie podziały';

  @override
  String get quickSplitLabel => 'Szybki podział';

  @override
  String get quickSplitTargetHint => 'Bez podróży';

  @override
  String get expenseTargetTitle => 'Dodaj do';

  @override
  String get expenseTargetChange => 'zmień';

  @override
  String get quickSplitSplitAction => 'Podziel';

  @override
  String get quickSplitAddPerson => 'Dodaj';

  @override
  String get quickSplitAddPersonTitle => 'Dodaj osobę';

  @override
  String get quickSplitNameHint => 'Imię (bez aplikacji)';

  @override
  String get quickSplitFriendsFailed => 'Nie udało się wczytać znajomych. Możesz dodać imię.';

  @override
  String get quickSplitNeedTwoPeople => 'Dodaj co najmniej jeszcze jedną osobę.';

  @override
  String get quickSplitShareResult => 'Udostępnij wynik';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Razem $amount, zapłacił(a) $name';
  }

  @override
  String get quickSplitShareFailed => 'Nie udało się udostępnić.';

  @override
  String get quickSplitShareLinkTitle => 'Udostępnij link';

  @override
  String get quickSplitShareLinkBody => 'Każdy z linkiem zobaczy ten rachunek: kto zapłacił i część każdej osoby. Aplikacja nie jest potrzebna. Link działa 90 dni.';

  @override
  String get quickSplitShareIncludeReceipt => 'Dołącz zdjęcie paragonu';

  @override
  String get quickSplitShareLinkAction => 'Udostępnij link';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Udostępniono linkiem do $date';
  }

  @override
  String get quickSplitStopSharing => 'Przestań udostępniać';

  @override
  String get quickSplitStopSharingDone => 'Link już nie działa.';

  @override
  String get quickSplitStopSharingFailed => 'Nie udało się przestać udostępniać.';

  @override
  String quickSplitPaidBy(String name) {
    return 'zapłacił(a) $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'z $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'twoja część $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Dodaj do podróży';

  @override
  String get quickSplitAddToTripHint => 'Staje się wydatkiem podróży';

  @override
  String get quickSplitStillListed => 'Dodano do podróży, ale nadal jest w szybkich podziałach.';

  @override
  String get quickSplitDeleteTitle => 'Usunąć szybki podział?';

  @override
  String get quickSplitDeleteMessage => 'Zniknie u wszystkich, którzy w nim są.';

  @override
  String get quickSplitDeleted => 'Usunięto szybki podział';

  @override
  String get quickSplitsEmpty => 'Tu pojawią się szybkie podziały, w których jesteś.';

  @override
  String get quickSplitsLoadFailed => 'Nie udało się wczytać szybkich podziałów.';

  @override
  String get quickSplitsOffline => 'Szybkie podziały wymagają internetu.';

  @override
  String get quickSplitsShowMore => 'Pokaż więcej';

  @override
  String get receiptButtonTooltip => 'Zeskanuj lub wybierz paragon';

  @override
  String get homeYourArchivedTrips => 'Twoje zarchiwizowane wycieczki';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Nie udało się zalogować za pomocą konta Apple. Spróbuj ponownie.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Nie udało się zalogować za pomocą konta Google. Spróbuj ponownie.';

  @override
  String get authIntroCreateAccount => 'Załóż konto.';

  @override
  String get authErrorInvalidCredentials => 'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get authErrorTooManyAttempts => 'Zbyt wiele prób. Odczekaj kilka minut i spróbuj ponownie.';

  @override
  String get authErrorNoConnection => 'Brak połączenia z internetem. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get authErrorRegistrationConflict => 'Ten adres e-mail jest już powiązany z kontem. Zaloguj się lub zresetuj hasło.';

  @override
  String get authPasswordRulesHint => 'Co najmniej 8 znaków, w tym wielka litera, cyfra i symbol.';

  @override
  String get authFullNameLettersOnly => 'W imieniu i nazwisku używaj tylko liter, spacji, łączników i apostrofów.';

  @override
  String get authPasswordRequired => 'Wpisz hasło.';

  @override
  String authLegalNotice(String terms, String privacy) {
    return 'Kontynuując, akceptujesz $terms. Nasza $privacy wyjaśnia, jak przetwarzamy Twoje dane.';
  }

  @override
  String get authLegalTermsLink => 'Warunki korzystania';

  @override
  String get authLegalPrivacyLink => 'Polityka prywatności';

  @override
  String get profileTermsOfUse => 'Warunki korzystania';

  @override
  String get authShowPassword => 'Pokaż hasło';

  @override
  String get authHidePassword => 'Ukryj hasło';

  @override
  String get authIntroContinueGoogle => 'Kontynuuj z Google';

  @override
  String get authIntroContinueApple => 'Kontynuuj z Apple';

  @override
  String get authIntroAlreadyHaveAccount => 'Masz już konto? ';

  @override
  String get authIntroSignIn => 'Zaloguj się';

  @override
  String get authIntroSignUpWithEmail => 'Zarejestruj się za pomocą adresu e-mail';

  @override
  String get authIntroOr => 'LUB';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'Logowanie przez Google nie zwróciło tokenu identyfikacyjnego.';

  @override
  String get authAppleSignAvailableIosDevices => 'Logowanie za pomocą konta Apple jest dostępne na urządzeniach z systemem iOS.';

  @override
  String get authAppleSignNotAvailableDevice => 'Logowanie za pomocą konta Apple nie jest dostępne na tym urządzeniu.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'Logowanie za pomocą Apple nie zwróciło tokenu tożsamości.';

  @override
  String get authCancel => 'Anuluj';

  @override
  String get authSendLink => 'Wyślij link';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'Adres e-mail nie został zweryfikowany. Wpisz swój adres e-mail, aby otrzymać link weryfikacyjny.';

  @override
  String get authEmailNotVerified => 'Adres e-mail nie został zweryfikowany';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Wysłać link weryfikacyjny na adres $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Wysłano link weryfikacyjny. Sprawdź swoją skrzynkę e-mailową.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'Nie udało się wysłać linku weryfikacyjnego. Spróbuj ponownie.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Wysłano wiadomość e-mail z linkiem weryfikacyjnym. Prosimy o zweryfikowanie adresu e-mail przed zalogowaniem się.';

  @override
  String get authVerifyEmail => 'Zweryfikuj swój adres e-mail';

  @override
  String get authEmailLabel => 'E-mail:';

  @override
  String get authClose => 'Zamknij';

  @override
  String get authResendLink => 'Wyślij link ponownie';

  @override
  String get profileAppSettingsSectionTitle => 'USTAWIENIA APLIKACJI';

  @override
  String get profileEmailVerified => 'Zweryfikowany';

  @override
  String get profileEmailNotVerified => 'Niezweryfikowany';

  @override
  String get profileEmailSendVerification => 'Wyślij link';

  @override
  String get profileEmailVerificationSent => 'Wysłano e-mail weryfikacyjny. Sprawdź skrzynkę odbiorczą.';

  @override
  String get profileAccountSectionTitle => 'KONTO';

  @override
  String get profileChangePhoto => 'Zmień zdjęcie profilowe';

  @override
  String get profileUploadingPhoto => 'Przesyłanie zdjęcia…';

  @override
  String get profileAppearance => 'Wygląd';

  @override
  String get profileLanguage => 'Język';

  @override
  String get profileAppBanners => 'Banery w aplikacji';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Wyświetlaj nowe banery powiadomień w aplikacji';

  @override
  String get profilePushNotificationsTitle => 'Powiadomienia push';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Powiadomienia na telefon dotyczące wydatków, znajomych, wycieczek i rozliczeń';

  @override
  String get profileContactUs => 'Skontaktuj się z nami';

  @override
  String get profileRateSplyto => 'Oceń Splyto';

  @override
  String get profileAccountAndSecurity => 'Konto i bezpieczeństwo';

  @override
  String get profileHelpTitle => 'Pomoc';

  @override
  String get profileChangePassword => 'Zmień hasło';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'Funkcja oceniania sklepu zostanie uruchomiona w następnym kroku.';

  @override
  String get profileFailedSaveNotificationSettings => 'Nie udało się zapisać ustawień powiadomień.';

  @override
  String get profilePushNotificationsSectionTitle => 'POWIADOMIENIA PUSH';

  @override
  String get profileInAppBannersSectionTitle => 'BANERY W APLIKACJI';

  @override
  String get profileInAppTripMemberAddedTitle => 'Członek dodany do wycieczki';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Automatyczne przypomnienie o rozliczeniu';

  @override
  String get profileExpenseUpdates => 'Aktualizacje wydatków';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Powiadomienia o dodanych wydatkach na telefon';

  @override
  String get profileFriendInvites => 'Zaproszenia od znajomych';

  @override
  String get profileFriendRequestResponseNotifications => 'Powiadomienia o zaproszeniach do grona znajomych i odpowiedziach na nie';

  @override
  String get profileTripUpdates => 'Aktualizacje dotyczące wycieczki';

  @override
  String get profileSettlementUpdates => 'Aktualizacje dotyczące rozliczeń';

  @override
  String get profileRemoveImage => 'Usuń obrazek';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Do zmiany hasła wymagany jest prawidłowy adres e-mail konta. Skontaktuj się z pomocą techniczną, jeśli brakuje adresu e-mail lub jest on nieprawidłowy.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'Nie udało się wysłać linku do usunięcia. Spróbuj ponownie.';

  @override
  String get profileEditOverviewCurrency => 'Twoja waluta';

  @override
  String get profileEditPaymentMethod => 'Metoda płatności';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Przelew bankowy, Revolut, PayPal.me';

  @override
  String get profileEditBackProfile => 'Powrót do profilu';

  @override
  String get profileEditPasswordUpdated => 'Zaktualizowano hasło.';

  @override
  String get profileEditFailedUpdatePassword => 'Nie udało się zaktualizować hasła.';

  @override
  String profileEditEmail(Object email) {
    return 'Konto: $email';
  }

  @override
  String get profileEditSearchCurrency => 'Wyszukiwanie waluty';

  @override
  String get profileEditNoCurrenciesFound => 'Nie znaleziono walut';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Twój udział na stronie głównej jest też sumowany w tej walucie, a nowe podróże zaczynają się w niej.';

  @override
  String get profileEditPaymentInfoUpdated => 'Zaktualizowano informacje dotyczące płatności.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Nie udało się zapisać informacji o płatności. Spróbuj ponownie.';

  @override
  String get profileEditCurrentPassword => 'Aktualne hasło';

  @override
  String get profileEditBankTransferIbanSwift => 'Przelew bankowy (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'link paypal.me';

  @override
  String get profileEditChoosePaymentMethod => 'Wybierz metodę płatności';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'W przypadku przelewów w Wielkiej Brytanii kod sortujący musi składać się z 6 cyfr, a numer konta z 8 cyfr.';

  @override
  String get profileEditPaymentInfo => 'Informacje o płatnościach';

  @override
  String get profileEditSaveDetails => 'Zapisz szczegóły';

  @override
  String get profileEditBankRegion => 'Region bankowy';

  @override
  String get profileEditEurope => 'Europa';

  @override
  String get profileEditSortCode => 'Kod sortujący';

  @override
  String get profileEditExample112233 => 'Przykład: 112233';

  @override
  String get profileEditNumber => 'Numer konta';

  @override
  String get profileEdit8Digits => '8 cyfr';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'W przypadku przelewów krajowych w Wielkiej Brytanii należy podać kod sortujący + numer konta.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Przykład: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 lub 11 znaków';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'Nazwisko posiadacza konta pochodzi z pełnego imienia i nazwiska podanego w profilu.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/username lub nazwa użytkownika';

  @override
  String get profileEditRevolut => 'Revolut';

  @override
  String get profileEditPaypalMe => 'PayPal.me';

  @override
  String get profileEditWise => 'Wise';

  @override
  String get profileEditWisePayUsername => 'wise.com/pay/me/username';

  @override
  String get profileEditUk => 'Wielka Brytania';

  @override
  String get profileEditIbanLabel => 'IBAN';

  @override
  String get profileEditBicSwiftLabel => 'BIC / SWIFT';

  @override
  String get profileEditRevolutMe => 'Revolut.me';

  @override
  String get imageCropperAdjustAvatar => 'Dostosuj awatar';

  @override
  String get imageCropperAdjustTripImage => 'Dostosuj zdjęcie wycieczki';

  @override
  String get imageCropRotate => 'Obróć zdjęcie';

  @override
  String get imageCropReset => 'Resetuj kadrowanie';

  @override
  String get imageCropEditAction => 'Edytuj kadrowanie';

  @override
  String get imageCropZoomIn => 'Powiększ';

  @override
  String get imageCropZoomOut => 'Pomniejsz';

  @override
  String get imageCropZoomOnly => 'Zapisano tylko przyciętą wersję tego zdjęcia, więc możesz je tylko powiększyć.';

  @override
  String get imageCropLoadFailed => 'Nie udało się otworzyć tego zdjęcia.';

  @override
  String get imageCropSaveFailed => 'Nie udało się zapisać nowego kadrowania. Spróbuj ponownie.';

  @override
  String get imageCropChanged => 'To zdjęcie zostało w międzyczasie zmienione. Zamknij ten ekran i otwórz go ponownie.';

  @override
  String get copyAction => 'Kopiuj';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'Funt brytyjski';

  @override
  String get currencyNameChf => 'Frank szwajcarski';

  @override
  String get currencyNameNok => 'Korona norweska';

  @override
  String get currencyNameSek => 'Korona szwedzka';

  @override
  String get currencyNameDkk => 'Korona duńska';

  @override
  String get currencyNamePln => 'Złoty polski';

  @override
  String get currencyNameCzk => 'Korona czeska';

  @override
  String get currencyNameHuf => 'Forint węgierski';

  @override
  String get currencyNameRon => 'Lej rumuński';

  @override
  String get currencyNameBgn => 'Lew bułgarski';

  @override
  String get currencyNameIsk => 'Korona islandzka';

  @override
  String get currencyNameAll => 'Lek albański';

  @override
  String get currencyNameBam => 'Bośnia i Hercegowina Mark';

  @override
  String get currencyNameByn => 'Rubel białoruski';

  @override
  String get currencyNameMdl => 'Leu mołdawski';

  @override
  String get currencyNameMkd => 'Denar macedoński';

  @override
  String get currencyNameRsd => 'Dinar serbski';

  @override
  String get currencyNameUah => 'Hrywna ukraińska';

  @override
  String get currencyNameGel => 'Lari gruzińskie';

  @override
  String get currencyNameTry => 'Lira turecka';

  @override
  String get currencyNameUsd => 'Dolar amerykański';

  @override
  String get currencyNameJpy => 'Jen japoński';

  @override
  String get currencyNameCny => 'Juan chiński';

  @override
  String get currencyNameCad => 'Dolar kanadyjski';

  @override
  String get currencyNameAud => 'Dolar australijski';

  @override
  String get currencyNameRub => 'Rubel rosyjski';

  @override
  String get currencyNameMxn => 'Peso meksykańskie';

  @override
  String get currencyNameBrl => 'Real brazylijski';

  @override
  String get currencyNameArs => 'Peso argentyńskie';

  @override
  String get currencyNameClp => 'Peso chilijskie';

  @override
  String get currencyNameCop => 'Peso kolumbijskie';

  @override
  String get currencyNamePen => 'Sol peruwiański';

  @override
  String get currencyNameUyu => 'Peso urugwajskie';

  @override
  String get currencyNameBob => 'Boliviano boliwijskie';

  @override
  String get currencyNamePyg => 'Guarani paragwajskie';

  @override
  String get currencyNameCrc => 'Colon kostarykański';

  @override
  String get currencyNameDop => 'Peso dominikańskie';

  @override
  String get currencyNameGtq => 'Quetzal gwatemalski';

  @override
  String get currencyNamePab => 'Balboa panamski';

  @override
  String get currencyNameHnl => 'Lempira honduraska';

  @override
  String get currencyNameNio => 'Cordoba nikaraguańska';

  @override
  String get currencyNameJmd => 'Dolar jamajski';

  @override
  String get currencyNameBbd => 'Dolar barbadoski';

  @override
  String get currencyNameBsd => 'Dolar bahamski';

  @override
  String get currencyNameTtd => 'Dolar trynidadzki';

  @override
  String get currencyNameXcd => 'Dolar wschodniokaraibski';

  @override
  String get currencyNameBzd => 'Dolar belizeński';

  @override
  String get currencyNameAwg => 'Florin arubański';

  @override
  String get currencyNameBmd => 'Dolar bermudzki';

  @override
  String get currencyNameKyd => 'Dolar kajmański';

  @override
  String get currencyNameKrw => 'Won południowokoreański';

  @override
  String get currencyNameInr => 'Rupia indyjska';

  @override
  String get currencyNameThb => 'Baht tajski';

  @override
  String get currencyNameVnd => 'Dong wietnamski';

  @override
  String get currencyNameIdr => 'Rupia indonezyjska';

  @override
  String get currencyNameMyr => 'Ringgit malezyjski';

  @override
  String get currencyNameSgd => 'Dolar singapurski';

  @override
  String get currencyNamePhp => 'Peso filipińskie';

  @override
  String get currencyNameHkd => 'Dolar hongkoński';

  @override
  String get currencyNameTwd => 'Nowy dolar tajwański';

  @override
  String get currencyNameLkr => 'Rupia lankijska';

  @override
  String get currencyNameNpr => 'Rupia nepalska';

  @override
  String get currencyNameBdt => 'Taka bengalska';

  @override
  String get currencyNamePkr => 'Rupia pakistańska';

  @override
  String get currencyNameKhr => 'Riel kambodżański';

  @override
  String get currencyNameLak => 'Kip laotański';

  @override
  String get currencyNameMmk => 'Kiat birmański';

  @override
  String get currencyNameMnt => 'Tugrik mongolski';

  @override
  String get currencyNameMop => 'Pataca Makau';

  @override
  String get currencyNameBnd => 'Dolar brunejski';

  @override
  String get currencyNameMvr => 'Rupia malediwska';

  @override
  String get currencyNameBtn => 'Ngultrum bhutański';

  @override
  String get currencyNameKzt => 'Tenge kazachskie';

  @override
  String get currencyNameUzs => 'Som uzbecki';

  @override
  String get currencyNameKgs => 'Som kirgiski';

  @override
  String get currencyNameTjs => 'Somoni tadżyckie';

  @override
  String get currencyNameAzn => 'Manat azerski';

  @override
  String get currencyNameAmd => 'Dram armeński';

  @override
  String get currencyNameAed => 'Dirham ZEA';

  @override
  String get currencyNameSar => 'Rial saudyjski';

  @override
  String get currencyNameQar => 'Rial katarski';

  @override
  String get currencyNameOmr => 'Rial omański';

  @override
  String get currencyNameKwd => 'Dinar kuwejcki';

  @override
  String get currencyNameBhd => 'Dinar bahrański';

  @override
  String get currencyNameJod => 'Dinar jordański';

  @override
  String get currencyNameIls => 'Nowy szekel izraelski';

  @override
  String get currencyNameLbp => 'Funt libański';

  @override
  String get currencyNameIqd => 'Dinar iracki';

  @override
  String get currencyNameZar => 'Rand południowoafrykański';

  @override
  String get currencyNameEgp => 'Funt egipski';

  @override
  String get currencyNameMad => 'Dirham marokański';

  @override
  String get currencyNameTnd => 'Dinar tunezyjski';

  @override
  String get currencyNameDzd => 'Dinar algierski';

  @override
  String get currencyNameKes => 'Szyling kenijski';

  @override
  String get currencyNameTzs => 'Szyling tanzański';

  @override
  String get currencyNameUgx => 'Szyling ugandyjski';

  @override
  String get currencyNameRwf => 'Frank ruandyjski';

  @override
  String get currencyNameEtb => 'Birr etiopski';

  @override
  String get currencyNameGhs => 'Cedi ghańskie';

  @override
  String get currencyNameNgn => 'Naira nigeryjska';

  @override
  String get currencyNameXof => 'Frank CFA';

  @override
  String get currencyNameXaf => 'Frank CFA BEAC';

  @override
  String get currencyNameMur => 'Rupia maurytyjska';

  @override
  String get currencyNameScr => 'Rupia seszelska';

  @override
  String get currencyNameNad => 'Dolar namibijski';

  @override
  String get currencyNameBwp => 'Pula botswańska';

  @override
  String get currencyNameZmw => 'Kwacha zambijska';

  @override
  String get currencyNameMzn => 'Metical mozambicki';

  @override
  String get currencyNameAoa => 'Kwanza angolska';

  @override
  String get currencyNameMga => 'Ariary malgaski';

  @override
  String get currencyNameCve => 'Escudo zielonoprzylądkowe';

  @override
  String get currencyNameGmd => 'Dalasi gambijskie';

  @override
  String get currencyNameNzd => 'Dolar nowozelandzki';

  @override
  String get currencyNameFjd => 'Dolar fidżyjski';

  @override
  String get currencyNameXpf => 'Frank CFP';

  @override
  String get currencyNameWst => 'Tala samoańskie';

  @override
  String get currencyNameVuv => 'Vatu wanuackie';

  @override
  String get currencyNameTop => 'Pa’anga tongijska';

  @override
  String get currencyNamePgk => 'Kina papuańska';

  @override
  String get expenseCategoryFood => 'Jedzenie';

  @override
  String get expenseCategoryGroceries => 'Artykuły spożywcze';

  @override
  String get expenseCategoryFuel => 'Paliwo';

  @override
  String get expenseCategoryTransport => 'Transport';

  @override
  String get expenseCategoryAccommodation => 'Zakwaterowanie';

  @override
  String get expenseCategoryActivities => 'Atrakcje';

  @override
  String get expenseCategoryTickets => 'Bilety';

  @override
  String get expenseCategoryShopping => 'Zakupy';

  @override
  String get expenseCategoryParty => 'Imprezy';

  @override
  String get expenseCategoryParking => 'Parkowanie';

  @override
  String get expenseCategoryOther => 'Inne';

  @override
  String get shellTripAlreadyInListOpened => 'Wycieczka znajduje się już na Twojej liście. Otworzyliśmy ją dla Ciebie.';

  @override
  String get shellJoinedTripFromInviteLink => 'Dołączyłem do wycieczki poprzez link z zaproszeniem.';

  @override
  String get shellFailedToOpenInviteLink => 'Nie udało się otworzyć linku z zaproszeniem.';

  @override
  String get shellFailedToOpenFriendLink => 'Nie udało się otworzyć linku znajomego.';

  @override
  String get shellTripInviteTitle => 'Zaproszenie na wycieczkę';

  @override
  String get shellNoAction => 'Nie';

  @override
  String get shellYesAction => 'Tak';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Tylko twórca wycieczki może usunąć tę wycieczkę.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Usunąć można wyłącznie aktywne wycieczki.';

  @override
  String get shellTripDeleted => 'Wycieczka została usunięta.';

  @override
  String get shellFailedToDeleteTrip => 'Nie udało się usunąć wycieczki.';

  @override
  String get shellFailedToLoadNotifications => 'Nie udało się załadować powiadomień.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Nowe powiadomienie: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Nie udało się zaktualizować powiadomień.';

  @override
  String get shellMarkAllAsReadAction => 'Oznacz wszystko jako przeczytane';

  @override
  String get shellEarlierSection => 'Wcześniej';

  @override
  String get shellShowMoreEarlierAction => 'Pokaż więcej wcześniejszych wpisów';

  @override
  String get shellLoadingMore => 'Ładowanie kolejnych danych...';

  @override
  String get shellLoadMoreNotificationsAction => 'Pobierz więcej powiadomień';

  @override
  String get shellTripNoLongerAvailable => 'Ta wycieczka nie jest już dostępna.';

  @override
  String get shellFailedToOpenTrip => 'Nie udało się otworzyć wycieczki.';

  @override
  String get pushExpenseNotFound => 'Tego wydatku nie ma już w podróży.';

  @override
  String get shellYesterday => 'Wczoraj';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Jesteś już członkiem wycieczki „$tripName”. Czy chcesz otworzyć tę wycieczkę teraz?\n\nZaprosił: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Czy chcesz dołączyć do wycieczki „$tripName”?\n\nZaprosił: $inviterName';
  }

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Wycieczka została utworzona, ale nie udało się przesłać zdjęcia.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Wycieczka utworzona, ale nie udało się przesłać zdjęcia: $arg1';
  }

  @override
  String get tripsLoadMore => 'Pobierz więcej';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return 'Usunąć „$arg1”? Jest to dozwolone wyłącznie przed dodaniem jakichkolwiek wydatków.';
  }

  @override
  String get tripsFrom => 'Z';

  @override
  String get tripsSelectDate => 'Wybierz datę';

  @override
  String get tripsTo => 'Do';

  @override
  String get tripsMainCurrency => 'Waluta główna';

  @override
  String get tripsSelectStartDate => 'Wybierz, kiedy zaczyna się podróż.';

  @override
  String get tripsEndDateOptional => 'Opcjonalnie';

  @override
  String get tripsClearEndDate => 'Usuń datę końca';

  @override
  String get workspaceTripMembers => 'Uczestnicy wycieczki';

  @override
  String get workspaceFailedToLoadFriends => 'Nie udało się załadować znajomych.';

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'Brak dostępnych znajomych. Najpierw dodaj znajomych.';

  @override
  String get workspaceSettle => 'Rozlicz';

  @override
  String get workspaceOwesToTheGroup => 'Zobowiązania wobec grupy';

  @override
  String get workspaceOpenFlow => 'Szczegóły';

  @override
  String get workspaceReadyToSettle => 'Gotowi do rozliczenia';

  @override
  String get workspaceIMReady => 'Jestem gotowy';

  @override
  String get workspaceGetsBackFromTheGroup => 'Ma otrzymać pieniądze od grupy';

  @override
  String get workspaceSettledWithTheGroup => 'Uzgodnione z grupą';

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Wszyscy uczestnicy muszą zaznaczyć, że są gotowi, przed rozpoczęciem rozliczeń.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Oznaczyłeś, że jesteś gotowy do rozliczenia.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Usunięto oznaczenie „gotowe do rozliczenia”.';

  @override
  String get workspaceReminderSent => 'Wysłano przypomnienie.';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Tylko twórca wycieczki może edytować tę wycieczkę.';

  @override
  String get workspaceTripUpdated => 'Wycieczka zaktualizowana.';

  @override
  String get workspaceFailedToUpdateTrip => 'Nie udało się zaktualizować wycieczki.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Brak połączenia z internetem. Wydatek zostanie zapisany bez zdjęcia paragonu.';

  @override
  String get workspaceRandomPicker => 'Losowanie';

  @override
  String get workspaceCurrency => 'Waluta';

  @override
  String get workspaceCategory => 'Kategoria';

  @override
  String get workspaceCustomCategory => 'Kategoria niestandardowa';

  @override
  String get workspaceApartmentRentParkingEtc => 'Czynsz za mieszkanie, parking itp.';

  @override
  String get workspaceEnterACustomCategory => 'Wprowadź własną kategorię.';

  @override
  String get workspacePickAnExpenseCategory => 'Wybierz kategorię wydatków.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'Nazwa kategorii musi składać się z co najmniej 2 znaków.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'Nazwa kategorii musi mieć maksymalnie 64 znaki.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'Suma procentowych podziałów musi wynosić 100%.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Liczba udziałów musi być większa od 0 dla każdego uczestnika.';

  @override
  String get workspaceMemberProfile => 'Profil członka';

  @override
  String get workspaceTripOwner => 'Organizator wycieczki';

  @override
  String get workspaceMember => 'Członek';

  @override
  String get workspaceReadyForSettlement => 'Gotowe do rozliczenia';

  @override
  String get workspaceNotReadyForSettlement => 'Nie gotowy do rozliczenia';

  @override
  String get workspaceBankDetails => 'Dane bankowe';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'Dane dotyczące numeru IBAN i wypłat zostaną dodane w tym miejscu w kolejnej aktualizacji.';

  @override
  String get workspacePaymentDetails => 'Szczegóły płatności';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Ten uczestnik nie dodał jeszcze danych dotyczących wypłaty.';

  @override
  String get workspaceBankTransfer => 'Przelew bankowy';

  @override
  String get workspaceHolder => 'Posiadacz';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'Nie udało się otworzyć linku do płatności.';

  @override
  String get workspaceTripActivity => 'Aktywność związana z podróżą';

  @override
  String get workspacePaidExpenses => 'Pokryte wydatki';

  @override
  String get workspacePaidTotal => 'Łączna kwota do zapłaty';

  @override
  String get workspaceInvolvedIn => 'Zaangażowany w';

  @override
  String get workspaceCurrentTrip => 'Bieżąca podróż';

  @override
  String get workspaceCommonTrips => 'Wspólne podróże';

  @override
  String get workspaceLoadingCommonTrips => 'Ładowanie wspólnych podróży…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Nie znaleziono jeszcze wspólnych podróży.';

  @override
  String get workspaceLoadingMoreExpenses => 'Ładowanie kolejnych wydatków...';

  @override
  String get workspaceTripFinished => 'Wycieczka zakończona';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'Rozliczenia są odblokowane dla tej podróży.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Zakończ wycieczkę, aby rozpocząć rozliczenia.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 oznaczył przelew jako wysłany.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Oczekiwanie na oznaczenie przez $arg1 jako opłacone.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 potwierdził otrzymanie płatności.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Oczekiwanie na potwierdzenie od $arg1.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Wszystkie rozliczenia związane z podróżą są w pełni zakończone.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Stan końcowy po potwierdzeniu wszystkich przelewów.';

  @override
  String get workspaceSettlementFlow => 'Przebieg rozliczenia';

  @override
  String get workspaceActions => 'Działania';

  @override
  String get workspaceQuickPay => 'Szybka płatność';

  @override
  String get workspacePayWithRevolut => 'Płać za pomocą Revolut';

  @override
  String get workspacePayWithPaypal => 'Płać przez PayPal';

  @override
  String get workspacePayWithWise => 'Płać za pomocą Wise';

  @override
  String get workspaceTransferIsConfirmed => 'Przelew został potwierdzony.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Oczekiwanie na wykonanie kolejnego kroku przez drugiego uczestnika.';

  @override
  String get workspaceSendReminder => 'Wyślij przypomnienie';

  @override
  String get workspaceInProgress => 'W trakcie realizacji';

  @override
  String get workspaceNoRecentActivityYet => 'Brak ostatnich działań.';

  @override
  String get workspaceUnknownTime => 'Nieznany czas';

  @override
  String get workspaceJustNow => 'Właśnie teraz';

  @override
  String workspaceMinAgo(Object arg1) {
    return '$arg1 min temu';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return '$arg1 godz. temu';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return '$arg1 dni temu';
  }

  @override
  String get friendsRemoveFriend => 'Usuń znajomego';

  @override
  String get friendsRemoveThisFriend => 'Usunąć tego znajomego?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 zostanie usunięty z listy znajomych. Możesz dodać tę osobę ponownie później.';
  }

  @override
  String get friendsContinue => 'Kontynuuj';

  @override
  String get friendsFriendRemoved => 'Zuszyto znajomego.';

  @override
  String get friendsCouldNotRemoveFriend => 'Nie udało się usunąć znajomego.';

  @override
  String get friendsFriendProfile => 'Profil użytkownika';

  @override
  String get friendsMoreActions => 'Więcej działań';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Ten znajomy nie dodał jeszcze danych dotyczących wypłaty.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'Nie udało się teraz wczytać wspólnych podróży.';

  @override
  String friendsMembers(Object arg1) {
    return 'Uczestnicy: $arg1';
  }

  @override
  String get friendsRequests => 'Prośby';

  @override
  String get friendsIncomingRequestSubtitle => 'chce się zaprzyjaźnić';

  @override
  String get friendsOutgoingInviteSubtitle => 'Wysłano zaproszenie';

  @override
  String get friendsNoPendingActivity => 'Brak zaproszeń do grona znajomych';

  @override
  String get friendsDecline => 'Odrzuć';

  @override
  String get friendsAccept => 'Akceptuj';

  @override
  String get friendsNoFriendsYet => 'Nie masz jeszcze znajomych';

  @override
  String get friendsUser => 'Użytkownik';

  @override
  String get friendsScanQr => 'Zeskanuj kod QR';

  @override
  String get friendsMyQr => 'Mój kod QR';

  @override
  String get friendsScanFriendQrTitle => 'Zeskanuj kod QR znajomego';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Umieść kod QR znajomego w ramce';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Trzymaj kod QR w kadrze';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return 'Dodaj $arg1 do znajomych?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 otrzyma Twoje zaproszenie do grona znajomych.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return 'Czy zaakceptować zaproszenie do grona znajomych od $arg1?';
  }

  @override
  String get friendsMyFriendQrTitle => 'My Friend QR';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Dodaj mnie na Splyto.';

  @override
  String get friendsTripSplitFriendCode => 'Link do znajomego w Splyto';

  @override
  String get shareAction => 'Udostępnij';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'Kod QR nie jest prawidłowym kodem znajomego.';

  @override
  String get friendsYouCannotAddYourself => 'Nie można dodać siebie samego.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Ten użytkownik znajduje się już na Twojej liście znajomych.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'Zaproszenie do tego użytkownika zostało już wysłane.';

  @override
  String get friendsFriendRequestProcessed => 'Prośba o dodanie do znajomych została przetworzona.';

  @override
  String get friendsFailedToProcessFriendQr => 'Nie udało się przetworzyć kodu QR znajomego.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Nie udało się załadować Twojego profilu użytkownika.';

  @override
  String get friendsMyProfile => 'Mój profil';

  @override
  String get friendsFriendAdded => 'Dodano znajomego.';

  @override
  String get friendsRequestDeclined => 'Wniosek odrzucony.';

  @override
  String get friendsFailedToUpdateRequest => 'Nie udało się zaktualizować żądania.';

  @override
  String get friendsKeep => 'Zachowaj';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Zaproszenie do $arg1 zostało anulowane.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Nie udało się anulować zaproszenia.';

  @override
  String get analyticsDailySpending => 'Codzienne wydatki';

  @override
  String get analyticsByCategory => 'Według kategorii';

  @override
  String get friendsAddFriend => 'Dodaj znajomego';

  @override
  String get friendsInviteAction => 'Zaproś';

  @override
  String get paymentHolderNameCopied => 'Skopiowano nazwisko posiadacza.';

  @override
  String get paymentIbanCopied => 'Skopiowano numer IBAN.';

  @override
  String get paymentSwiftCopied => 'Kopiowano z SWIFT.';

  @override
  String get paymentRevtagCopied => 'Revtag skopiowany.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Nie udało się skopiować do schowka.';

  @override
  String get paymentCopied => 'Skopiowano.';

  @override
  String get paymentRequestAction => 'Poproś o płatność';

  @override
  String get paymentRecordAction => 'Rejestruj płatności';

  @override
  String get paymentRequestSheetTitle => 'Poproś o płatność';

  @override
  String get paymentRecordSheetTitle => 'Rejestruj płatności';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Poproś $arg1 o zapłacenie kwoty, którą obecnie jest ci winien.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Użyj tej opcji po dokonaniu płatności na rzecz $arg1 poza platformą Splyto. Osoba ta potwierdzi jej otrzymanie.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Maksymalnie $arg1';
  }

  @override
  String get paymentNoteHint => 'Przelew bankowy, Revolut, gotówka...';

  @override
  String get paymentAmountPositiveError => 'Kwota musi być większa od zera.';

  @override
  String get paymentAmountTooHighError => 'Kwota nie może przekraczać salda należności.';

  @override
  String get paymentRequestCreated => 'Wysłano prośbę o płatność.';

  @override
  String get paymentRecordedWaiting => 'Płatność zarejestrowana. Oczekujemy na potwierdzenie.';

  @override
  String get paymentConfirmTitle => 'Potwierdź płatność';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Potwierdź, że otrzymałeś $arg1 od $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Płatność potwierdzona.';

  @override
  String get paymentCancelRecordTitle => 'Anuluj zapis płatności';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'Anulować zapis Twojej płatności na kwotę $arg1 dla osoby $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Rejestracja płatności została anulowana.';

  @override
  String get paymentNotReceivedTitle => 'Płatność nie została otrzymana';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'Czy oznaczyć płatność $arg1 od $arg2 jako nieotrzymaną?';
  }

  @override
  String get paymentMarkedNotReceived => 'Płatność oznaczona jako nieotrzymana.';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Otwarte prośby o płatność: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Płatności oczekujące na potwierdzenie: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Zarejestrowane płatności';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 poprosił $arg2 o płatność';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 zapłacił $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Wniosek o płatność';

  @override
  String get paymentAwaitingConfirmationStatus => 'Oczekiwanie na potwierdzenie';

  @override
  String get paymentReviewRequestAction => 'Wniosek o weryfikację';

  @override
  String get paymentViewDetailsAction => 'Szczegóły płatności';

  @override
  String get paymentMarkPaidAction => 'Zapłaciłem';

  @override
  String get paymentDeclineAction => 'Odrzuć';

  @override
  String get paymentRequestReviewTitle => 'Prośba o płatność';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 poprosił Cię o $arg2. Dokonaj płatności poza Splyto, a następnie oznacz ją jako opłaconą.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Oznaczyć prośbę jako opłaconą?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Potwierdź dopiero po dokonaniu płatności $arg1 na rzecz $arg2 poza platformą Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Oznaczone jako opłacone. Oczekiwanie na potwierdzenie.';

  @override
  String get paymentRequestCancelTitle => 'Anulować żądanie płatności?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Czy chcesz anulować swoją prośbę $arg1 skierowaną do $arg2?';
  }

  @override
  String get paymentRequestCancelled => 'Żądanie płatności zostało anulowane.';

  @override
  String get paymentRequestDeclineTitle => 'Odrzucić prośbę o płatność?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Odrzucić prośbę o zapłatę kwoty $arg1 od osoby $arg2? Ta osoba otrzyma powiadomienie.';
  }

  @override
  String get paymentRequestDeclined => 'Prośba o płatność została odrzucona.';

  @override
  String get paymentPendingBeforeFinish => 'Przed ostatecznym rozliczeniem należy rozstrzygnąć otwarte wnioski o płatność i niepotwierdzone płatności.';

  @override
  String get notificationPaymentRequestedTitle => 'Wniosek o płatność';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 poprosił Cię o $arg2.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Otrzymałeś prośbę o płatność.';

  @override
  String get notificationPaymentRequestSentTitle => 'Wysłano żądaną płatność';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 oznaczył Twoje zlecenie płatnicze $arg2 jako opłacone.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Twoje zlecenie płatnicze zostało oznaczone jako opłacone.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Anulowano prośbę o płatność';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 anulował żądanie płatności $arg2.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Żądanie płatności zostało anulowane.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Odmowa prośby o płatność';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 odrzucił Twoją prośbę o płatność $arg2.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Twoja prośba o płatność została odrzucona.';

  @override
  String get notificationPaymentSentTitle => 'Płatność oznaczona jako wysłana';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 oznaczył $arg2 jako zapłacone na Twoją rzecz.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Płatność została oznaczona jako wysłana do Ciebie.';

  @override
  String get notificationPaymentConfirmedTitle => 'Płatność potwierdzona';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 potwierdził otrzymanie od Ciebie kwoty $arg2.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Twoja płatność została potwierdzona.';

  @override
  String get notificationPaymentCancelledTitle => 'Płatność anulowana';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 anulował oznaczenie płatności $arg2.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Znacznik płatności został anulowany.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Płatność nie została otrzymana';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 oznaczył płatność $arg2 jako nieotrzymaną.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Płatność została oznaczona jako nieotrzymana.';

  @override
  String get quickStartTitle => 'Szybki start';

  @override
  String get quickStartCreateTitle => 'Solo lub ze znajomymi';

  @override
  String get quickStartCreateBody => 'Utwórz wycieczkę dla siebie lub grupy. Dodaj znajomych przez link lub kod QR i zaproś ich.';

  @override
  String get quickStartExpenseTitle => 'Wydatki w wielu walutach';

  @override
  String get quickStartExpenseBody => 'Wybierz, kto zapłacił i jak podzielić. Inne waluty są przeliczane po kursie z dnia zakupu, nawet jeśli dodasz je później.';

  @override
  String get quickStartSettleTitle => 'Rozliczaj się łatwo';

  @override
  String get quickStartSettleBody => 'Zobacz, kto komu ile jest winien, zapłać w dogodny sposób i potwierdź to w aplikacji.';

  @override
  String get quickStartAnalyticsTitle => 'Budżet i wydatki';

  @override
  String get quickStartAnalyticsBody => 'Ustaw budżet wycieczki lub grupy i sprawdzaj wydatki według kategorii, wycieczek i dni.';

  @override
  String get quickStartMapTitle => 'Zachowaj swoje miejsca';

  @override
  String get quickStartMapBody => 'Dodaj odwiedzone miasta do swojej prywatnej mapy podróży. Widzisz ją tylko Ty.';

  @override
  String get quickStartLiveTitle => 'Znajdźcie się nawzajem';

  @override
  String get quickStartLiveBody => 'W wycieczkach grupowych udostępniaj swoją lokalizację na żywo przez wybrany czas. Widzą ją uczestnicy wycieczki, a Ty możesz zakończyć w dowolnej chwili.';

  @override
  String get quickStartNext => 'Dalej';

  @override
  String get quickStartBack => 'Powrót';

  @override
  String get quickStartSkip => 'Pomiń';

  @override
  String get quickStartCreateAction => 'Utwórz wycieczkę';

  @override
  String get quickStartSignUpAction => 'Zarejestruj się';

  @override
  String quickStartStep(int step, int total) {
    return 'Krok $step z $total';
  }

  @override
  String get workspaceTripTotal => 'Suma za wycieczkę';

  @override
  String get workspacePersonalTotal => 'Łączna kwota wydatków';

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Masz do otrzymania $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Uczestnicy: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Wyszukiwanie wydatków';

  @override
  String get workspaceExpensesToday => 'Dzisiaj';

  @override
  String get workspaceClearSearch => 'Czyste wyszukiwanie';

  @override
  String get workspaceSearchLoadedHint => 'Wyszukiwanie obejmuje załadowane wydatki. Załaduj więcej, aby uwzględnić starsze wydatki.';

  @override
  String get workspaceNoExpenseMatches => 'Brak pasujących wydatków';

  @override
  String get workspaceNoExpenseMatchesBody => 'Spróbuj wykonać inne wyszukiwanie lub wyczyść je, aby wyświetlić wszystkie załadowane wydatki.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Dodaj swój pierwszy wydatek, aby rozpocząć śledzenie swoich wydatków.';

  @override
  String get workspaceEmptyGroupExpenses => 'Dodaj swój pierwszy wspólny wydatek, aby zobaczyć udział każdego z uczestników.';

  @override
  String get workspaceLoadMoreExpenses => 'Załaduj więcej wydatków';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Pierwotna kwota: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Komentarze: $count';
  }

  @override
  String get workspaceLoadErrorTitle => 'Nie udało się załadować tej wycieczki';

  @override
  String get workspaceCachedWarning => 'Wyświetlanie zapisanych danych. Mogą one być nieaktualne.';

  @override
  String get workspaceActivityTab => 'Aktywność';

  @override
  String get workspaceLoadingTrip => 'Ładowanie wycieczki';

  @override
  String get workspaceRefreshFailed => 'Odświeżanie nie powiodło się';

  @override
  String get expenseDetailsTitle => 'Szczegóły wydatków';

  @override
  String get expenseReceiptUploading => 'Przesyłanie paragonu…';

  @override
  String get expenseReceiptUploadOnSave => 'Paragon zostanie przesłany po zapisaniu.';

  @override
  String get expenseCommentsLoadFailed => 'Nie udało się załadować komentarzy. Spróbuj ponownie.';

  @override
  String get expenseReplyAction => 'Odpowiedz';

  @override
  String get expenseReplyHint => 'Napisz odpowiedź…';

  @override
  String expenseReplyTo(String name) {
    return 'Odpowiedz $name';
  }

  @override
  String get balanceEmptyBody => 'Salda pojawiają się po dodaniu wydatków.';

  @override
  String get balanceAfterPayments => 'Salda obejmują potwierdzone płatności.';

  @override
  String get settlementEmptyActive => 'Przed rozpoczęciem ostatecznych rozliczeń zaznacz wszystkich jako gotowych.';

  @override
  String get settlementEmptyClosed => 'Dla tej wycieczki nie ma żadnych przelewów.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return 'Potwierdzono $count z $total przelewów';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count z $total członków gotowych';
  }

  @override
  String get settlementMemberReady => 'Gotowe';

  @override
  String get settlementMemberNotReady => 'Nie gotowy';

  @override
  String get activityLoadFailed => 'Nie udało się odświeżyć aktywności. Wszelkie widoczne wpisy mogą być nieaktualne.';

  @override
  String get activityMember => 'Uczestnik wycieczki';

  @override
  String get friendsEmptyBody => 'Dodaj znajomych za pomocą kodu QR lub wyślij im swój link.';

  @override
  String get friendsDeclineAction => 'Odrzuć';

  @override
  String get friendsLoading => 'Ładowanie znajomych';

  @override
  String get memberActivityScope => 'Na podstawie wprowadzonych wydatków; kwota ta może nie obejmować całej podróży.';

  @override
  String get sharedTripsLoadedLimit => 'Wyświetla maksymalnie 20 udostępnionych wycieczek.';

  @override
  String get memberRemoveTitle => 'Usunąć uczestnika?';

  @override
  String memberRemoveBody(String name) {
    return 'Usunąć $name z tej podróży? Jest to możliwe tylko wtedy, gdy osoba ta nie ma żadnych wydatków, rozliczeń ani sald.';
  }

  @override
  String get memberRemoveAction => 'Usuń z wycieczki';

  @override
  String memberRemoved(String name) {
    return '$name został usunięty z wycieczki.';
  }

  @override
  String get profilePaymentNotAdded => 'Jeszcze nie dodano';

  @override
  String get friendRelationshipLabel => 'Przyjaciel';

  @override
  String get sharedTripsEmptyBody => 'W tym miejscu pojawią się wycieczki, do których oboje dołączycie.';

  @override
  String get analyticsAllTrips => 'Wszystkie wycieczki';

  @override
  String get analyticsByTrip => 'W ramach wycieczki';

  @override
  String get analyticsYourSpending => 'Twoje wydatki';

  @override
  String get analyticsActiveArchived => 'Aktywne i zarchiwizowane wycieczki';

  @override
  String get analyticsTrips => 'Wycieczki';

  @override
  String get analyticsPaidByMember => 'Opłata uiszczana przez uczestnika';

  @override
  String get analyticsYouPaid => 'Zapłaciłeś.';

  @override
  String get analyticsYouGetBack => 'Do otrzymania';

  @override
  String get analyticsYouOwe => 'Do zapłaty';

  @override
  String get analyticsPaidForOthers => 'Zapłacono za innych';

  @override
  String get analyticsOthersPaidForYou => 'Inni zapłacili za ciebie';

  @override
  String get analyticsParticipants => 'Uczestnicy';

  @override
  String get analyticsYourCategories => 'Twoje wydatki według kategorii';

  @override
  String get analyticsTripTotalByCategory => 'Suma podróży według kategorii';

  @override
  String get analyticsLargestShares => 'Moje największe udziały w wydatkach';

  @override
  String get analyticsLargestExpenses => 'Największe wydatki';

  @override
  String get analyticsSpendingByTrip => 'Twoje wydatki w podziale na wycieczki';

  @override
  String get analyticsEmptyTitle => 'Na razie nie ma żadnych wydatków';

  @override
  String get analyticsEmptyBody => 'Twoje wydatki pojawią się tutaj po dodaniu wydatków do podróży.';

  @override
  String get analyticsPeriodEmptyBody => 'Nie ma żadnych kosztów związanych z tym widokiem. Spróbuj wybrać inną wycieczkę lub okres.';

  @override
  String get analyticsLoadFailed => 'Nie udało się załadować pełnego raportu wydatków. Spróbuj ponownie.';

  @override
  String get analyticsLastLoaded => 'Wyświetlanie ostatniego pomyślnie załadowanego raportu.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydatków',
      many: '$count wydatków',
      few: '$count wydatki',
      one: '$count wydatek',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Opcje wycieczki';

  @override
  String get editTripAction => 'Edytuj wycieczkę';

  @override
  String get deleteTripAction => 'Usuń wycieczkę';

  @override
  String get inviteTripMembersAction => 'Zaproś uczestników';

  @override
  String get tripCoverPhoto => 'Zdjęcie w tle';

  @override
  String get tripInviteLaterHint => 'Możesz zapraszać osoby po utworzeniu wycieczki.';

  @override
  String get friendInviteToTrip => 'Zaproś na wycieczkę';

  @override
  String get friendChooseTrip => 'Wybierz wycieczkę';

  @override
  String get friendNoInvitableTrips => 'Brak dostępnych wycieczek. Możesz zapraszać znajomych do aktywnych wycieczek grupowych, którymi zarządzasz, o ile nie są oni już członkami lub nie mają zaproszenia oczekującego na akceptację.';

  @override
  String get friendTripInviteSent => 'Zaproszenie wysłane.';

  @override
  String get friendTripUnavailable => 'Ta wycieczka nie jest już dostępna dla tej czynności. Odśwież stronę i spróbuj ponownie.';

  @override
  String get friendTripActionFailed => 'Nie udało się wykonać tej czynności. Spróbuj ponownie.';

  @override
  String get profileContactDescription => 'Masz problem, sugestię lub pytanie dotyczące Splyto? Napisz do nas — chętnie pomożemy.';

  @override
  String get profileContactEmailAction => 'Napisz wiadomość e-mail';

  @override
  String get profileContactEmailUnavailable => 'Nie udało się otworzyć aplikacji pocztowej. Skopiuj adres i napisz do nas z poziomu swojej aplikacji pocztowej.';

  @override
  String get profilePrivacyPolicy => 'Polityka prywatności';

  @override
  String get addReceiptAction => 'Dodaj pokwitowanie';

  @override
  String get receiptPickFailed => 'Nie udało się załadować potwierdzenia. Spróbuj ponownie.';

  @override
  String get receiptPdfUnreadable => 'Nie udało się otworzyć tego pliku PDF. Może być uszkodzony lub chroniony hasłem.';

  @override
  String get receiptPdfTooLarge => 'Ten plik PDF jest za duży. Wybierz plik mniejszy niż 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'Dodane strony z pliku PDF: $added z $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Zaktualizuj Splyto';

  @override
  String get appUpdateRequiredBody => 'Ta wersja Splyto nie jest już obsługiwana. Zaktualizuj aplikację, aby dalej z niej korzystać. Twoje podróże i wydatki są bezpieczne.';

  @override
  String get appUpdateRecommendedBody => 'Dostępna jest nowa wersja Splyto.';

  @override
  String get appUpdateRecommendedTitle => 'Dostępna aktualizacja';

  @override
  String get appUpdateAction => 'Aktualizuj';

  @override
  String get appUpdateLaterAction => 'Później';

  @override
  String get receiptPhotoAccessDenied => 'W Ustawieniach zezwól aplikacji Splyto na dostęp do aparatu lub biblioteki zdjęć, a następnie spróbuj ponownie.';

  @override
  String get receiptPhotoLabel => 'Zdjęcie paragonu';

  @override
  String get replaceReceiptAction => 'Zastąp potwierdzenie';

  @override
  String get removeReceiptAction => 'Usuń potwierdzenie';

  @override
  String get restoreReceiptAction => 'Przywróć poprzedni paragon';

  @override
  String get expenseSplitBetween => 'Podział na';

  @override
  String get expenseCustomSplit => 'Indywidualny podział kosztów';

  @override
  String get expenseAdjustmentsLabel => 'Korekty';

  @override
  String get expenseAdjustmentFieldLabel => '+ lub −';

  @override
  String get expenseAdjustmentsHint => 'Dodaj lub odejmij każdej osobie. Reszta dzieli się po równo.';

  @override
  String get expenseAdjustmentsMustFit => 'Korekty nie mogą przekraczać sumy, a nikt nie może być winien mniej niż zero.';

  @override
  String get expenseItemsLabel => 'Pozycje';

  @override
  String get expenseAddItem => 'Dodaj pozycję';

  @override
  String get expenseRemoveItem => 'Usuń pozycję';

  @override
  String get expenseItemName => 'Pozycja';

  @override
  String get expenseItemExtra => 'Podatek lub napiwek';

  @override
  String get expenseItemsPeople => 'Osoby';

  @override
  String get expenseItemsEntered => 'Wpisano z paragonu';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered z $total';
  }

  @override
  String get expenseItemList => 'Lista pozycji';

  @override
  String expenseItemEach(String price) {
    return '$price za szt.';
  }

  @override
  String get expenseItemPriceEach => 'Cena za szt.';

  @override
  String get expenseItemQty => 'Ilość';

  @override
  String get expenseNextItem => 'Następna pozycja';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Pozycje $items + podatek lub napiwek $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Do sumy paragonu brakuje $amount';
  }

  @override
  String expenseItemsOver(String amount) {
    return 'O $amount więcej niż suma paragonu';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count',
      many: 'Zostało $count',
      few: 'Zostały $count',
      one: 'Został $count',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count z $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Wspólne z: $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Jeszcze nieprzypisane';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Wszystkie pozycje przypisane · $total';
  }

  @override
  String get expenseItemsExtraShort => 'Proporcjonalnie';

  @override
  String get expenseItemShared => 'Wspólne';

  @override
  String expenseItemsTotal(String total) {
    return 'Suma pozycji: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Pozycje muszą sumować się do $total.';
  }

  @override
  String get tripGuestAddAction => 'Dodaj osobę bez aplikacji';

  @override
  String get tripGuestNameLabel => 'Imię';

  @override
  String get tripGuestAddHint => 'Ta osoba nie potrzebuje aplikacji. To Ty wpisujesz, co zapłaciła, i oznaczasz jej płatności.';

  @override
  String get tripGuestBadge => 'Bez aplikacji';

  @override
  String get tripGuestRenameAction => 'Zmień imię';

  @override
  String tripGuestAdded(String name) {
    return 'Dodano: $name';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Cała kwota $amount podzielona';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Pozostała kwota do podziału: $amount';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount powyżej sumy';
  }

  @override
  String get profilePaymentSharingTitle => 'Udostępnij metody płatności w moich wycieczkach';

  @override
  String get profilePaymentSharingDescription => 'Zezwalaj zaakceptowanym uczestnikom podróży, które tworzę lub do których dołączam, na wyświetlanie moich metod płatności. Dotyczy to obecnych i przyszłych podróży. Możesz wyłączyć tę opcję w dowolnym momencie, aby zablokować dalszy dostęp.';

  @override
  String get memberPaymentDetailsNotShared => 'Metody płatności nie są udostępniane lub są obecnie niedostępne.';

  @override
  String get homeTripInvitations => 'Zaproszenia na wycieczkę';

  @override
  String get homeNoTripInvitations => 'Brak oczekujących zaproszeń na wycieczkę';

  @override
  String get homeInvitationsLoadFailed => 'Nie udało się załadować zaproszeń. Spróbuj ponownie.';

  @override
  String get homeInvitationResponseFailed => 'Nie udało się odpowiedzieć na zaproszenie. Spróbuj ponownie.';

  @override
  String get homeTripShareFailed => 'Nie udało się udostępnić wycieczki. Spróbuj ponownie.';

  @override
  String get settleStillToReceive => 'Jeszcze do otrzymania';

  @override
  String get settleStillToPay => 'Nadal do zapłacenia';

  @override
  String get settleStepReady => 'Gotowi';

  @override
  String get settleStepTripEnds => 'Koniec podróży';

  @override
  String get settleStepPay => 'Płatność';

  @override
  String get settleEstimateBadge => 'szacunek';

  @override
  String get settleAddedAllMyExpenses => 'Wszystkie moje wydatki są dodane';

  @override
  String get settleToYou => 'Dla ciebie';

  @override
  String get settleYouPaySection => 'Ty płacisz';

  @override
  String get settleBetweenOthers => 'Między pozostałymi';

  @override
  String get settlePaysYou => 'płaci tobie';

  @override
  String get settleYouPayRow => 'ty płacisz';

  @override
  String get settleRequestShort => 'Poproś';

  @override
  String get settleRecordShort => 'Zapłacone';

  @override
  String get memberHistoryPayment => 'Płatność';

  @override
  String get memberHistoryShare => 'udział';

  @override
  String get memberHistorySent => 'wysłano';

  @override
  String get memberHistoryReceived => 'otrzymano';

  @override
  String get memberPaymentsSent => 'Wysłano';

  @override
  String get memberPaymentsReceived => 'Otrzymano';

  @override
  String get expenseReceiptChip => 'Paragon';

  @override
  String get expenseTypeRestaurant => 'Restauracja';

  @override
  String get expenseTypeCafe => 'Kawiarnia';

  @override
  String get expenseTypeBar => 'Bar';

  @override
  String get expenseTypeFastFood => 'Fast food';

  @override
  String get expenseTypeSnacks => 'Przekąski';

  @override
  String get expenseTypeTaxi => 'Taksówka';

  @override
  String get expenseTypeFlight => 'Lot';

  @override
  String get expenseTypeTrain => 'Pociąg';

  @override
  String get expenseTypeBus => 'Autobus';

  @override
  String get expenseTypeCarRental => 'Wynajem auta';

  @override
  String get expenseTypeFerry => 'Prom';

  @override
  String get expenseTypePublicTransport => 'Komunikacja miejska';

  @override
  String get expenseTypeButton => 'Rodzaj';

  @override
  String get expenseTypeTitleFood => 'Rodzaj jedzenia';

  @override
  String get expenseTypeTitleTransport => 'Rodzaj transportu';

  @override
  String get expenseTypeOptional => 'opcjonalnie';

  @override
  String get expenseTypeNoneFood => 'Samo jedzenie';

  @override
  String get expenseTypeNoneTransport => 'Sam transport';

  @override
  String get expenseTypeCustom => 'Własny rodzaj…';

  @override
  String get expenseTypeCustomHint => 'Twój rodzaj';

  @override
  String get expenseTypeHotel => 'Hotel';

  @override
  String get expenseTypeHostel => 'Hostel';

  @override
  String get expenseTypeApartment => 'Apartament';

  @override
  String get expenseTypeCamping => 'Kemping';

  @override
  String get expenseTypeTitleAccommodation => 'Rodzaj noclegu';

  @override
  String get expenseTypeTitleActivities => 'Rodzaj aktywności';

  @override
  String get expenseTypeTitleShopping => 'Rodzaj zakupów';

  @override
  String get expenseTypeNoneAccommodation => 'Sam nocleg';

  @override
  String get expenseTypeNoneActivities => 'Sama aktywność';

  @override
  String get expenseTypeNoneShopping => 'Same zakupy';

  @override
  String memberHistoryPaid(String amount) {
    return 'zapłacono $amount';
  }

  @override
  String get tripBudgetEnable => 'Ustal budżet';

  @override
  String get tripBudgetSoloHint => 'Opcjonalny cel wydatków na tę wycieczkę.';

  @override
  String get tripBudgetGroupHint => 'Jeden wspólny budżet dla całej grupy.';

  @override
  String get tripBudgetAmount => 'Kwota budżetu';

  @override
  String get tripBudgetInvalid => 'Wprowadź kwotę od 0,01 do 999999999,99, z maksymalnie dwoma miejscami po przecinku.';

  @override
  String get tripBudgetTitle => 'Budżet wycieczki';

  @override
  String get tripBudgetGroupTitle => 'Budżet grupy';

  @override
  String get tripBudgetRemaining => 'Pozostałe';

  @override
  String get tripBudgetOver => 'Przekroczenie budżetu';

  @override
  String get tripBudgetSpent => 'Wydane';

  @override
  String get tripBudgetLimit => 'Budżet';

  @override
  String get travelMapTitle => 'Moja mapa podróży';

  @override
  String get travelMapSubtitle => 'Odwiedzone miejsca – specjalnie dla Ciebie.';

  @override
  String get travelMapHere => 'Byłem tutaj';

  @override
  String get travelMapAdd => 'Dodaj miejsce';

  @override
  String get travelMapSearch => 'Wyszukaj miasto i kraj';

  @override
  String get travelMapSearchAction => 'Wyszukiwanie';

  @override
  String get travelMapSearchHint => 'Na przykład: Lizbona, Portugalia';

  @override
  String get travelMapEmpty => 'Twoje kolejne wspomnienie zaczyna się tutaj';

  @override
  String get travelMapEmptyBody => 'Dodaj miasto, które odwiedziłeś, lub zamelduj się w miejscu, w którym obecnie się znajdujesz.';

  @override
  String get travelMapConfirm => 'Zapisać tę wizytę?';

  @override
  String get travelMapConfirmBody => 'Sprawdź miasto i datę przed zapisaniem ich na swojej prywatnej mapie.';

  @override
  String get travelMapDate => 'Data wizyty';

  @override
  String get travelMapSave => 'Zapisz na mojej mapie';

  @override
  String get travelMapCancel => 'Anuluj';

  @override
  String get travelMapClose => 'Zamknij';

  @override
  String get travelMapNoResults => 'Nie znaleziono miasta. Spróbuj dodać kraj do wyszukiwania.';

  @override
  String get travelMapLookupError => 'Nie można znaleźć miasta. Sprawdź połączenie lub dodaj miejsce ręcznie.';

  @override
  String get travelMapDenied => 'Dostęp do lokalizacji jest wyłączony. Nadal można ręcznie dodać miasto.';

  @override
  String get travelMapDisabled => 'Włącz usługi lokalizacyjne lub dodaj miasto ręcznie.';

  @override
  String get travelMapError => 'Nie udało się załadować mapy podróży. Spróbuj ponownie.';

  @override
  String get travelMapSaveError => 'Nie udało się zapisać wizyty. Spróbuj ponownie.';

  @override
  String get travelMapUnavailable => 'Mapa podróży wymaga aktualizacji serwera.';

  @override
  String get travelMapOffline => 'Tryb offline · wyświetlanie zapisanych miejsc';

  @override
  String get travelMapRetry => 'Spróbuj ponownie';

  @override
  String get travelMapDelete => 'Usuń wizytę';

  @override
  String get travelMapDeleteConfirm => 'Chcesz usunąć tę wizytę ze swojej prywatnej mapy?';

  @override
  String get travelMapFit => 'Pokaż wszystkie miejsca';

  @override
  String get travelMapSaved => 'Odwiedź zapisane';

  @override
  String get travelMapLimit => 'Twoja mapa osiągnęła 1 000 odwiedzin. Usuń starą wizytę przed dodaniem kolejnej.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries krajów',
      many: '$countries krajów',
      few: '$countries kraje',
      one: '$countries kraj',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities miast',
      many: '$cities miast',
      few: '$cities miasta',
      one: '$cities miasto',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wizyt',
      many: '$count wizyt',
      few: '$count wizyty',
      one: '$count wizyta',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Miejsca docelowe (opcjonalnie)';

  @override
  String get travelAddDestination => 'Dodaj miejsce docelowe';

  @override
  String get travelRemoveDestination => 'Usuń miejsce docelowe';

  @override
  String get travelFromTrip => 'Z wycieczki';

  @override
  String get travelChooseTrip => 'Wybierz wycieczkę';

  @override
  String get travelNoTrips => 'Nie ma jeszcze żadnych wycieczek. Możesz ręcznie dodać miejsce.';

  @override
  String get travelAddToMap => 'Dodaj do mojej mapy';

  @override
  String get travelTripConfirm => 'Zapisuj tylko miejsca, które faktycznie odwiedziłeś. W ten sposób wzbogacasz swoją mapę o prywatne wspomnienia.';

  @override
  String get travelVisitTitle => 'Tytuł (opcjonalnie)';

  @override
  String get travelAddPhoto => 'Dodaj zdjęcie';

  @override
  String get travelChangePhoto => 'Zmień zdjęcie';

  @override
  String get travelRemovePhoto => 'Usuń zdjęcie';

  @override
  String get travelPhotoError => 'Nie udało się przygotować tego zdjęcia. Wybierz inne.';

  @override
  String get travelEditVisit => 'Edytuj wizytę';

  @override
  String get travelOpenTrip => 'Otwórz wycieczkę';

  @override
  String get travelPreviousVisit => 'Poprzednia wizyta';

  @override
  String get travelNextVisit => 'Następna wizyta';

  @override
  String get travelDuplicate => 'Ta wizyta jest już zaznaczona na Twojej mapie.';

  @override
  String get liveMapTitle => 'Mapa na żywo';

  @override
  String get liveShareTitle => 'Udostępnij moją lokalizację';

  @override
  String get liveShareShort => 'Uczestnicy podróży widzą, gdzie jesteś. Możesz przestać w każdej chwili.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Widoczne dla $count uczestników podróży $trip',
      many: 'Widoczne dla $count uczestników podróży $trip',
      few: 'Widoczne dla $count uczestników podróży $trip',
      one: 'Widoczne dla 1 uczestnika podróży $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Jak długo';

  @override
  String liveSharingUntil(String time) {
    return 'Udostępnianie do $time, potem zatrzyma się samo.';
  }

  @override
  String get liveStart => 'Rozpocznij udostępnianie';

  @override
  String get liveStop => 'Zatrzymaj udostępnianie';

  @override
  String get liveNotification => 'Twoja lokalizacja jest udostępniana uczestnikom wycieczki. Otwórz aplikację Splyto, aby zatrzymać udostępnianie.';

  @override
  String get livePermissionError => 'Zezwól na dostęp do lokalizacji w ustawieniach telefonu, aby udostępniać swoją lokalizację.';

  @override
  String get liveStartError => 'Nie udało się rozpocząć udostępniania. Sprawdź dostęp do lokalizacji, połączenie z Internetem oraz datę i godzinę w telefonie.';

  @override
  String get liveStopPending => 'Aktualizacje zostały wstrzymane. Czekamy na połączenie z internetem, aby usunąć Twoją ostatnią lokalizację; zniknie ona z mapy w ciągu 2 minut bez aktualizacji.';

  @override
  String get liveSharing => 'udostępnia lokalizację';

  @override
  String get liveUnavailable => 'Ta mapa na żywo jest niedostępna. Wróć do wycieczki i odśwież stronę.';

  @override
  String get liveMapLoadError => 'Nie udało się załadować mapy. Sprawdź połączenie i otwórz mapę ponownie.';

  @override
  String get liveLoadError => 'Nie udało się odświeżyć lokalizacji. Wyświetlane są tylko najnowsze aktualizacje.';

  @override
  String get liveFit => 'Pokaż wszystkich na mapie';

  @override
  String get liveEmpty => 'Na razie nikt nie udostępnia swojej aktualnej lokalizacji.';

  @override
  String get liveRecent => 'Właśnie zaktualizowano';

  @override
  String get liveLastKnown => 'Ostatnia aktualizacja';

  @override
  String get liveAccuracy => 'Dokładność';

  @override
  String get liveUntil => 'Udostępnianie do';

  @override
  String get liveOtherSession => 'Rozpoczęto w innej sesji. Możesz to zatrzymać tutaj.';

  @override
  String get liveUpdatesPaused => 'Aktualizacje wstrzymane. Sprawdź dostęp do lokalizacji i połączenie internetowe.';

  @override
  String get livePrivateUntilShared => 'Twoja lokalizacja pozostaje prywatna, dopóki nie zdecydujesz się jej udostępnić.';

  @override
  String get activityEventExpenseCreated => 'dodał(a) wydatek';

  @override
  String get activityEventExpenseUpdated => 'zaktualizował(a) wydatek';

  @override
  String get activityEventExpenseDeleted => 'usunął(ęła) wydatek';

  @override
  String get activityEventExpenseCommentAdded => 'skomentował(a) wydatek';

  @override
  String get activityEventTripCreated => 'utworzył(a) wycieczkę';

  @override
  String get activityEventTripUpdated => 'zaktualizował(a) szczegóły wycieczki';

  @override
  String get activityEventTripRenamed => 'zmienił(a) nazwę wycieczki';

  @override
  String get activityEventTripCurrencyChanged => 'zmienił(a) walutę wycieczki';

  @override
  String get activityEventTripPhotoChanged => 'zmienił(a) zdjęcie wycieczki';

  @override
  String get activityEventTripBudgetChanged => 'zmienił(a) budżet wycieczki';

  @override
  String get activityEventTripDestinationsChanged => 'zmienił(a) cele wycieczki';

  @override
  String get activityEventTripMembersAdded => 'dodał(a) uczestników';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'wysłał(a) zaproszenia: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'dołączył(a) do wycieczki';

  @override
  String get activityEventTripInvitationDeclined => 'odrzucił(a) zaproszenie na wycieczkę';

  @override
  String get activityEventTripInvitationRevoked => 'anulował(a) zaproszenie na wycieczkę';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'usunął(ęła) $name z wycieczki';
  }

  @override
  String get activityEventTripMemberLeft => 'opuścił(a) wycieczkę';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'zmienił(a) rolę $name na $role';
  }

  @override
  String get activityEventTripMemberReady => 'zgłosił(a) gotowość do rozliczenia';

  @override
  String get activityEventTripMemberNotReady => 'wycofał(a) gotowość do rozliczenia';

  @override
  String get activityEventTripAllMembersReady => 'Wszyscy uczestnicy są gotowi do rozliczenia';

  @override
  String get activityEventTripFinished => 'zakończył(a) wycieczkę';

  @override
  String get activityEventTripSettled => 'Wszystkie przelewy potwierdzone, wycieczka rozliczona';

  @override
  String get activityEventSettlementMarkedSent => 'oznaczył(a) przelew jako wysłany';

  @override
  String get activityEventSettlementConfirmed => 'potwierdził(a) przelew';

  @override
  String get activityEventSettlementSentCancelled => 'anulował(a) status „wysłane”';

  @override
  String get activityEventSettlementNotReceived => 'oznaczył(a) przelew jako nieotrzymany';

  @override
  String get activityEventSettlementReminderSent => 'wysłał(a) przypomnienie o rozliczeniu';

  @override
  String get activityEventPaymentMarkedSent => 'zarejestrował(a) płatność';

  @override
  String get activityEventPaymentRequested => 'poprosił(a) o płatność';

  @override
  String get activityEventPaymentRequestMarkedSent => 'oznaczył(a) żądaną płatność jako wysłaną';

  @override
  String get activityEventPaymentRequestCancelled => 'anulował(a) prośbę o płatność';

  @override
  String get activityEventPaymentRequestDeclined => 'odrzucił(a) prośbę o płatność';

  @override
  String get activityEventPaymentConfirmed => 'potwierdził(a) płatność';

  @override
  String get activityEventPaymentCancelled => 'anulował(a) zapis płatności';

  @override
  String get activityEventPaymentNotReceived => 'oznaczył(a) płatność jako nieotrzymaną';

  @override
  String get activityEventUnknown => 'wprowadził(a) zmianę';

  @override
  String get activityRoleAdmin => 'Administrator';

  @override
  String get accountDeleteTitle => 'Usuń konto';

  @override
  String get accountDeleteIntro => 'Potwierdź usunięcie przez e-mail. Po potwierdzeniu nie można go cofnąć.';

  @override
  String get accountDeleteReasonsHint => 'Powód (opcjonalnie)';

  @override
  String get accountDeleteReasonNotUsing => 'Nie potrzebuję już Splyto do moich podróży';

  @override
  String get accountDeleteReasonAnotherWay => 'Zarządzam wspólnymi wydatkami w inny sposób';

  @override
  String get accountDeleteReasonComplicated => 'Załatwienie spraw wymaga zbyt dużego wysiłku';

  @override
  String get accountDeleteReasonTechnical => 'Pojawiają się błędy lub problemy techniczne';

  @override
  String get accountDeleteReasonPrivacy => 'Wolę usunąć dane mojego konta';

  @override
  String get accountDeleteReasonOther => 'Chcę usunąć konto z innego powodu';

  @override
  String get accountDeletePasswordHint => 'Wprowadź swoje aktualne hasło do Splyto, aby poprosić o e-mail z potwierdzeniem. Twoje konto jest nadal aktywne.';

  @override
  String get accountDeleteInboxTitle => 'Ostatni krok w skrzynce odbiorczej';

  @override
  String accountDeleteSentBody(String email) {
    return 'Link potwierdzający wysłano na $email.';
  }

  @override
  String get accountDeleteSentHint => 'Twoje konto pozostanie aktywne do czasu potwierdzenia usunięcia.';

  @override
  String get accountDeleteSending => 'Wysyłanie e-maila z potwierdzeniem';

  @override
  String get tripReportTitle => 'Raport z podróży';

  @override
  String get tripReportDetailedTitle => 'Szczegółowy raport z podróży';

  @override
  String get tripReportDates => 'Daty';

  @override
  String get tripReportDestinations => 'Miejsca docelowe';

  @override
  String get tripReportTotalSpent => 'Łącznie wydano';

  @override
  String get tripReportExpenses => 'Wydatki';

  @override
  String get tripReportYouPaid => 'Zapłaciłeś(-aś)';

  @override
  String get tripReportYourShare => 'Twój udział';

  @override
  String get tripReportYourBalance => 'Twoje saldo';

  @override
  String get tripReportYourSettlements => 'Twoje rozliczenia';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Płacisz: $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 płaci Tobie';
  }

  @override
  String get tripReportStatus => 'Status';

  @override
  String get tripReportStatusPending => 'Oczekuje';

  @override
  String get tripReportStatusSent => 'Wysłano';

  @override
  String get tripReportStatusConfirmed => 'Potwierdzono';

  @override
  String get tripReportNoSettlements => 'Nie masz nic do rozliczenia.';

  @override
  String get tripReportByCategory => 'Wydatki według kategorii';

  @override
  String get tripReportCategory => 'Kategoria';

  @override
  String get tripReportAmount => 'Kwota';

  @override
  String get tripReportMembers => 'Uczestnicy';

  @override
  String get tripReportMember => 'Uczestnik';

  @override
  String get tripReportPaid => 'Zapłacono';

  @override
  String get tripReportShare => 'Udział';

  @override
  String get tripReportBalance => 'Saldo';

  @override
  String get tripReportAllExpenses => 'Wszystkie wydatki';

  @override
  String get tripReportDate => 'Data';

  @override
  String get tripReportDescription => 'Opis';

  @override
  String get tripReportPaidBy => 'Zapłacił(a)';

  @override
  String get tripReportOriginalAmount => 'Kwota pierwotna';

  @override
  String get tripReportCurrency => 'Waluta';

  @override
  String get tripReportRate => 'Kurs';

  @override
  String get tripReportPayments => 'Płatności';

  @override
  String get tripReportFrom => 'Od';

  @override
  String get tripReportTo => 'Do';

  @override
  String get tripReportFooter => 'Utworzono w Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Twój raport z podróży: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Twój raport z podróży jest gotowy';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Cześć, $arg1!';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return 'Podróż $arg1 została zakończona. Raport znajdziesz w załączniku PDF.';
  }

  @override
  String get tripReportEmailOptOut => 'Możesz wyłączyć te e-maile w Profilu, w sekcji Powiadomienia.';

  @override
  String get tripReportEmailSetting => 'Raport z podróży e-mailem';

  @override
  String get tripReportEmailSettingSubtitle => 'Otrzymuj podsumowanie PDF po zakończeniu podróży.';

  @override
  String get tripExportAction => 'Eksportuj szczegóły podróży';

  @override
  String get tripExportPdf => 'Szczegółowy PDF';

  @override
  String get tripExportCsv => 'Arkusz kalkulacyjny (CSV)';

  @override
  String get tripExportFailed => 'Nie udało się utworzyć eksportu. Spróbuj ponownie.';

  @override
  String get yearSummaryTitle => 'Twój rok w podróży';

  @override
  String get yearSummarySubtitle => 'Twoje podróże, miejsca i wydatki w tym roku.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'Brak zakończonych podróży w $arg1 r.';
  }

  @override
  String get yearSummaryLoadFailed => 'Nie udało się wczytać Twojego roku w podróży.';

  @override
  String get yearSummarySpending => 'Twoje wydatki';

  @override
  String get yearSummaryBiggestTrip => 'Największa podróż';

  @override
  String get yearSummaryTopCategory => 'Główna kategoria';

  @override
  String get yearSummaryTopCompanion => 'Najwięcej podróży z';

  @override
  String get yearSummaryPartial => 'Brakuje niektórych kwot, ponieważ kurs wymiany był niedostępny.';

  @override
  String get yearSummaryShareFailed => 'Nie udało się udostępnić obrazu.';

  @override
  String get yearSummaryRetry => 'Spróbuj ponownie';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Twój rok $year w podróży';
  }

  @override
  String get yearSummaryBannerHide => 'Ukryj';

  @override
  String get yearSummaryBannerHidden => 'Ukryto. Nadal możesz to otworzyć w Profilu.';

  @override
  String get yearSummaryExpensesAdded => 'Dodane wydatki';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'podróży',
      many: 'podróży',
      few: 'podróże',
      one: 'podróż',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dnia',
      many: 'dni',
      few: 'dni',
      one: 'dzień',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kraju',
      many: 'krajów',
      few: 'kraje',
      one: 'kraj',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'miasta',
      many: 'miast',
      few: 'miasta',
      one: 'miasto',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Szczęśliwego Nowego Roku $year';
  }

  @override
  String get yearSummaryShareAction => 'Udostępnij mój rok';

  @override
  String get notificationCommentAddedTitle => 'Nowy komentarz do Twojego wydatku';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name skomentował(a) „$note”.';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name skomentował(a) Twój wydatek.';
  }

  @override
  String get profilePushCommentsTitle => 'Komentarze i wzmianki';

  @override
  String get profilePushCommentsSubtitle => 'Nowe komentarze do Twoich wydatków i wzmianki o Tobie';

  @override
  String get profilePushTripInvitesTitle => 'Zaproszenia i uczestnicy podróży';

  @override
  String get profilePushTripInvitesSubtitle => 'Zaproszenia oraz osoby dołączające do podróży lub ją opuszczające';

  @override
  String get profilePushTripStatusTitle => 'Status podróży';

  @override
  String get profilePushTripStatusSubtitle => 'Podróż zakończona i gotowa do rozliczenia';

  @override
  String get profilePushPaymentRequestsTitle => 'Prośby o płatność';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Prośby otrzymane, odrzucone lub anulowane';

  @override
  String get profilePushPaymentsTitle => 'Płatności';

  @override
  String get profilePushPaymentsSubtitle => 'Płatności oznaczone jako wysłane, potwierdzone lub nieotrzymane';

  @override
  String get profilePushRemindersTitle => 'Przypomnienia';

  @override
  String get profilePushRemindersSubtitle => 'Przypomnienia o nierozliczonych płatnościach';

  @override
  String get notificationLiveLocationTitle => 'Udostępniono lokalizację na żywo';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name udostępnia lokalizację na żywo w „$trip”.';
  }

  @override
  String get profilePushLocationTitle => 'Lokalizacja na żywo';

  @override
  String get profilePushLocationSubtitle => 'Gdy ktoś z podróży zacznie udostępniać lokalizację';

  @override
  String get expenseSplitMethodTitle => 'Sposób podziału';

  @override
  String get expenseSplitExactHint => 'Wpisz, ile płaci każda osoba';

  @override
  String get expenseSplitPercentHint => 'Każda osoba płaci określony procent';

  @override
  String get expenseSplitSharesHint => 'Podział na części, np. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'Po równo, z plusem lub minusem dla osoby';

  @override
  String get expenseSplitItemsHint => 'Każdy płaci za swoje pozycje';

  @override
  String get tripsSearchFriends => 'Szukaj znajomych';

  @override
  String get expenseSplitEvenly => 'Podziel po równo';

  @override
  String expensePaidByName(Object name) {
    return 'Zapłacił(a) $name';
  }

  @override
  String get workspaceChooseCategory => 'Wybierz kategorię';

  @override
  String get workspaceExpenseFilters => 'Filtry wydatków';

  @override
  String get workspaceClearFilters => 'Wyczyść filtry';

  @override
  String get workspaceFiltersLoadedHint => 'Filtry obejmują wczytane wydatki. Wczytaj więcej, aby uwzględnić starsze wydatki.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Zmień lub wyczyść filtry, aby zobaczyć wszystkie wczytane wydatki.';

  @override
  String get receiptAiFillAction => 'Wypełnij z paragonu';

  @override
  String get receiptAiReading => 'Odczytywanie paragonu…';

  @override
  String get receiptAiFailed => 'Nie udało się odczytać paragonu. Możesz dodać pozycje ręcznie.';

  @override
  String get receiptAiNotReceipt => 'To zdjęcie nie wygląda na paragon.';

  @override
  String get receiptAiNoItems => 'Nie znaleziono pozycji na paragonie.';

  @override
  String get receiptAiTotalsMismatch => 'Sumy się nie zgadzają, sprawdź pozycje.';

  @override
  String get receiptAiCheckItems => 'Niektóre wiersze były trudne do odczytania, sprawdź je.';

  @override
  String get receiptAiNoticeTitle => 'Odczytać paragon za pomocą AI?';

  @override
  String get expenseItemsAddFirst => 'Najpierw dodaj pozycje, potem wybierz, kto co miał.';

  @override
  String get quickSplitFromAction => 'Z szybkiego podziału';

  @override
  String get quickSplitFromTitle => 'Dodaj szybki podział';

  @override
  String get quickSplitNoneLoaded => 'Nie udało się wczytać Twoich szybkich podziałów. Spróbuj ponownie.';

  @override
  String get quickSplitUnfitOnlyYou => 'Jesteś w nim tylko Ty';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return '$name nie ma konta SPLYTO';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name nie jest w tej podróży';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name i jeszcze $count osoby nie są w tej podróży',
      many: '$name i jeszcze $count osób nie są w tej podróży',
      few: '$name i jeszcze $count osoby nie są w tej podróży',
      one: '$name i jeszcze $count osoba nie są w tej podróży',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Nie można dodać do tej podróży';

  @override
  String get expenseSplitAmountFirst => 'Najpierw wpisz kwotę albo wybierz „Pozycje”.';

  @override
  String get tripExportPdfAfterFinish => 'Eksport do PDF jest dostępny po zakończeniu podróży.';

  @override
  String get yearSummarySeasonNotice => 'Podsumowanie poprzedniego roku jest dostępne od 1 stycznia do 31 marca.';

  @override
  String get expenseItemsClearAll => 'Usuń wszystkie pozycje';

  @override
  String get receiptRetakePhoto => 'Zrób ponownie';

  @override
  String get expenseSplitPersonal => 'Osobisty';

  @override
  String get expenseSplitPersonalHint => 'Tylko dla płacącego. Nie wlicza się do sumy wycieczki ani długów.';

  @override
  String get expenseFilterOnlyPersonal => 'Tylko osobiste';

  @override
  String get expensePersonalLabel => 'Wydatek osobisty';

  @override
  String get expenseLockedPersonal => 'Wydatek osobisty';

  @override
  String get expensePersonalNoDebts => 'Nie wpływa na długi';

  @override
  String get expenseLockedExplain => 'Otworzyć go może tylko osoba, która go dodała.';

  @override
  String get expensePersonalDetailsNote => 'Osobisty: nie wlicza się do sumy wycieczki ani długów. Inni widzą tylko kwotę.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Osobiste $personal · Łącznie wydano $total';
  }

  @override
  String get analyticsNoType => 'Bez typu';

  @override
  String get memberStillToSettle => 'Do rozliczenia';

  @override
  String get memberSettlePaysYou => 'Płaci tobie';

  @override
  String memberSettlePaysName(String name) {
    return 'Płaci: $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Otrzymuje od ciebie';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Otrzymuje od: $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'dodał(a) $name (bez aplikacji)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'dodał(a) osobę bez aplikacji';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'zmienił(a) nazwę $previous na $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'zmienił(a) nazwę osoby bez aplikacji';

  @override
  String activityChangedParts(String parts) {
    return 'zmieniono: $parts';
  }

  @override
  String get activityChangePayer => 'płacący';

  @override
  String get activityChangeCategory => 'kategoria';

  @override
  String get activityChangeNote => 'notatka';

  @override
  String get activityChangeDate => 'data';

  @override
  String get activityChangeSplit => 'podział';

  @override
  String get activityChangeReceipt => 'paragon';
}
