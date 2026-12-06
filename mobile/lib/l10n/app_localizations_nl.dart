// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get homeFirstTrip => 'Je eerste reis';

  @override
  String get homeYourShareAllTrips => 'Jouw aandeel in alle reizen';

  @override
  String get homeAllTime => 'Altijd';

  @override
  String get homeShareByCurrencyTitle => 'Jouw deel per valuta';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Omgerekend naar $currency tegen de koers van elke uitgave';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reizen',
      one: '1 reis',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Totaal';

  @override
  String get homeSolo => 'Solo';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '$count persoon',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Reisacties: $name';
  }

  @override
  String get homeNoActiveTrips => 'Geen actieve reizen';

  @override
  String get homeNoArchivedTrips => 'Geen gearchiveerde reizen';

  @override
  String get homeLoadingTrips => 'Je reizen laden';

  @override
  String get homeLoadErrorTitle => 'Je reizen konden niet worden geladen';

  @override
  String get homeLoadErrorBody => 'Probeer het over een momentje nog eens.';

  @override
  String get homeOfflineTitle => 'Je bent offline';

  @override
  String get homeOfflineNoData => 'Je reizen zijn nog niet beschikbaar op dit apparaat.';

  @override
  String get homeOfflineCached => 'Offline. Opgeslagen reizen weergeven.';

  @override
  String get homeRefreshError => 'Kan niet vernieuwen. Toont eerder geladen reizen.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Mijn opgeslagen betaalgegevens delen met $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Alleen zolang dit verzoek in afwachting is van betaling. Het annuleren van het verzoek beëindigt de toegang.';

  @override
  String get paymentDetailsUnavailable => 'Betalingsgegevens zijn niet beschikbaar. Maak verbinding met het internet en controleer of het verzoek nog openstaat.';

  @override
  String get paymentDetailsRetry => 'Probeer het opnieuw';

  @override
  String get tripModeSolo => 'Alleen ik';

  @override
  String get tripModeGroup => 'Met anderen';

  @override
  String get premiumFree => 'Gratis';

  @override
  String get premiumStatusUnavailable => 'Status van het plan niet beschikbaar';

  @override
  String premiumGrantedUntil(String date) {
    return 'Premium verleend tot $date';
  }

  @override
  String get premiumBillingNotActive => 'Geen actief abonnement';

  @override
  String get premiumRefreshStatus => 'De status van het plan vernieuwen';

  @override
  String get activeStatus => 'Actief';

  @override
  String get activeTrips => 'Actieve reizen';

  @override
  String get addAction => 'Toevoegen';

  @override
  String get addExpenseTitle => 'Uitgave toevoegen';

  @override
  String get addExpensesAction => 'Uitgaven toevoegen';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitnodigingen verstuurd',
      one: '$count uitnodiging verstuurd',
    );
    return '$_temp0.';
  }

  @override
  String get tripInvitationDeclined => 'Uitnodiging voor de reis afgewezen.';

  @override
  String get tripInviteAction => 'Uitnodigen';

  @override
  String get tripInvitationsPending => 'In afwachting van een reactie';

  @override
  String get tripInvitationsRetry => 'Uitnodigingen zijn niet beschikbaar. Probeer het opnieuw';

  @override
  String get tripInvitationRevoke => 'Uitnodiging annuleren';

  @override
  String get tripInvitationRevokeFailed => 'Uitnodiging kon niet worden geannuleerd. Probeer het opnieuw.';

  @override
  String get tripInvitationBody => 'Je bent uitgenodigd voor een reis. Open de uitnodiging om te reageren.';

  @override
  String get allFilter => 'Alle';

  @override
  String get allTrips => 'Alle reizen';

  @override
  String get amountLabel => 'Bedrag';

  @override
  String get amountMustBeGreaterThanZero => 'Het bedrag moet groter zijn dan 0.';

  @override
  String get appearance => 'Uiterlijk';

  @override
  String get archivedStatus => 'Gearchiveerd';

  @override
  String get authSubtitleLogin => 'Deel reiskosten met vrienden';

  @override
  String get authSubtitleRegister => 'Maak een account aan en begin met het splitsen van reizen';

  @override
  String get cancelAction => 'Annuleren';

  @override
  String get chooseReceiptFile => 'Kies een ontvangstbewijsbestand';

  @override
  String get completeAccountSetupDescription => 'Stel je e-mailadres en wachtwoord in om je account aan te maken.';

  @override
  String get completeAccountSetupTitle => 'Voltooi de accountinstellingen';

  @override
  String get confirmReceivedAction => 'Ontvangst bevestigen';

  @override
  String get confirmedAllSettlementsArchived => 'Alle afrekeningen bevestigd. Reis gearchiveerd.';

  @override
  String get confirmedAsReceived => 'Ontvangst bevestigd.';

  @override
  String get couldNotOpenReceiptLink => 'De link naar de ontvangstbevestiging kon niet worden geopend.';

  @override
  String get createAction => 'Aanmaken';

  @override
  String get createNewTripTitle => 'Maak een nieuwe reis aan';

  @override
  String get createTripAction => 'Reis aanmaken';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date  -  Aangemaakt door $creator';
  }

  @override
  String get currentReceiptAttached => 'Het huidige ontvangstbewijs is bijgevoegd.';

  @override
  String get dateLabel => 'Datum';

  @override
  String get dateMustMatchFormat => 'De datum moet in de notatie YYYY-MM-DD worden opgegeven.';

  @override
  String get dateUnknown => 'Datum onbekend';

  @override
  String get deleteAction => 'Verwijderen';

  @override
  String get deleteExpenseConfirmQuestion => 'Deze uitgave verwijderen?';

  @override
  String get deleteExpenseTitle => 'Uitgave verwijderen';

  @override
  String get editExpenseConfirmTitle => 'Wijzigingen in uitgaven opslaan?';

  @override
  String get editExpenseConfirmText => 'Hierdoor worden de saldi voor iedereen in de reis bijgewerkt.';

  @override
  String get doneStatus => 'Klaar';

  @override
  String get editAction => 'Bewerken';

  @override
  String get editExpenseTitle => 'Uitgaven bewerken';

  @override
  String get emailAddressLabel => 'E-mailadres';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailRequired => 'Een e-mailadres is verplicht.';

  @override
  String get enterValidExactAmounts => 'Voer voor alle deelnemers geldige, exacte bedragen in.';

  @override
  String get enterValidPercentages => 'Voer geldige percentages in voor alle deelnemers.';

  @override
  String get equalSplitLabel => 'Gelijk verdelen';

  @override
  String get exactAmountsLabel => 'Exacte bedragen';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'De exacte verdeling moet in totaal $amount opleveren.';
  }

  @override
  String get expenseAdded => 'Kosten toegevoegd.';

  @override
  String get expenseDeleted => 'Uitgave verwijderd.';

  @override
  String get expenseCommentsTitle => 'Opmerkingen';

  @override
  String get expenseNoComments => 'Nog geen reacties.';

  @override
  String get expenseAddCommentHint => 'Voeg een opmerking toe...';

  @override
  String get expenseCommentSend => 'Verzenden';

  @override
  String get expenseMentionNoMatches => 'Geen overeenkomende leden';

  @override
  String get expenseMentionMembersLabel => 'Reisleden om te noemen';

  @override
  String get expenseDeleteCommentTitle => 'Reactie verwijderen?';

  @override
  String get expenseUpdated => 'Uitgaven bijgewerkt.';

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitgaven',
      one: '$count uitgave',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Onkosten';

  @override
  String get failedToCreateTrip => 'Het aanmaken van de reis is mislukt.';

  @override
  String get finishSoloTripConfirmationText => 'Deze reis afronden en naar je archief verplaatsen? Je uitgaven blijven beschikbaar om in te zien.';

  @override
  String get soloTripArchived => 'Reis voltooid en gearchiveerd.';

  @override
  String get finishTripSyncPending => 'Synchroniseer je nog niet opgeslagen wijzigingen voordat je deze reis afrondt.';

  @override
  String get finishTripAction => 'Reis beëindigen';

  @override
  String get finishTripConfirmationText => 'Deze reis afronden en de afrekening starten?';

  @override
  String get finishTripStartSettlementsAction => 'Afrekeningen afronden en starten';

  @override
  String get finishTripTitle => 'Reis beëindigen';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get profileSetPassword => 'Wachtwoord instellen';

  @override
  String get profileManagePassword => 'Wachtwoord instellen of wijzigen';

  @override
  String get profilePasswordByEmail => 'Wachtwoord instellen via e-mail';

  @override
  String get passwordEmailBackToProfile => 'Terug naar profiel';

  @override
  String get forgotPasswordSuccessMessage => 'Als er een account met dit e-mailadres bestaat, hebben we een link voor het opnieuw instellen van het wachtwoord verzonden.';

  @override
  String get passwordResetSentTitle => 'Controleer je inbox';

  @override
  String get passwordResetSentHint => 'De link is 1 uur geldig. Zie je de e-mail niet, kijk dan in je spammap.';

  @override
  String get forgotPasswordTitle => 'Wachtwoord opnieuw instellen';

  @override
  String get generateTurnAction => 'Volgende persoon loten';

  @override
  String get hasAccountQuestion => 'Heb je al een account?';

  @override
  String get iSentAction => 'Ik heb verzonden';

  @override
  String get invalidEmailFormat => 'Ongeldig e-mailformaat.';

  @override
  String get languageAction => 'Taal';

  @override
  String get languageEnglish => 'Engels';

  @override
  String get languageSystem => 'Systeem';

  @override
  String get languageSystemSubtitle => 'Apparaattaal gebruiken';

  @override
  String get logInButton => 'Inloggen';

  @override
  String get logOutButton => 'Uitloggen';

  @override
  String get logoutFromDeviceQuestion => 'Uitloggen op dit apparaat?';

  @override
  String get logoutRevocationUnconfirmed => 'Uitgelogd op dit apparaat. Het intrekken van de serversessie kon niet worden bevestigd.';

  @override
  String get markedAsSent => 'Gemarkeerd als verzonden.';

  @override
  String get markSettlementSentConfirmTitle => 'Overboeking markeren als verzonden?';

  @override
  String get markSettlementSentConfirmText => 'Gebruik dit pas nadat je de betaling daadwerkelijk hebt verzonden. De ontvanger wordt gevraagd om te bevestigen.';

  @override
  String get settlementCancelSentAction => 'Markeer als niet verzonden';

  @override
  String get settlementCancelSentConfirmTitle => 'De status ‘verzonden’ annuleren?';

  @override
  String get settlementCancelSentConfirmText => 'Hierdoor wordt de overboeking weer op ‘in behandeling’ gezet en ontvangt de ontvanger hiervan een melding.';

  @override
  String get settlementSentCancelled => 'De overboeking is teruggezet naar ‘in behandeling’.';

  @override
  String get settlementNotReceivedAction => 'Ik heb dit niet ontvangen';

  @override
  String get settlementNotReceivedConfirmTitle => 'Niet-ontvangen betaling melden?';

  @override
  String get settlementNotReceivedConfirmText => 'Hierdoor wordt de overboeking weer naar ‘in behandeling’ gezet en wordt de betaler hiervan op de hoogte gesteld.';

  @override
  String get settlementMarkedNotReceived => 'Gemarkeerd als niet ontvangen.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Bevestiging ontvangen?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Bevestig pas nadat het geld op je rekening zichtbaar is. Deze handeling kan de afwikkeling voltooien.';

  @override
  String get membersLabel => 'Leden';

  @override
  String moreCount(Object count) {
    return '+ $count meer';
  }

  @override
  String get fullNameHint => 'Jan Jansen';

  @override
  String get fullNameLabel => 'Volledige naam';

  @override
  String get fullNameValidation => 'Voer voor- en achternaam in (minimaal 2 tekens per naam).';

  @override
  String get navActivities => 'Statistieken';

  @override
  String get navBalances => 'Saldi';

  @override
  String get navExpenses => 'Uitgaven';

  @override
  String get navFriends => 'Vrienden';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profiel';

  @override
  String get newPasswordLabel => 'Nieuw wachtwoord';

  @override
  String get noAccountQuestion => 'Nog geen account?';

  @override
  String get noBalancesYet => 'Er zijn nog geen saldi.';

  @override
  String get noChangesToSave => 'Geen wijzigingen om op te slaan.';

  @override
  String get noExpensesYet => 'Nog geen uitgaven.';

  @override
  String get noInternetDeleteQueued => 'Geen internet. Uit wachtrij verwijderd.';

  @override
  String get noInternetExpenseQueued => 'Geen internet. Uitgave in de wachtrij geplaatst.';

  @override
  String get noInternetUpdateQueued => 'Geen internet. Update in de wachtrij.';

  @override
  String get noNewMembersAdded => 'Deze personen zijn al lid of hebben uitstaande uitnodigingen.';

  @override
  String get notificationsToday => 'Vandaag';

  @override
  String get notificationsEmptyBody => 'Updates over reizen, uitgaven en vrienden verschijnen hier.';

  @override
  String get notificationsCached => 'Offline — weergeven van opgeslagen meldingen.';

  @override
  String get notificationsRefreshFailed => 'Kan niet vernieuwen. Eerder geladen meldingen worden weergegeven.';

  @override
  String get notificationsJustNow => 'Zojuist';

  @override
  String notificationsMinutesAgo(int count) {
    return '$count min geleden';
  }

  @override
  String notificationsHoursAgo(int count) {
    return '$count uur geleden';
  }

  @override
  String get notificationsUnread => 'Ongelezen';

  @override
  String get noNotificationsYet => 'Nog geen meldingen.';

  @override
  String get noPicksYet => 'Nog geen selecties.';

  @override
  String get noSettlements => 'Geen verrekeningen';

  @override
  String get noTripDataLoaded => 'Er zijn geen reisgegevens geladen.';

  @override
  String get notSetValue => 'Niet ingesteld';

  @override
  String get noteHint => 'Diner, taxi, kaartjes...';

  @override
  String get noteLabel => 'Opmerking';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'De notitie mag maximaal $max tekens bevatten.';
  }

  @override
  String get notificationFallbackTitle => 'Kennisgeving';

  @override
  String get notificationsTitle => 'Meldingen';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name heeft een uitgave toegevoegd';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name stuurde je $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name wil vrienden worden';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name is nu je vriend';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name noemde je';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name reageerde';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Uitnodiging voor $trip';
  }

  @override
  String get notificationAnswerReceived => 'Ontvangen';

  @override
  String get notificationAnswerNotReceived => 'Niet ontvangen';

  @override
  String get notificationAnswerAccepted => 'Geaccepteerd';

  @override
  String get notificationAnswerDeclined => 'Afgewezen';

  @override
  String get notificationFriendInviteTitle => 'Vriendschapsverzoek';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name heeft je een uitnodiging gestuurd om vrienden te worden.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Je hebt een uitnodiging van een vriend ontvangen.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Uitnodiging geaccepteerd';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name heeft je vriendschapsverzoek geaccepteerd.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Je uitnodiging is geaccepteerd.';

  @override
  String get notificationTripAddedTitle => 'Toegevoegd aan reis';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name heeft je toegevoegd aan de reis \"$trip\".';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Je bent toegevoegd aan de reis \"$trip\".';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Je bent toegevoegd aan een reis.';

  @override
  String get notificationExpenseAddedTitle => 'Nieuwe uitgave toegevoegd';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name heeft een uitgave van $amount toegevoegd aan \"$trip\".';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name heeft een uitgave van $amount toegevoegd: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'Er is een nieuwe uitgave toegevoegd.';

  @override
  String get notificationCommentMentionTitle => 'Je bent genoemd in een opmerking';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name heeft je genoemd in een opmerking bij \"$note\".';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name heeft je genoemd in een opmerking.';
  }

  @override
  String get notificationTripFinishedTitle => 'Reis voltooid';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name heeft \"$trip\" voltooid. De afrekeningen zijn klaar.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name heeft \"$trip\" voltooid. De reis is gearchiveerd.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '\"$trip\" is voltooid.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'De reisstatus is bijgewerkt.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Lid gemarkeerd als gereed';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name is klaar om deel te nemen aan \"$trip\".';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Een deelnemer is klaar om deel te nemen aan \"$trip\".';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Een deelnemer is klaar om af te rekenen.';

  @override
  String get notificationTripReadyToSettleTitle => 'Alle deelnemers zijn klaar';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Alle leden zijn gemarkeerd als ‘klaar’ in ‘$trip’. Je kunt beginnen met de afrekeningen.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Alle deelnemers zijn klaar. U kunt beginnen met de afrekeningen.';

  @override
  String get notificationSettlementReminderTitle => 'Herinnering aan afrekening';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor herinnerde $target eraan om $amount als verzonden te markeren.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor herinnerde $target eraan om de ontvangst van $amount te bevestigen.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Je hebt een herinnering voor de afrekening ontvangen.';

  @override
  String get notificationPaymentReminderTitle => 'Betalingsherinnering';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Herinnering: markeer $amount als verzonden naar $target in \"$trip\".';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Herinnering: markeer de betaling alstublieft als verzonden.';

  @override
  String get notificationConfirmationReminderTitle => 'Herinnering aan bevestiging';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Herinnering: bevestig alstublieft de ontvangst van $amount van $payer in \"$trip\".';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Herinnering: bevestig alstublieft de ontvangst van de betaling.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Reis begint morgen';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '‘$trip’ begint morgen.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Je reis begint morgen.';

  @override
  String get notificationQuickSplitAddedTitle => 'Snelle verdeling';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name heeft je toegevoegd aan een snelle verdeling: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name heeft je toegevoegd aan een snelle verdeling van $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Je bent toegevoegd aan een snelle verdeling.';

  @override
  String get notificationSettlementSentTitle => 'Overschrijving gemarkeerd als verzonden';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name heeft $amount gemarkeerd als naar jou verzonden.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Een overschrijving is gemarkeerd als verzonden.';

  @override
  String get notificationSettlementConfirmedTitle => 'Overschrijving bevestigd';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name heeft de ontvangst van $amount van jou bevestigd.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'Een overboeking is bevestigd.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen in behandeling',
      one: '$count wijziging in behandeling',
    );
    return 'Offlinewachtrij: $_temp0';
  }

  @override
  String get syncAllSynced => 'Alles gesynchroniseerd';

  @override
  String syncChangesWaiting(Object count) {
    return '$count wachten op synchronisatie';
  }

  @override
  String get offlineQueueStatus => 'Offline wachtrij';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get onlineStatus => 'Online';

  @override
  String get onlyCreatorCanFinishTrip => 'Alleen de reisorganisator kan de reis beëindigen.';

  @override
  String get openLabel => 'Open';

  @override
  String get openReceiptAction => 'Bon openen';

  @override
  String get paidByLabel => 'Betaald door';

  @override
  String get paidLabel => 'Betaald';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get passwordComplexityValidation => 'Het wachtwoord moet 1 hoofdletter, 1 cijfer en 1 symbool bevatten.';

  @override
  String get passwordMinLength => 'Het wachtwoord moet uit minimaal 8 tekens bestaan.';

  @override
  String get passwordMinLengthShort => 'Het wachtwoord moet uit minimaal 6 tekens bestaan.';

  @override
  String get passwordsDoNotMatch => 'De wachtwoorden komen niet overeen.';

  @override
  String payerName(Object name) {
    return '$name (betaler)';
  }

  @override
  String get percentLabel => 'Procent';

  @override
  String get percentagesLabel => 'Percentages';

  @override
  String get pickAtLeastOneParticipant => 'Kies ten minste één deelnemer.';

  @override
  String get pickMembersGenerateTurn => 'Kies deelnemers en loot de volgende persoon.';

  @override
  String pickedCycleCompleted(Object name) {
    return '$name, geselecteerd. Cyclus voltooid.';
  }

  @override
  String pickedUser(Object name) {
    return '$name, gekozen.';
  }

  @override
  String get profileRefreshCachedData => 'Profiel kon niet worden vernieuwd. Er worden gegevens uit de cache weergegeven.';

  @override
  String get profileTitle => 'Profiel';

  @override
  String get profileUpdated => 'Profiel bijgewerkt.';

  @override
  String get takePhotoAction => 'Neem een foto.';

  @override
  String get chooseFromLibraryAction => 'Kies uit de bibliotheek';

  @override
  String get removeAvatarAction => 'Avatar verwijderen';

  @override
  String get avatarUpdatedMessage => 'Avatar bijgewerkt.';

  @override
  String get avatarRemovedMessage => 'Avatar verwijderd.';

  @override
  String get avatarFileTooLarge => 'Het avatarbestand is te groot (max. 5 MB).';

  @override
  String get avatarPickFailed => 'De afbeelding van de avatar kon niet worden geladen.';

  @override
  String get queueAddExpense => 'Uitgave toevoegen';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'In de wachtrij: uitgave toevoegen $amount';
  }

  @override
  String get queueDeleteExpense => 'Uitgave verwijderen';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'In de wachtrij: uitgave #$id verwijderen';
  }

  @override
  String get queuePendingStatus => 'In de wachtrij';

  @override
  String get queueUpdateExpense => 'Uitgaven bijwerken';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'In de wachtrij: uitgave #$id bijwerken';
  }

  @override
  String get queuedChange => 'Wijzigingen in de wachtrij';

  @override
  String queuedChangesTitle(Object count) {
    return 'Wijzigingen in de wachtrij ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Cyclus $cycleNo, tekening $drawNo - $remaining over';
  }

  @override
  String get receiptFallbackName => 'bon';

  @override
  String get receiptLinkInvalid => 'De link naar de ontvangstbevestiging is ongeldig.';

  @override
  String get recentPicksTitle => 'Recente lotingen';

  @override
  String get repeatNewPasswordLabel => 'Herhaal het nieuwe wachtwoord';

  @override
  String get repeatPasswordLabel => 'Wachtwoord herhalen';

  @override
  String get requestFailedTryAgain => 'Het verzoek is mislukt. Probeer het opnieuw.';

  @override
  String get retryAction => 'Opnieuw proberen';

  @override
  String get backToLoginAction => 'Terug naar inloggen';

  @override
  String get saveAction => 'Opslaan';

  @override
  String get saveCredentialsButton => 'Inloggegevens opslaan';

  @override
  String get sendResetLinkButton => 'Resetlink verzenden';

  @override
  String get selectedPeopleLabel => 'Geselecteerde personen';

  @override
  String get savingButton => 'Bezig met opslaan...';

  @override
  String get selectAtLeastTwoMembers => 'Selecteer ten minste twee deelnemers.';

  @override
  String get selectedLabel => 'Geselecteerd';

  @override
  String get settings => 'Instellingen';

  @override
  String get settledLabel => 'Vereffend';

  @override
  String get settledStatus => 'Vereffend';

  @override
  String get settlements => 'Verrekeningen';

  @override
  String get settlingStatus => 'Afrekenen';

  @override
  String get shareUnit => 'aandeel';

  @override
  String get sharesLabel => 'Aandelen';

  @override
  String get signUpButton => 'Registreren';

  @override
  String get splitBreakdownTitle => 'Uitsplitsing';

  @override
  String get splitHintEqual => 'Verdeel het bedrag gelijkmatig over de geselecteerde deelnemers.';

  @override
  String get splitLabel => 'Splitsen';

  @override
  String get splitModeLabel => 'Split-modus';

  @override
  String get statusConfirmed => 'Bevestigd';

  @override
  String get statusPending => 'In afwachting';

  @override
  String get statusSent => 'Verzonden';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voorgestelde overschrijvingen',
      one: '$count voorgestelde overschrijving',
    );
    return '$_temp0';
  }

  @override
  String get syncNowAction => 'Nu synchroniseren';

  @override
  String get syncingStatus => 'Synchroniseren';

  @override
  String get themeModeDark => 'Donker';

  @override
  String get themeModeLight => 'Licht';

  @override
  String get themeModeSystem => 'Systeem';

  @override
  String get themeModeSystemSubtitle => 'Gebruik de uiterlijke vorm van het apparaat';

  @override
  String get totalLabel => 'Totaal';

  @override
  String get travelerFallbackName => 'Reiziger';

  @override
  String get tripAlreadyClosed => 'Reis is al afgesloten.';

  @override
  String get tripArchivedReadOnly => 'De reis wordt gearchiveerd. Alleen-lezenmodus.';

  @override
  String get tripClosedExpenseEditingDisabled => 'De reis is afgesloten. Het bewerken van onkosten is uitgeschakeld.';

  @override
  String get tripClosedExpensesReadOnly => 'De reis is afgesloten. Uitgaven zijn alleen-lezen.';

  @override
  String get tripClosedRandomDisabled => 'De reis is afgesloten. De willekeurige loting is uitgeschakeld.';

  @override
  String tripCreated(Object name) {
    return 'Reis „$name“ aangemaakt.';
  }

  @override
  String get tripFinished => 'Reis voltooid.';

  @override
  String get tripFinishedCompleteSettlements => 'De reis is voltooid. Rond de afrekeningen af.';

  @override
  String get tripFinishedSettlementStarted => 'Reis voltooid. Afrekening gestart.';

  @override
  String get tripFullySettledArchived => 'Reis volledig afgewikkeld en gearchiveerd.';

  @override
  String get tripNameHint => 'Skireis naar Oostenrijk';

  @override
  String get tripNameLabel => 'Reisnaam';

  @override
  String get tripNameLengthValidation => 'De naam van de reis moet uit minimaal 2 tekens bestaan.';

  @override
  String get tripTitleShort => 'Reis';

  @override
  String tripWithId(Object id) {
    return 'Reis #$id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Onverwachte fout bij het laden van het profiel';

  @override
  String get unexpectedErrorLoadingTripData => 'Onverwachte fout bij het laden van reisgegevens';

  @override
  String get unexpectedErrorLoadingTrips => 'Onverwachte fout bij het laden van reizen';

  @override
  String get unexpectedErrorSavingChanges => 'Onverwachte fout bij het opslaan van wijzigingen';

  @override
  String get unexpectedErrorSavingCredentials => 'Onverwachte fout bij het opslaan van inloggegevens';

  @override
  String get unexpectedErrorUpdatingProfile => 'Onverwachte fout bij het bijwerken van het profiel';

  @override
  String get unknownLabel => 'Onbekend';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen updates',
      one: '$count ongelezen update',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Argument voor reisroute ontbreekt.';

  @override
  String userWithId(Object id) {
    return 'Gebruiker $id';
  }

  @override
  String get youLabel => 'Je';

  @override
  String get yourShare => 'Jouw aandeel';

  @override
  String get yourTrips => 'Je reizen';

  @override
  String get homeYourActiveTrips => 'Je actieve reizen';

  @override
  String get quickSplitsTitle => 'Snelle verdelingen';

  @override
  String get homeYourQuickSplits => 'Je snelle verdelingen';

  @override
  String get quickSplitLabel => 'Snelle verdeling';

  @override
  String get quickSplitTargetHint => 'Zonder reis';

  @override
  String get expenseTargetTitle => 'Toevoegen aan';

  @override
  String get expenseTargetChange => 'wijzigen';

  @override
  String get quickSplitSplitAction => 'Verdelen';

  @override
  String get quickSplitAddPerson => 'Toevoegen';

  @override
  String get quickSplitAddPersonTitle => 'Iemand toevoegen';

  @override
  String get quickSplitNameHint => 'Naam (zonder app)';

  @override
  String get quickSplitFriendsFailed => 'Vrienden laden mislukt. Je kunt wel een naam toevoegen.';

  @override
  String get quickSplitNeedTwoPeople => 'Voeg minstens nog één persoon toe.';

  @override
  String get quickSplitShareResult => 'Resultaat delen';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Totaal $amount, betaald door $name';
  }

  @override
  String get quickSplitShareFailed => 'Delen mislukt.';

  @override
  String get quickSplitShareLinkTitle => 'Een link delen';

  @override
  String get quickSplitShareLinkBody => 'Iedereen met de link ziet deze rekening: wie betaalde en ieders deel. De app is niet nodig. De link werkt 90 dagen.';

  @override
  String get quickSplitShareIncludeReceipt => 'Foto van de bon toevoegen';

  @override
  String get quickSplitShareLinkAction => 'Link delen';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Gedeeld via link tot $date';
  }

  @override
  String get quickSplitStopSharing => 'Stoppen met delen';

  @override
  String get quickSplitStopSharingDone => 'De link werkt niet meer.';

  @override
  String get quickSplitStopSharingFailed => 'Kon niet stoppen met delen.';

  @override
  String quickSplitPaidBy(String name) {
    return 'betaald door $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'van $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'jouw deel $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Toevoegen aan een reis';

  @override
  String get quickSplitAddToTripHint => 'Wordt een reisuitgave';

  @override
  String get quickSplitStillListed => 'Aan de reis toegevoegd, maar staat nog bij snelle verdelingen.';

  @override
  String get quickSplitDeleteTitle => 'Snelle verdeling verwijderen?';

  @override
  String get quickSplitDeleteMessage => 'Hij verdwijnt voor iedereen die erin staat.';

  @override
  String get quickSplitDeleted => 'Snelle verdeling verwijderd';

  @override
  String get quickSplitsEmpty => 'Snelle verdelingen waar je in zit, staan hier.';

  @override
  String get quickSplitsLoadFailed => 'Snelle verdelingen laden mislukt.';

  @override
  String get quickSplitsOffline => 'Snelle verdelingen hebben internet nodig.';

  @override
  String get quickSplitsShowMore => 'Meer tonen';

  @override
  String get receiptButtonTooltip => 'Bon scannen of kiezen';

  @override
  String get homeYourArchivedTrips => 'Je gearchiveerde reizen';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Inloggen via Apple is mislukt. Probeer het opnieuw.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Inloggen via Google is mislukt. Probeer het opnieuw.';

  @override
  String get authIntroCreateAccount => 'Maak je account aan.';

  @override
  String get authErrorInvalidCredentials => 'Onjuist e-mailadres of wachtwoord.';

  @override
  String get authErrorTooManyAttempts => 'Te veel pogingen. Wacht een paar minuten en probeer het opnieuw.';

  @override
  String get authErrorNoConnection => 'Geen internetverbinding. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get authErrorRegistrationConflict => 'Dit e-mailadres hoort al bij een account. Log in of stel je wachtwoord opnieuw in.';

  @override
  String get authPasswordRulesHint => 'Minimaal 8 tekens, met een hoofdletter, een cijfer en een symbool.';

  @override
  String get authFullNameLettersOnly => 'Gebruik in je naam alleen letters, spaties, koppeltekens en apostroffen.';

  @override
  String get authPasswordRequired => 'Voer je wachtwoord in.';

  @override
  String authLegalNotice(String terms, String privacy) {
    return 'Door verder te gaan, ga je akkoord met de $terms. Ons $privacy legt uit hoe we met je gegevens omgaan.';
  }

  @override
  String get authLegalTermsLink => 'Gebruiksvoorwaarden';

  @override
  String get authLegalPrivacyLink => 'Privacybeleid';

  @override
  String get profileTermsOfUse => 'Gebruiksvoorwaarden';

  @override
  String get authShowPassword => 'Wachtwoord tonen';

  @override
  String get authHidePassword => 'Wachtwoord verbergen';

  @override
  String get authIntroContinueGoogle => 'Doorgaan met Google';

  @override
  String get authIntroContinueApple => 'Ga verder met Apple';

  @override
  String get authIntroAlreadyHaveAccount => 'Heb je al een account? ';

  @override
  String get authIntroSignIn => 'Inloggen';

  @override
  String get authIntroSignUpWithEmail => 'Meld je aan met je e-mailadres';

  @override
  String get authIntroOr => 'OF';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'Google Sign-In heeft geen ID-token geretourneerd.';

  @override
  String get authAppleSignAvailableIosDevices => 'Inloggen via Apple is beschikbaar op iOS-apparaten.';

  @override
  String get authAppleSignNotAvailableDevice => 'Inloggen via Apple is niet beschikbaar op dit apparaat.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'Apple Sign-in heeft geen identiteitstoken geretourneerd.';

  @override
  String get authCancel => 'Annuleren';

  @override
  String get authSendLink => 'Link verzenden';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'Het e-mailadres is niet geverifieerd. Voer je e-mailadres in om een verificatielink aan te vragen.';

  @override
  String get authEmailNotVerified => 'E-mailadres niet geverifieerd';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Verificatielink verzenden naar $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Verificatielink verzonden. Controleer je e-mail.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'De verificatielink kon niet worden verzonden. Probeer het opnieuw.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Er is een verificatie-e-mail verzonden. Verifieer je e-mailadres voordat je inlogt.';

  @override
  String get authVerifyEmail => 'Verifieer je e-mailadres';

  @override
  String get authEmailLabel => 'E-mail:';

  @override
  String get authClose => 'Sluiten';

  @override
  String get authResendLink => 'Link opnieuw verzenden';

  @override
  String get profileAppSettingsSectionTitle => 'APP-INSTELLINGEN';

  @override
  String get profileEmailVerified => 'Geverifieerd';

  @override
  String get profileEmailNotVerified => 'Niet geverifieerd';

  @override
  String get profileEmailSendVerification => 'Link versturen';

  @override
  String get profileEmailVerificationSent => 'Verificatie-e-mail verstuurd. Controleer je inbox.';

  @override
  String get profileAccountSectionTitle => 'ACCOUNT';

  @override
  String get profileChangePhoto => 'Profielfoto wijzigen';

  @override
  String get profileUploadingPhoto => 'Foto uploaden…';

  @override
  String get profileAppearance => 'Uiterlijk';

  @override
  String get profileLanguage => 'Taal';

  @override
  String get profileAppBanners => 'Banners in de app';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Toon nieuwe meldingsbanners in de app';

  @override
  String get profilePushNotificationsTitle => 'Pushmeldingen';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Meldingen op de telefoon voor uitgaven, vrienden, reizen en afrekeningen';

  @override
  String get profileContactUs => 'Neem contact met ons op';

  @override
  String get profileRateSplyto => 'Beoordeel Splyto';

  @override
  String get profileAccountAndSecurity => 'Account en beveiliging';

  @override
  String get profileHelpTitle => 'Help';

  @override
  String get profileChangePassword => 'Wachtwoord wijzigen';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'De beoordelingsfunctie wordt in de volgende stap gekoppeld.';

  @override
  String get profileFailedSaveNotificationSettings => 'Het opslaan van de meldingsinstellingen is mislukt.';

  @override
  String get profilePushNotificationsSectionTitle => 'PUSH-MELDINGEN';

  @override
  String get profileInAppBannersSectionTitle => 'BANNERS IN DE APP';

  @override
  String get profileInAppTripMemberAddedTitle => 'Deelnemer toegevoegd aan reis';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Automatische herinnering voor afrekening';

  @override
  String get profileExpenseUpdates => 'Uitgavenupdates';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Meldingen over toegevoegde uitgaven op de telefoon';

  @override
  String get profileFriendInvites => 'Vriend uitnodigen';

  @override
  String get profileFriendRequestResponseNotifications => 'Meldingen over vriendschapsverzoeken en reacties daarop';

  @override
  String get profileTripUpdates => 'Reisupdates';

  @override
  String get profileSettlementUpdates => 'Updates over de afrekening';

  @override
  String get profileRemoveImage => 'Afbeelding verwijderen';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Een geldig e-mailadres voor je account is vereist om je wachtwoord te wijzigen. Neem contact op met de ondersteuning als je e-mailadres ontbreekt of onjuist is.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'De verwijderingslink kon niet worden verzonden. Probeer het opnieuw.';

  @override
  String get profileEditOverviewCurrency => 'Jouw valuta';

  @override
  String get profileEditPaymentMethod => 'Betaalmethode';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Bankoverschrijving, Revolut, PayPal.me';

  @override
  String get profileEditBackProfile => 'Terug naar profiel';

  @override
  String get profileEditPasswordUpdated => 'Wachtwoord bijgewerkt.';

  @override
  String get profileEditFailedUpdatePassword => 'Het bijwerken van het wachtwoord is mislukt.';

  @override
  String profileEditEmail(Object email) {
    return 'Account: $email';
  }

  @override
  String get profileEditSearchCurrency => 'Zoek valuta';

  @override
  String get profileEditNoCurrenciesFound => 'Geen valuta\'s gevonden';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Je aandeel op Home wordt ook in deze valuta opgeteld, en nieuwe reizen beginnen ermee.';

  @override
  String get profileEditPaymentInfoUpdated => 'Betalingsgegevens bijgewerkt.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Betalingsgegevens konden niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get profileEditCurrentPassword => 'Huidig wachtwoord';

  @override
  String get profileEditBankTransferIbanSwift => 'Bankoverschrijving (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'paypal.me-link';

  @override
  String get profileEditChoosePaymentMethod => 'Kies een betaalmethode';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'Voor overschrijvingen in het Verenigd Koninkrijk moet de sortcode uit 6 cijfers bestaan en het rekeningnummer uit 8 cijfers.';

  @override
  String get profileEditPaymentInfo => 'Betalingsgegevens';

  @override
  String get profileEditSaveDetails => 'Gegevens opslaan';

  @override
  String get profileEditBankRegion => 'Bankregio';

  @override
  String get profileEditEurope => 'Europa';

  @override
  String get profileEditSortCode => 'Sorteercode';

  @override
  String get profileEditExample112233 => 'Voorbeeld: 112233';

  @override
  String get profileEditNumber => 'Rekeningnummer';

  @override
  String get profileEdit8Digits => '8 cijfers';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'Gebruik voor binnenlandse overschrijvingen in het VK de sort code + rekeningnummer.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Voorbeeld: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 of 11 tekens';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'De naam van de rekeninghouder wordt overgenomen uit de volledige naam in het profiel.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/username of gebruikersnaam';

  @override
  String get profileEditRevolut => 'Revolut';

  @override
  String get profileEditPaypalMe => 'PayPal.me';

  @override
  String get profileEditWise => 'Wise';

  @override
  String get profileEditWisePayUsername => 'wise.com/pay/me/username';

  @override
  String get profileEditUk => 'VK';

  @override
  String get profileEditIbanLabel => 'IBAN';

  @override
  String get profileEditBicSwiftLabel => 'BIC / SWIFT';

  @override
  String get profileEditRevolutMe => 'Revolut.me';

  @override
  String get imageCropperAdjustAvatar => 'Pas de avatar aan';

  @override
  String get imageCropperAdjustTripImage => 'Pas de reisfoto aan';

  @override
  String get imageCropRotate => 'Foto draaien';

  @override
  String get imageCropReset => 'Uitsnede herstellen';

  @override
  String get imageCropEditAction => 'Uitsnede bewerken';

  @override
  String get imageCropZoomIn => 'Inzoomen';

  @override
  String get imageCropZoomOut => 'Uitzoomen';

  @override
  String get imageCropZoomOnly => 'Van deze foto is alleen de bijgesneden versie bewaard, dus je kunt alleen inzoomen.';

  @override
  String get imageCropLoadFailed => 'Deze foto kon niet worden geopend.';

  @override
  String get imageCropSaveFailed => 'De nieuwe uitsnede kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get imageCropChanged => 'Deze foto is intussen gewijzigd. Sluit dit scherm en open het opnieuw.';

  @override
  String get copyAction => 'Kopiëren';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'Brits pond';

  @override
  String get currencyNameChf => 'Zwitserse frank';

  @override
  String get currencyNameNok => 'Noorse kroon';

  @override
  String get currencyNameSek => 'Zweedse kroon';

  @override
  String get currencyNameDkk => 'Deense kroon';

  @override
  String get currencyNamePln => 'Poolse zloty';

  @override
  String get currencyNameCzk => 'Tsjechische kroon';

  @override
  String get currencyNameHuf => 'Hongaarse forint';

  @override
  String get currencyNameRon => 'Roemeense leu';

  @override
  String get currencyNameBgn => 'Bulgaarse lev';

  @override
  String get currencyNameIsk => 'IJslandse kroon';

  @override
  String get currencyNameAll => 'Albanese lek';

  @override
  String get currencyNameBam => 'Bosnië en Herzegovina Mark';

  @override
  String get currencyNameByn => 'Wit-Russische roebel';

  @override
  String get currencyNameMdl => 'Moldavische leu';

  @override
  String get currencyNameMkd => 'Macedonische denar';

  @override
  String get currencyNameRsd => 'Servische dinar';

  @override
  String get currencyNameUah => 'Oekraïense hryvnia';

  @override
  String get currencyNameGel => 'Georgische lari';

  @override
  String get currencyNameTry => 'Turkse lira';

  @override
  String get currencyNameUsd => 'Amerikaanse dollar';

  @override
  String get currencyNameJpy => 'Japanse yen';

  @override
  String get currencyNameCny => 'Chinese yuan';

  @override
  String get currencyNameCad => 'Canadese dollar';

  @override
  String get currencyNameAud => 'Australische dollar';

  @override
  String get currencyNameRub => 'Russische roebel';

  @override
  String get currencyNameMxn => 'Mexicaanse peso';

  @override
  String get currencyNameBrl => 'Braziliaanse real';

  @override
  String get currencyNameArs => 'Argentijnse peso';

  @override
  String get currencyNameClp => 'Chileense peso';

  @override
  String get currencyNameCop => 'Colombiaanse peso';

  @override
  String get currencyNamePen => 'Peruaanse sol';

  @override
  String get currencyNameUyu => 'Uruguayaanse peso';

  @override
  String get currencyNameBob => 'Boliviaanse boliviano';

  @override
  String get currencyNamePyg => 'Paraguayaanse guarani';

  @override
  String get currencyNameCrc => 'Costa Ricaanse colon';

  @override
  String get currencyNameDop => 'Dominicaanse peso';

  @override
  String get currencyNameGtq => 'Guatemalteekse quetzal';

  @override
  String get currencyNamePab => 'Panamese balboa';

  @override
  String get currencyNameHnl => 'Hondurese lempira';

  @override
  String get currencyNameNio => 'Nicaraguaanse córdoba';

  @override
  String get currencyNameJmd => 'Jamaicaanse dollar';

  @override
  String get currencyNameBbd => 'Barbadaanse dollar';

  @override
  String get currencyNameBsd => 'Bahamaanse dollar';

  @override
  String get currencyNameTtd => 'Trinidad en Tobago-dollar';

  @override
  String get currencyNameXcd => 'Oost-Caribische dollar';

  @override
  String get currencyNameBzd => 'Belizaanse dollar';

  @override
  String get currencyNameAwg => 'Arubaanse gulden';

  @override
  String get currencyNameBmd => 'Bermuda-dollar';

  @override
  String get currencyNameKyd => 'Kaaimaneilandse dollar';

  @override
  String get currencyNameKrw => 'Zuid-Koreaanse won';

  @override
  String get currencyNameInr => 'Indiase roepie';

  @override
  String get currencyNameThb => 'Thaise baht';

  @override
  String get currencyNameVnd => 'Vietnamese dong';

  @override
  String get currencyNameIdr => 'Indonesische roepia';

  @override
  String get currencyNameMyr => 'Maleisische ringgit';

  @override
  String get currencyNameSgd => 'Singaporese dollar';

  @override
  String get currencyNamePhp => 'Filipijnse peso';

  @override
  String get currencyNameHkd => 'Hongkongse dollar';

  @override
  String get currencyNameTwd => 'Nieuwe Taiwanese dollar';

  @override
  String get currencyNameLkr => 'Sri Lankaanse roepie';

  @override
  String get currencyNameNpr => 'Nepalese roepie';

  @override
  String get currencyNameBdt => 'Bengalese taka';

  @override
  String get currencyNamePkr => 'Pakistaanse roepie';

  @override
  String get currencyNameKhr => 'Cambodjaanse riel';

  @override
  String get currencyNameLak => 'Laotiaanse kip';

  @override
  String get currencyNameMmk => 'Myanmarese kyat';

  @override
  String get currencyNameMnt => 'Mongoolse tugrik';

  @override
  String get currencyNameMop => 'Macause pataca';

  @override
  String get currencyNameBnd => 'Bruneise dollar';

  @override
  String get currencyNameMvr => 'Maldivische rufiyaa';

  @override
  String get currencyNameBtn => 'Bhutaanse ngultrum';

  @override
  String get currencyNameKzt => 'Kazachse tenge';

  @override
  String get currencyNameUzs => 'Oezbeekse sum';

  @override
  String get currencyNameKgs => 'Kirgizische som';

  @override
  String get currencyNameTjs => 'Tadzjiekse somoni';

  @override
  String get currencyNameAzn => 'Azerbeidzjaanse manat';

  @override
  String get currencyNameAmd => 'Armeense dram';

  @override
  String get currencyNameAed => 'Verenigde Arabische Emiraten-dirham';

  @override
  String get currencyNameSar => 'Saoedi-Arabische riyal';

  @override
  String get currencyNameQar => 'Qatarese rial';

  @override
  String get currencyNameOmr => 'Omaanse rial';

  @override
  String get currencyNameKwd => 'Koeweitse dinar';

  @override
  String get currencyNameBhd => 'Bahreinse dinar';

  @override
  String get currencyNameJod => 'Jordaanse dinar';

  @override
  String get currencyNameIls => 'Israëlische nieuwe shekel';

  @override
  String get currencyNameLbp => 'Libanees pond';

  @override
  String get currencyNameIqd => 'Iraakse dinar';

  @override
  String get currencyNameZar => 'Zuid-Afrikaanse rand';

  @override
  String get currencyNameEgp => 'Egyptisch pond';

  @override
  String get currencyNameMad => 'Marokkaanse dirham';

  @override
  String get currencyNameTnd => 'Tunesische dinar';

  @override
  String get currencyNameDzd => 'Algerijnse dinar';

  @override
  String get currencyNameKes => 'Keniaanse shilling';

  @override
  String get currencyNameTzs => 'Tanzaniaanse shilling';

  @override
  String get currencyNameUgx => 'Oegandese shilling';

  @override
  String get currencyNameRwf => 'Rwandese frank';

  @override
  String get currencyNameEtb => 'Ethiopische birr';

  @override
  String get currencyNameGhs => 'Ghanese cedi';

  @override
  String get currencyNameNgn => 'Nigeriaanse naira';

  @override
  String get currencyNameXof => 'CFA-franc BCEAO';

  @override
  String get currencyNameXaf => 'CFA-frank';

  @override
  String get currencyNameMur => 'Mauritiaanse roepie';

  @override
  String get currencyNameScr => 'Seychelse roepie';

  @override
  String get currencyNameNad => 'Namibische dollar';

  @override
  String get currencyNameBwp => 'Botswaanse pula';

  @override
  String get currencyNameZmw => 'Zambiaanse kwacha';

  @override
  String get currencyNameMzn => 'Mozambikaanse metical';

  @override
  String get currencyNameAoa => 'Angolese kwanza';

  @override
  String get currencyNameMga => 'Malagassische ariary';

  @override
  String get currencyNameCve => 'Kaapverdische escudo';

  @override
  String get currencyNameGmd => 'Gambiaanse dalasi';

  @override
  String get currencyNameNzd => 'Nieuw-Zeelandse dollar';

  @override
  String get currencyNameFjd => 'Fiji-dollar';

  @override
  String get currencyNameXpf => 'CFP-frank';

  @override
  String get currencyNameWst => 'Samoaanse tala';

  @override
  String get currencyNameVuv => 'Vanuatuaanse vatu';

  @override
  String get currencyNameTop => 'Tongaanse paʻanga';

  @override
  String get currencyNamePgk => 'Papoea-Nieuw-Guinese kina';

  @override
  String get expenseCategoryFood => 'Eten';

  @override
  String get expenseCategoryGroceries => 'Boodschappen';

  @override
  String get expenseCategoryFuel => 'Brandstof';

  @override
  String get expenseCategoryTransport => 'Vervoer';

  @override
  String get expenseCategoryAccommodation => 'Accommodatie';

  @override
  String get expenseCategoryActivities => 'Activiteiten';

  @override
  String get expenseCategoryTickets => 'Tickets';

  @override
  String get expenseCategoryShopping => 'Winkelen';

  @override
  String get expenseCategoryParty => 'Feest';

  @override
  String get expenseCategoryParking => 'Parkeren';

  @override
  String get expenseCategoryOther => 'Overig';

  @override
  String get shellTripAlreadyInListOpened => 'De reis staat al in je lijst. We hebben deze voor je geopend.';

  @override
  String get shellJoinedTripFromInviteLink => 'Deelname aan de reis via de uitnodigingslink.';

  @override
  String get shellFailedToOpenInviteLink => 'Het openen van de uitnodigingslink is mislukt.';

  @override
  String get shellFailedToOpenFriendLink => 'Kan de vriendlink niet openen.';

  @override
  String get shellTripInviteTitle => 'Uitnodiging voor een reis';

  @override
  String get shellNoAction => 'Nee';

  @override
  String get shellYesAction => 'Ja';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Alleen de aanmaker van de reis kan deze reis verwijderen.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Alleen actieve reizen kunnen worden verwijderd.';

  @override
  String get shellTripDeleted => 'Reis verwijderd.';

  @override
  String get shellFailedToDeleteTrip => 'Het verwijderen van de reis is mislukt.';

  @override
  String get shellFailedToLoadNotifications => 'Het laden van meldingen is mislukt.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Nieuwe melding: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Meldingen konden niet worden bijgewerkt.';

  @override
  String get shellMarkAllAsReadAction => 'Alles als gelezen markeren';

  @override
  String get shellEarlierSection => 'Eerder';

  @override
  String get shellShowMoreEarlierAction => 'Meer eerdere resultaten weergeven';

  @override
  String get shellLoadingMore => 'Meer laden...';

  @override
  String get shellLoadMoreNotificationsAction => 'Meer meldingen laden';

  @override
  String get shellTripNoLongerAvailable => 'Deze reis is niet langer beschikbaar.';

  @override
  String get shellFailedToOpenTrip => 'Het openen van de reis is mislukt.';

  @override
  String get pushExpenseNotFound => 'Deze uitgave staat niet meer in de reis.';

  @override
  String get shellYesterday => 'Gisteren';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Je bent al lid van \"$tripName\". Wil je deze reis nu openen?\n\nUitgenodigd door: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Wil je deelnemen aan reis \"$tripName\"?\n\nUitgenodigd door: $inviterName';
  }

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Reis aangemaakt, maar het uploaden van de afbeelding is mislukt.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Reis aangemaakt, maar het uploaden van de afbeelding is mislukt: $arg1';
  }

  @override
  String get tripsLoadMore => 'Meer laden';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return '\"$arg1\" verwijderen? Dit is alleen toegestaan voordat er uitgaven zijn toegevoegd.';
  }

  @override
  String get tripsFrom => 'Van';

  @override
  String get tripsSelectDate => 'Selecteer datum';

  @override
  String get tripsTo => 'Om';

  @override
  String get tripsMainCurrency => 'Hoofdvaluta';

  @override
  String get tripsSelectStartDate => 'Kies wanneer de reis begint.';

  @override
  String get tripsEndDateOptional => 'Optioneel';

  @override
  String get tripsClearEndDate => 'Einddatum verwijderen';

  @override
  String get workspaceTripMembers => 'Reisdeelnemers';

  @override
  String get workspaceFailedToLoadFriends => 'Het laden van vrienden is mislukt.';

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'Er zijn geen vrienden beschikbaar. Voeg eerst vrienden toe.';

  @override
  String get workspaceSettle => 'Afrekenen';

  @override
  String get workspaceOwesToTheGroup => 'Is verschuldigd aan de groep';

  @override
  String get workspaceOpenFlow => 'Details';

  @override
  String get workspaceReadyToSettle => 'Klaar om af te rekenen';

  @override
  String get workspaceIMReady => 'Ik ben er klaar voor';

  @override
  String get workspaceGetsBackFromTheGroup => 'Krijgt geld terug van de groep';

  @override
  String get workspaceSettledWithTheGroup => 'Afgesproken met de groep';

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Alle deelnemers moeten aangeven dat ze klaar zijn voordat de afrekeningen kunnen beginnen.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Je hebt aangegeven dat je klaar bent om af te rekenen.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'De markering ‘Klaar voor afrekening’ is verwijderd.';

  @override
  String get workspaceReminderSent => 'Herinnering verzonden.';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Alleen de reisorganisator kan deze reis bewerken.';

  @override
  String get workspaceTripUpdated => 'Reis bijgewerkt.';

  @override
  String get workspaceFailedToUpdateTrip => 'Het bijwerken van de reis is mislukt.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Geen internet. De uitgave wordt opgeslagen zonder afbeelding van de bon.';

  @override
  String get workspaceRandomPicker => 'Willekeurige selectie';

  @override
  String get workspaceCurrency => 'Valuta';

  @override
  String get workspaceCategory => 'Categorie';

  @override
  String get workspaceCustomCategory => 'Aangepaste categorie';

  @override
  String get workspaceApartmentRentParkingEtc => 'Huur van een appartement, parkeren, enz.';

  @override
  String get workspaceEnterACustomCategory => 'Voer een aangepaste categorie in.';

  @override
  String get workspacePickAnExpenseCategory => 'Kies een onkostencategorie.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'De categorie moet uit minimaal 2 tekens bestaan.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'De categorie mag maximaal 64 tekens bevatten.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'Het totaal van de procentuele verdeling moet 100% bedragen.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Het aantal aandelen moet voor elke deelnemer groter zijn dan 0.';

  @override
  String get workspaceMemberProfile => 'Ledenprofiel';

  @override
  String get workspaceTripOwner => 'Reisorganisator';

  @override
  String get workspaceMember => 'Lid';

  @override
  String get workspaceReadyForSettlement => 'Klaar voor afrekening';

  @override
  String get workspaceNotReadyForSettlement => 'Nog niet klaar voor afwikkeling';

  @override
  String get workspaceBankDetails => 'Bankgegevens';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'IBAN- en uitbetalingsgegevens worden hier in een volgende update toegevoegd.';

  @override
  String get workspacePaymentDetails => 'Betalingsgegevens';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Dit lid heeft nog geen uitbetalingsgegevens toegevoegd.';

  @override
  String get workspaceBankTransfer => 'Bankoverschrijving';

  @override
  String get workspaceHolder => 'Houder';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'De betalingslink kon niet worden geopend.';

  @override
  String get workspaceTripActivity => 'Reisactiviteit';

  @override
  String get workspacePaidExpenses => 'Betaalde uitgaven';

  @override
  String get workspacePaidTotal => 'Betaald totaalbedrag';

  @override
  String get workspaceInvolvedIn => 'Betrokken bij';

  @override
  String get workspaceCurrentTrip => 'Huidige reis';

  @override
  String get workspaceCommonTrips => 'Gezamenlijke reizen';

  @override
  String get workspaceLoadingCommonTrips => 'Gezamenlijke reizen laden…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Nog geen gezamenlijke reizen gevonden.';

  @override
  String get workspaceLoadingMoreExpenses => 'Meer uitgaven worden geladen...';

  @override
  String get workspaceTripFinished => 'Reis voltooid';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'De afrekeningen zijn voor deze reis ontgrendeld.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Rond de reis af om de afrekening te starten.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 heeft de overboeking gemarkeerd als verzonden.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Wachten tot $arg1 de betaling als betaald markeert.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 heeft de ontvangst van de betaling bevestigd.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Wachten op bevestiging van $arg1.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Alle afrekeningen van de reis zijn volledig afgerond.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Eindstatus nadat alle overboekingen zijn bevestigd.';

  @override
  String get workspaceSettlementFlow => 'Afwikkelingsproces';

  @override
  String get workspaceActions => 'Acties';

  @override
  String get workspaceQuickPay => 'Snel betalen';

  @override
  String get workspacePayWithRevolut => 'Betaal met Revolut';

  @override
  String get workspacePayWithPaypal => 'Betaal met PayPal';

  @override
  String get workspacePayWithWise => 'Betaal met Wise';

  @override
  String get workspaceTransferIsConfirmed => 'De overboeking is bevestigd.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Wachten tot het andere lid de volgende stap voltooit.';

  @override
  String get workspaceSendReminder => 'Herinnering versturen';

  @override
  String get workspaceInProgress => 'In uitvoering';

  @override
  String get workspaceNoRecentActivityYet => 'Nog geen recente activiteit.';

  @override
  String get workspaceUnknownTime => 'Onbekende tijd';

  @override
  String get workspaceJustNow => 'Zojuist';

  @override
  String workspaceMinAgo(Object arg1) {
    return '$arg1 min geleden';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return '$arg1 uur geleden';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return '$arg1 d geleden';
  }

  @override
  String get friendsRemoveFriend => 'Vriend verwijderen';

  @override
  String get friendsRemoveThisFriend => 'Deze vriend verwijderen?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 wordt uit je vriendenlijst verwijderd. Je kunt deze persoon later weer toevoegen.';
  }

  @override
  String get friendsContinue => 'Ga verder';

  @override
  String get friendsFriendRemoved => 'Vriend verwijderd.';

  @override
  String get friendsCouldNotRemoveFriend => 'Kon vriend niet verwijderen.';

  @override
  String get friendsFriendProfile => 'Vriendprofiel';

  @override
  String get friendsMoreActions => 'Meer acties';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Deze vriend heeft nog geen uitbetalingsgegevens toegevoegd.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'De gezamenlijke reizen konden nu niet worden geladen.';

  @override
  String friendsMembers(Object arg1) {
    return 'Leden: $arg1';
  }

  @override
  String get friendsRequests => 'Verzoeken';

  @override
  String get friendsIncomingRequestSubtitle => 'wil vrienden worden';

  @override
  String get friendsOutgoingInviteSubtitle => 'Uitnodiging verzonden';

  @override
  String get friendsNoPendingActivity => 'Geen vriendschapsverzoeken';

  @override
  String get friendsDecline => 'Weigeren';

  @override
  String get friendsAccept => 'Accepteren';

  @override
  String get friendsNoFriendsYet => 'Nog geen vrienden';

  @override
  String get friendsUser => 'Gebruiker';

  @override
  String get friendsScanQr => 'Scan QR-code';

  @override
  String get friendsMyQr => 'Mijn QR';

  @override
  String get friendsScanFriendQrTitle => 'Scan de QR-code van een vriend';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Plaats de QR-code van een vriend in het kader';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Houd de QR-code binnen het kader';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return '${arg1}toevoegen als vriend?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 ontvangt je vriendschapsverzoek.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return '$arg1\'s vriendschapsverzoek accepteren?';
  }

  @override
  String get friendsMyFriendQrTitle => 'My Friend QR';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Voeg me toe op Splyto.';

  @override
  String get friendsTripSplitFriendCode => 'Splyto-vriendenlink';

  @override
  String get shareAction => 'Delen';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'Een QR-code is geen geldige vriendcode.';

  @override
  String get friendsYouCannotAddYourself => 'Je kunt jezelf niet toevoegen.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Deze gebruiker staat al in je vriendenlijst.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'De uitnodiging naar deze gebruiker is al verzonden.';

  @override
  String get friendsFriendRequestProcessed => 'Vriendschapsverzoek verwerkt.';

  @override
  String get friendsFailedToProcessFriendQr => 'Het verwerken van de QR-code van een vriend is mislukt.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Je gebruikersprofiel kon niet worden geladen.';

  @override
  String get friendsMyProfile => 'Mijn profiel';

  @override
  String get friendsFriendAdded => 'Vriend toegevoegd.';

  @override
  String get friendsRequestDeclined => 'Verzoek afgewezen.';

  @override
  String get friendsFailedToUpdateRequest => 'Het bijwerken van het verzoek is mislukt.';

  @override
  String get friendsKeep => 'Behouden';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Uitnodiging voor $arg1 geannuleerd.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Het annuleren van de uitnodiging is mislukt.';

  @override
  String get analyticsDailySpending => 'Dagelijkse uitgaven';

  @override
  String get analyticsByCategory => 'Per categorie';

  @override
  String get friendsAddFriend => 'Vriend toevoegen';

  @override
  String get friendsInviteAction => 'Uitnodigen';

  @override
  String get paymentHolderNameCopied => 'Naam van de houder gekopieerd.';

  @override
  String get paymentIbanCopied => 'IBAN gekopieerd.';

  @override
  String get paymentSwiftCopied => 'SWIFT gekopieerd.';

  @override
  String get paymentRevtagCopied => 'Revtag gekopieerd.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Kon niet naar het klembord kopiëren.';

  @override
  String get paymentCopied => 'Gekopieerd.';

  @override
  String get paymentRequestAction => 'Betaling aanvragen';

  @override
  String get paymentRecordAction => 'Betaling vastleggen';

  @override
  String get paymentRequestSheetTitle => 'Betaling aanvragen';

  @override
  String get paymentRecordSheetTitle => 'Betaling vastleggen';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Vraag $arg1 om een bedrag te betalen dat hij/zij je op dit moment verschuldigd is.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Gebruik dit nadat je $arg1 buiten Splyto hebt betaald. Zij zullen de ontvangst bevestigen.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Maximaal $arg1';
  }

  @override
  String get paymentNoteHint => 'Bankoverschrijving, Revolut, contant geld...';

  @override
  String get paymentAmountPositiveError => 'Het bedrag moet groter zijn dan nul.';

  @override
  String get paymentAmountTooHighError => 'Het bedrag mag niet hoger zijn dan het openstaande saldo.';

  @override
  String get paymentRequestCreated => 'Betalingsverzoek verzonden.';

  @override
  String get paymentRecordedWaiting => 'Betaling geregistreerd. In afwachting van bevestiging.';

  @override
  String get paymentConfirmTitle => 'Bevestig betaling';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Bevestig dat je $arg1 van $arg2 hebt ontvangen.';
  }

  @override
  String get paymentConfirmedMessage => 'Betaling bevestigd.';

  @override
  String get paymentCancelRecordTitle => 'Betalingsgegevens annuleren';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'De registratie van je betaling van $arg1 aan $arg2 annuleren?';
  }

  @override
  String get paymentRecordCancelled => 'Betalingsvermelding geannuleerd.';

  @override
  String get paymentNotReceivedTitle => 'Betaling niet ontvangen';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'De betaling van $arg1 van $arg2 markeren als niet ontvangen?';
  }

  @override
  String get paymentMarkedNotReceived => 'Betaling gemarkeerd als niet ontvangen.';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Openstaande betaalverzoeken: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Betalingen die op bevestiging wachten: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Geregistreerde betalingen';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 heeft een betaling aangevraagd bij $arg2';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 heeft $arg2 betaald';
  }

  @override
  String get paymentRequestPendingStatus => 'Betaling aangevraagd';

  @override
  String get paymentAwaitingConfirmationStatus => 'In afwachting van bevestiging';

  @override
  String get paymentReviewRequestAction => 'Beoordelingsverzoek';

  @override
  String get paymentViewDetailsAction => 'Betalingsgegevens';

  @override
  String get paymentMarkPaidAction => 'Ik heb betaald';

  @override
  String get paymentDeclineAction => 'Weigeren';

  @override
  String get paymentRequestReviewTitle => 'Betalingsverzoek';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 heeft $arg2 bij je aangevraagd. Betaal buiten Splyto om en markeer het vervolgens als betaald.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Verzoek als betaald markeren?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Bevestig pas nadat je $arg1 hebt betaald aan $arg2 buiten Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Gemarkeerd als betaald. In afwachting van bevestiging.';

  @override
  String get paymentRequestCancelTitle => 'Betalingsverzoek annuleren?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Je betaalverzoek van $arg1 aan $arg2 annuleren?';
  }

  @override
  String get paymentRequestCancelled => 'Betalingsverzoek geannuleerd.';

  @override
  String get paymentRequestDeclineTitle => 'Betalingsverzoek afwijzen?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Het betaalverzoek van $arg2 voor $arg1 afwijzen? Deze persoon krijgt een melding.';
  }

  @override
  String get paymentRequestDeclined => 'Betalingsverzoek afgewezen.';

  @override
  String get paymentPendingBeforeFinish => 'Los openstaande betalingsverzoeken en onbevestigde betalingen op vóór de definitieve afrekening.';

  @override
  String get notificationPaymentRequestedTitle => 'Betaling aangevraagd';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 heeft $arg2 bij u aangevraagd.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Je hebt een betalingsverzoek ontvangen.';

  @override
  String get notificationPaymentRequestSentTitle => 'Gevraagde betaling verzonden';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 heeft je $arg2-betalingsverzoek gemarkeerd als betaald.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Je betalingsverzoek is gemarkeerd als betaald.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Betalingsverzoek geannuleerd';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 heeft het betalingsverzoek van $arg2 geannuleerd.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Een betalingsverzoek is geannuleerd.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Betalingsverzoek afgewezen';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 heeft je $arg2-betalingsverzoek afgewezen.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Uw betalingsverzoek is afgewezen.';

  @override
  String get notificationPaymentSentTitle => 'Betaling gemarkeerd als verzonden';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 heeft $arg2 gemarkeerd als aan jou betaald.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Er is een betaling gemarkeerd als naar jou verzonden.';

  @override
  String get notificationPaymentConfirmedTitle => 'Betaling bevestigd';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 heeft de ontvangst van $arg2 van jou bevestigd.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Uw betaling is bevestigd.';

  @override
  String get notificationPaymentCancelledTitle => 'Betaling geannuleerd';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 heeft de $arg2-betalingsmarkering geannuleerd.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Een betalingsmarkering is geannuleerd.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Betaling niet ontvangen';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 heeft de $arg2-betaling gemarkeerd als niet ontvangen.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Een betaling is gemarkeerd als niet ontvangen.';

  @override
  String get quickStartTitle => 'Snel aan de slag';

  @override
  String get quickStartCreateTitle => 'Alleen of met vrienden';

  @override
  String get quickStartCreateBody => 'Maak een reis voor jezelf of een groep. Voeg vrienden toe via een link of QR-code en nodig ze uit.';

  @override
  String get quickStartExpenseTitle => 'Uitgaven in veel valuta';

  @override
  String get quickStartExpenseBody => 'Kies wie betaald heeft en hoe je deelt. Andere valuta worden omgerekend tegen de koers van de aankoopdatum, ook als je ze later toevoegt.';

  @override
  String get quickStartSettleTitle => 'Eenvoudig afrekenen';

  @override
  String get quickStartSettleBody => 'Zie wie wat aan wie schuldig is, betaal op je eigen manier en bevestig het in de app.';

  @override
  String get quickStartAnalyticsTitle => 'Budget en uitgaven';

  @override
  String get quickStartAnalyticsBody => 'Stel een budget in voor je reis of groep en bekijk uitgaven per categorie, reis en dag.';

  @override
  String get quickStartMapTitle => 'Bewaar je plekken';

  @override
  String get quickStartMapBody => 'Voeg bezochte steden toe aan je privéreiskaart. Alleen jij kunt die zien.';

  @override
  String get quickStartLiveTitle => 'Vind elkaar';

  @override
  String get quickStartLiveBody => 'Deel op groepsreizen je live locatie voor de tijd die je kiest. Reisdeelnemers kunnen die zien en je kunt altijd stoppen.';

  @override
  String get quickStartNext => 'Volgende';

  @override
  String get quickStartBack => 'Terug';

  @override
  String get quickStartSkip => 'Overslaan';

  @override
  String get quickStartCreateAction => 'Reis aanmaken';

  @override
  String get quickStartSignUpAction => 'Registreren';

  @override
  String quickStartStep(int step, int total) {
    return 'Stap $step van $total';
  }

  @override
  String get workspaceTripTotal => 'Totaal van de reis';

  @override
  String get workspacePersonalTotal => 'Totaal uitgegeven';

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Je krijgt $amount terug';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Leden: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Uitgaven zoeken';

  @override
  String get workspaceExpensesToday => 'Vandaag';

  @override
  String get workspaceClearSearch => 'Zoek';

  @override
  String get workspaceSearchLoadedHint => 'De zoekfunctie omvat geladen uitgaven. Laad meer om oudere uitgaven mee te nemen.';

  @override
  String get workspaceNoExpenseMatches => 'Geen overeenkomende uitgaven';

  @override
  String get workspaceNoExpenseMatchesBody => 'Probeer een andere zoekopdracht of wis deze om alle geladen uitgaven te zien.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Voeg je eerste uitgave toe om je uitgaven bij te houden.';

  @override
  String get workspaceEmptyGroupExpenses => 'Voeg je eerste gedeelde uitgave toe om het aandeel van iedereen te zien.';

  @override
  String get workspaceLoadMoreExpenses => 'Meer uitgaven laden';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Oorspronkelijk bedrag: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Opmerkingen: $count';
  }

  @override
  String get workspaceLoadErrorTitle => 'Deze reis kon niet worden geladen';

  @override
  String get workspaceCachedWarning => 'Weergave van opgeslagen gegevens. Deze kunnen verouderd zijn.';

  @override
  String get workspaceActivityTab => 'Activiteit';

  @override
  String get workspaceLoadingTrip => 'Reis wordt geladen';

  @override
  String get workspaceRefreshFailed => 'Vernieuwen mislukt';

  @override
  String get expenseDetailsTitle => 'Uitgavendetails';

  @override
  String get expenseReceiptUploading => 'Bon uploaden…';

  @override
  String get expenseReceiptUploadOnSave => 'De bon wordt geüpload wanneer je opslaat.';

  @override
  String get expenseCommentsLoadFailed => 'Reacties konden niet worden geladen. Probeer het opnieuw.';

  @override
  String get expenseReplyAction => 'Reageren';

  @override
  String get expenseReplyHint => 'Schrijf een antwoord…';

  @override
  String expenseReplyTo(String name) {
    return 'Beantwoord aan $name';
  }

  @override
  String get balanceEmptyBody => 'Saldi worden weergegeven nadat uitgaven zijn toegevoegd.';

  @override
  String get balanceAfterPayments => 'Saldi omvatten bevestigde betalingen.';

  @override
  String get settlementEmptyActive => 'Markeer iedereen als ‘klaar’ voordat je begint met de eindafrekening.';

  @override
  String get settlementEmptyClosed => 'Er zijn geen overboekingen vermeld voor deze reis.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return '$count van $total overboekingen bevestigd';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count van $total leden zijn klaar';
  }

  @override
  String get settlementMemberReady => 'Klaar';

  @override
  String get settlementMemberNotReady => 'Nog niet klaar';

  @override
  String get activityLoadFailed => 'De activiteit kon niet worden vernieuwd. Eventuele zichtbare vermeldingen zijn mogelijk verouderd.';

  @override
  String get activityMember => 'Reisdeelnemer';

  @override
  String get friendsEmptyBody => 'Voeg vrienden toe met een QR-code of deel je vriendenlink.';

  @override
  String get friendsDeclineAction => 'Weigeren';

  @override
  String get friendsLoading => 'Vrienden worden geladen';

  @override
  String get memberActivityScope => 'Gebaseerd op ingevoerde uitgaven; dit dekt mogelijk niet de gehele reis.';

  @override
  String get sharedTripsLoadedLimit => 'Er worden maximaal 20 gedeelde reizen weergegeven.';

  @override
  String get memberRemoveTitle => 'Lid verwijderen?';

  @override
  String memberRemoveBody(String name) {
    return '$name uit deze reis verwijderen? Dit is alleen mogelijk als er geen uitgaven, afrekeningen of saldi zijn.';
  }

  @override
  String get memberRemoveAction => 'Verwijderen uit de reis';

  @override
  String memberRemoved(String name) {
    return '$name is uit de reis verwijderd.';
  }

  @override
  String get profilePaymentNotAdded => 'Nog niet toegevoegd';

  @override
  String get friendRelationshipLabel => 'Vriend';

  @override
  String get sharedTripsEmptyBody => 'Reizen waaraan jullie beiden deelnemen, verschijnen hier.';

  @override
  String get analyticsAllTrips => 'Alle reizen';

  @override
  String get analyticsByTrip => 'Per reis';

  @override
  String get analyticsYourSpending => 'Je uitgaven';

  @override
  String get analyticsActiveArchived => 'Actieve en gearchiveerde reizen';

  @override
  String get analyticsTrips => 'Reizen';

  @override
  String get analyticsPaidByMember => 'Betaald door lid';

  @override
  String get analyticsYouPaid => 'Je hebt betaald.';

  @override
  String get analyticsYouGetBack => 'Je krijgt terug';

  @override
  String get analyticsYouOwe => 'Je bent verschuldigd';

  @override
  String get analyticsPaidForOthers => 'Betaald voor anderen';

  @override
  String get analyticsOthersPaidForYou => 'Anderen betaalden voor jou';

  @override
  String get analyticsParticipants => 'Deelnemers';

  @override
  String get analyticsYourCategories => 'Uw uitgaven per categorie';

  @override
  String get analyticsTripTotalByCategory => 'Reistotaal per categorie';

  @override
  String get analyticsLargestShares => 'Mijn grootste kostenaandelen';

  @override
  String get analyticsLargestExpenses => 'Grootste uitgaven';

  @override
  String get analyticsSpendingByTrip => 'Uw uitgaven per reis';

  @override
  String get analyticsEmptyTitle => 'Nog geen uitgaven';

  @override
  String get analyticsEmptyBody => 'Je uitgaven verschijnen hier wanneer je uitgaven aan een reis toevoegt.';

  @override
  String get analyticsPeriodEmptyBody => 'Er zijn geen kosten verbonden aan deze weergave. Probeer een andere reis of periode.';

  @override
  String get analyticsLoadFailed => 'Het volledige uitgavenoverzicht kon niet worden geladen. Probeer het opnieuw.';

  @override
  String get analyticsLastLoaded => 'Het laat het laatst succesvol geladen rapport zien.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitgaven',
      one: '$count uitgave',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Reisopties';

  @override
  String get editTripAction => 'Reis bewerken';

  @override
  String get deleteTripAction => 'Reis verwijderen';

  @override
  String get inviteTripMembersAction => 'Leden uitnodigen';

  @override
  String get tripCoverPhoto => 'Omslagfoto';

  @override
  String get tripInviteLaterHint => 'Je kunt mensen uitnodigen nadat je de reis hebt aangemaakt.';

  @override
  String get friendInviteToTrip => 'Uitnodigen voor een reis';

  @override
  String get friendChooseTrip => 'Kies een reis';

  @override
  String get friendNoInvitableTrips => 'Er zijn geen beschikbare reizen. Je kunt vrienden uitnodigen voor actieve groepsreizen die je beheert, tenzij ze al lid zijn of een uitstaande uitnodiging hebben.';

  @override
  String get friendTripInviteSent => 'Uitnodiging verzonden.';

  @override
  String get friendTripUnavailable => 'Deze reis is niet langer beschikbaar voor deze actie. Vernieuw de pagina en probeer het opnieuw.';

  @override
  String get friendTripActionFailed => 'Deze actie kon niet worden voltooid. Probeer het opnieuw.';

  @override
  String get profileContactDescription => 'Heb je een probleem, een suggestie of een vraag over Splyto? Stuur ons een e-mail — we helpen je graag verder.';

  @override
  String get profileContactEmailAction => 'Schrijf een e-mail';

  @override
  String get profileContactEmailUnavailable => 'De e-mailapp kon niet worden geopend. Kopieer het adres en stuur ons een e-mail vanuit je eigen e-mailapp.';

  @override
  String get profilePrivacyPolicy => 'Privacybeleid';

  @override
  String get addReceiptAction => 'Ontvangstbewijs toevoegen';

  @override
  String get receiptPickFailed => 'Het ontvangstbewijs kon niet worden geladen. Probeer het opnieuw.';

  @override
  String get receiptPdfUnreadable => 'Deze pdf kon niet worden geopend. Hij is mogelijk beschadigd of met een wachtwoord beveiligd.';

  @override
  String get receiptPdfTooLarge => 'Deze pdf is te groot. Kies een bestand kleiner dan 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'Toegevoegde pagina’s uit de pdf: $added van $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Splyto bijwerken';

  @override
  String get appUpdateRequiredBody => 'Deze versie van Splyto wordt niet meer ondersteund. Werk de app bij om hem te blijven gebruiken. Je reizen en uitgaven zijn veilig.';

  @override
  String get appUpdateRecommendedBody => 'Er is een nieuwe versie van Splyto beschikbaar.';

  @override
  String get appUpdateRecommendedTitle => 'Update beschikbaar';

  @override
  String get appUpdateAction => 'Bijwerken';

  @override
  String get appUpdateLaterAction => 'Later';

  @override
  String get receiptPhotoAccessDenied => 'Geef Splyto in de Instellingen toegang tot de camera of fotobibliotheek en probeer het vervolgens opnieuw.';

  @override
  String get receiptPhotoLabel => 'Foto van de bon';

  @override
  String get replaceReceiptAction => 'Vervang \'ontvangstbewijs\'';

  @override
  String get removeReceiptAction => 'Ontvangstbewijs verwijderen';

  @override
  String get restoreReceiptAction => 'Vorige ontvangstbewijs herstellen';

  @override
  String get expenseSplitBetween => 'Verdeling tussen';

  @override
  String get expenseCustomSplit => 'Aangepaste verdeling';

  @override
  String get expenseAdjustmentsLabel => 'Aanpassingen';

  @override
  String get expenseAdjustmentFieldLabel => '+ of −';

  @override
  String get expenseAdjustmentsHint => 'Tel op of trek af per persoon. De rest wordt gelijk verdeeld.';

  @override
  String get expenseAdjustmentsMustFit => 'Aanpassingen mogen het totaal niet overschrijden en niemand kan minder dan nul schuldig zijn.';

  @override
  String get expenseItemsLabel => 'Items';

  @override
  String get expenseAddItem => 'Item toevoegen';

  @override
  String get expenseRemoveItem => 'Item verwijderen';

  @override
  String get expenseItemName => 'Item';

  @override
  String get expenseItemExtra => 'Belasting of fooi';

  @override
  String get expenseItemsPeople => 'Personen';

  @override
  String get expenseItemsEntered => 'Ingevoerd van de bon';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered van $total';
  }

  @override
  String get expenseItemList => 'Itemlijst';

  @override
  String expenseItemEach(String price) {
    return '$price per stuk';
  }

  @override
  String get expenseItemPriceEach => 'Prijs per stuk';

  @override
  String get expenseItemQty => 'Aantal';

  @override
  String get expenseNextItem => 'Volgend item';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Items $items + belasting of fooi $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Er ontbreekt $amount tot het bontotaal';
  }

  @override
  String expenseItemsOver(String amount) {
    return '$amount meer dan het bontotaal';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count over',
      one: '$count over',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count van $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Gedeeld met $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Nog niet toegewezen';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Alle items toegewezen · $total';
  }

  @override
  String get expenseItemsExtraShort => 'Naar verhouding';

  @override
  String get expenseItemShared => 'Gedeeld';

  @override
  String expenseItemsTotal(String total) {
    return 'Totaal van items: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Items moeten samen $total zijn.';
  }

  @override
  String get tripGuestAddAction => 'Persoon zonder app toevoegen';

  @override
  String get tripGuestNameLabel => 'Naam';

  @override
  String get tripGuestAddHint => 'Deze persoon heeft de app niet nodig. Jij voert in wat diegene betaalde en markeert de betalingen.';

  @override
  String get tripGuestBadge => 'Zonder app';

  @override
  String get tripGuestRenameAction => 'Naam wijzigen';

  @override
  String tripGuestAdded(String name) {
    return '$name toegevoegd';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Alle $amount verdeeld';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Nog $amount te verdelen';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount boven het totaal';
  }

  @override
  String get profilePaymentSharingTitle => 'Betaalmethoden delen met mijn reizen';

  @override
  String get profilePaymentSharingDescription => 'Geef geaccepteerde deelnemers van reizen die ik aanmaak of waaraan ik deelneem toegang tot mijn betaalmethoden. Dit geldt voor huidige en toekomstige reizen. Je kunt dit op elk moment uitschakelen om verdere toegang te voorkomen.';

  @override
  String get memberPaymentDetailsNotShared => 'Betaalmethoden worden niet gedeeld of zijn momenteel niet beschikbaar.';

  @override
  String get homeTripInvitations => 'Uitnodigingen voor reizen';

  @override
  String get homeNoTripInvitations => 'Geen uitstaande reisuitnodigingen';

  @override
  String get homeInvitationsLoadFailed => 'Uitnodigingen konden niet worden geladen. Probeer het nogmaals.';

  @override
  String get homeInvitationResponseFailed => 'De uitnodiging kon niet worden beantwoord. Probeer het nogmaals.';

  @override
  String get homeTripShareFailed => 'De reis kon niet worden gedeeld. Probeer het opnieuw.';

  @override
  String get settleStillToReceive => 'Nog te ontvangen';

  @override
  String get settleStillToPay => 'Nog te betalen';

  @override
  String get settleStepReady => 'Klaar';

  @override
  String get settleStepTripEnds => 'Reis eindigt';

  @override
  String get settleStepPay => 'Betalen';

  @override
  String get settleEstimateBadge => 'schatting';

  @override
  String get settleAddedAllMyExpenses => 'Ik heb al mijn uitgaven toegevoegd';

  @override
  String get settleToYou => 'Aan jou';

  @override
  String get settleYouPaySection => 'Jij betaalt';

  @override
  String get settleBetweenOthers => 'Tussen anderen';

  @override
  String get settlePaysYou => 'betaalt jou';

  @override
  String get settleYouPayRow => 'jij betaalt';

  @override
  String get settleRequestShort => 'Vragen';

  @override
  String get settleRecordShort => 'Ik heb betaald';

  @override
  String get memberHistoryPayment => 'Betaling';

  @override
  String get memberHistoryShare => 'aandeel';

  @override
  String get memberHistorySent => 'verstuurd';

  @override
  String get memberHistoryReceived => 'ontvangen';

  @override
  String get memberPaymentsSent => 'Verstuurd';

  @override
  String get memberPaymentsReceived => 'Ontvangen';

  @override
  String get expenseReceiptChip => 'Bon';

  @override
  String get expenseTypeRestaurant => 'Restaurant';

  @override
  String get expenseTypeCafe => 'Café';

  @override
  String get expenseTypeBar => 'Bar';

  @override
  String get expenseTypeFastFood => 'Fastfood';

  @override
  String get expenseTypeSnacks => 'Snacks';

  @override
  String get expenseTypeTaxi => 'Taxi';

  @override
  String get expenseTypeFlight => 'Vlucht';

  @override
  String get expenseTypeTrain => 'Trein';

  @override
  String get expenseTypeBus => 'Bus';

  @override
  String get expenseTypeCarRental => 'Huurauto';

  @override
  String get expenseTypeFerry => 'Veerboot';

  @override
  String get expenseTypePublicTransport => 'Openbaar vervoer';

  @override
  String get expenseTypeButton => 'Soort';

  @override
  String get expenseTypeTitleFood => 'Soort eten';

  @override
  String get expenseTypeTitleTransport => 'Soort vervoer';

  @override
  String get expenseTypeOptional => 'optioneel';

  @override
  String get expenseTypeNoneFood => 'Gewoon eten';

  @override
  String get expenseTypeNoneTransport => 'Gewoon vervoer';

  @override
  String get expenseTypeCustom => 'Eigen soort…';

  @override
  String get expenseTypeCustomHint => 'Jouw soort';

  @override
  String get expenseTypeHotel => 'Hotel';

  @override
  String get expenseTypeHostel => 'Hostel';

  @override
  String get expenseTypeApartment => 'Appartement';

  @override
  String get expenseTypeCamping => 'Camping';

  @override
  String get expenseTypeTitleAccommodation => 'Soort verblijf';

  @override
  String get expenseTypeTitleActivities => 'Soort activiteit';

  @override
  String get expenseTypeTitleShopping => 'Soort aankoop';

  @override
  String get expenseTypeNoneAccommodation => 'Gewoon verblijf';

  @override
  String get expenseTypeNoneActivities => 'Gewoon een activiteit';

  @override
  String get expenseTypeNoneShopping => 'Gewoon winkelen';

  @override
  String memberHistoryPaid(String amount) {
    return 'betaald $amount';
  }

  @override
  String get tripBudgetEnable => 'Stel een budget vast';

  @override
  String get tripBudgetSoloHint => 'Optioneel uitgavendoel voor deze reis.';

  @override
  String get tripBudgetGroupHint => 'Eén gedeeld budget voor de hele groep.';

  @override
  String get tripBudgetAmount => 'Budgetbedrag';

  @override
  String get tripBudgetInvalid => 'Voer een bedrag in van 0,01 tot 999999999,99, met maximaal twee decimalen.';

  @override
  String get tripBudgetTitle => 'Reisbudget';

  @override
  String get tripBudgetGroupTitle => 'Groepsbudget';

  @override
  String get tripBudgetRemaining => 'Resterend';

  @override
  String get tripBudgetOver => 'Boven het budget';

  @override
  String get tripBudgetSpent => 'Uitgegeven';

  @override
  String get tripBudgetLimit => 'Budget';

  @override
  String get travelMapTitle => 'Mijn reiskaart';

  @override
  String get travelMapSubtitle => 'Bezochte plaatsen, speciaal voor jou.';

  @override
  String get travelMapHere => 'Ik ben hier al';

  @override
  String get travelMapAdd => 'Plaats toevoegen';

  @override
  String get travelMapSearch => 'Zoek stad en land';

  @override
  String get travelMapSearchAction => 'Zoeken';

  @override
  String get travelMapSearchHint => 'Bijvoorbeeld: Lissabon, Portugal';

  @override
  String get travelMapEmpty => 'Je volgende herinnering begint hier';

  @override
  String get travelMapEmptyBody => 'Voeg een stad toe die je hebt bezocht, of check in op de plek waar je nu bent.';

  @override
  String get travelMapConfirm => 'Dit bezoek opslaan?';

  @override
  String get travelMapConfirmBody => 'Controleer de stad en de datum voordat je deze op je privékkaart opslaat.';

  @override
  String get travelMapDate => 'Bezoekdatum';

  @override
  String get travelMapSave => 'Opslaan op mijn kaart';

  @override
  String get travelMapCancel => 'Annuleren';

  @override
  String get travelMapClose => 'Sluiten';

  @override
  String get travelMapNoResults => 'Er is geen stad gevonden. Probeer het land aan je zoekopdracht toe te voegen.';

  @override
  String get travelMapLookupError => 'De stad kon niet worden gevonden. Controleer je verbinding of voeg handmatig een plaats toe.';

  @override
  String get travelMapDenied => 'Toegang tot locatie is uitgeschakeld. Je kunt nog steeds handmatig een stad toevoegen.';

  @override
  String get travelMapDisabled => 'Schakel locatiediensten in of voeg handmatig een stad toe.';

  @override
  String get travelMapError => 'Je reiskaart kon niet worden geladen. Probeer het nog eens.';

  @override
  String get travelMapSaveError => 'Het bezoek kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String get travelMapUnavailable => 'De reiskaart heeft een serverupdate nodig.';

  @override
  String get travelMapOffline => 'Offline · opgeslagen plaatsen weergeven';

  @override
  String get travelMapRetry => 'Opnieuw proberen';

  @override
  String get travelMapDelete => 'Bezoek verwijderen';

  @override
  String get travelMapDeleteConfirm => 'Wil je dit bezoek van je privékkaart verwijderen?';

  @override
  String get travelMapFit => 'Alle plaatsen weergeven';

  @override
  String get travelMapSaved => 'Bezoek opgeslagen';

  @override
  String get travelMapLimit => 'Je kaart heeft 1.000 bezoeken bereikt. Verwijder een oud bezoek voordat je een nieuw toevoegt.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries landen',
      one: '$countries land',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities steden',
      one: '$cities stad',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bezoeken',
      one: '$count bezoek',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Bestemmingen (optioneel)';

  @override
  String get travelAddDestination => 'Bestemming toevoegen';

  @override
  String get travelRemoveDestination => 'Bestemming verwijderen';

  @override
  String get travelFromTrip => 'Vanuit een reis';

  @override
  String get travelChooseTrip => 'Kies een reis';

  @override
  String get travelNoTrips => 'Er zijn nog geen reizen beschikbaar. Je kunt handmatig een locatie toevoegen.';

  @override
  String get travelAddToMap => 'Toevoegen aan mijn kaart';

  @override
  String get travelTripConfirm => 'Sla alleen plaatsen op die je daadwerkelijk hebt bezocht. Dit voegt een persoonlijke herinnering toe aan je kaart.';

  @override
  String get travelVisitTitle => 'Titel (optioneel)';

  @override
  String get travelAddPhoto => 'Voeg een foto toe';

  @override
  String get travelChangePhoto => 'Foto wijzigen';

  @override
  String get travelRemovePhoto => 'Foto verwijderen';

  @override
  String get travelPhotoError => 'Deze foto kon niet worden voorbereid. Kies er een andere.';

  @override
  String get travelEditVisit => 'Bezoek bewerken';

  @override
  String get travelOpenTrip => 'Reis starten';

  @override
  String get travelPreviousVisit => 'Vorige bezoek';

  @override
  String get travelNextVisit => 'Volgend bezoek';

  @override
  String get travelDuplicate => 'Dit bezoek staat al op je kaart.';

  @override
  String get liveMapTitle => 'Livekaart';

  @override
  String get liveShareTitle => 'Deel mijn locatie';

  @override
  String get liveShareShort => 'Je reisgenoten zien waar je bent. Stop wanneer je wilt.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zichtbaar voor $count leden van $trip',
      one: 'Zichtbaar voor 1 lid van $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Hoe lang';

  @override
  String liveSharingUntil(String time) {
    return 'Delen tot $time, daarna stopt het vanzelf.';
  }

  @override
  String get liveStart => 'Begin met delen';

  @override
  String get liveStop => 'Deel niet langer';

  @override
  String get liveNotification => 'Je locatie wordt gedeeld met je reis. Open Splyto om het delen te stoppen.';

  @override
  String get livePermissionError => 'Sta locatietoegang toe in de instellingen van je telefoon om je locatie te delen.';

  @override
  String get liveStartError => 'Het delen kon niet worden gestart. Controleer de toegang tot de locatie, de internetverbinding en de datum en tijd van je telefoon.';

  @override
  String get liveStopPending => 'Updates zijn gestopt. We wachten op internetverbinding om je laatste locatie te verwijderen; deze verdwijnt binnen 2 minuten van de kaart als er geen updates plaatsvinden.';

  @override
  String get liveSharing => 'deelt locatie';

  @override
  String get liveUnavailable => 'Deze livekaart is niet beschikbaar. Ga terug naar de reis en vernieuw de pagina.';

  @override
  String get liveMapLoadError => 'De kaart kon niet worden geladen. Controleer je verbinding en open de kaart opnieuw.';

  @override
  String get liveLoadError => 'Locaties konden niet worden vernieuwd. Alleen recente updates worden weergegeven.';

  @override
  String get liveFit => 'Iedereen op de kaart tonen';

  @override
  String get liveEmpty => 'Niemand deelt op dit moment een recente locatie.';

  @override
  String get liveRecent => 'Zojuist bijgewerkt';

  @override
  String get liveLastKnown => 'Laatst bijgewerkt';

  @override
  String get liveAccuracy => 'Nauwkeurigheid';

  @override
  String get liveUntil => 'Delen tot';

  @override
  String get liveOtherSession => 'Gestart in een andere sessie. Je kunt het hier stoppen.';

  @override
  String get liveUpdatesPaused => 'Updates zijn gepauzeerd. Controleer de toegang tot de locatie en de internetverbinding.';

  @override
  String get livePrivateUntilShared => 'Je locatie blijft privé totdat je ervoor kiest deze te delen.';

  @override
  String get activityEventExpenseCreated => 'heeft een uitgave toegevoegd';

  @override
  String get activityEventExpenseUpdated => 'heeft een uitgave bijgewerkt';

  @override
  String get activityEventExpenseDeleted => 'heeft een uitgave verwijderd';

  @override
  String get activityEventExpenseCommentAdded => 'heeft gereageerd op een uitgave';

  @override
  String get activityEventTripCreated => 'heeft de reis aangemaakt';

  @override
  String get activityEventTripUpdated => 'heeft de reisgegevens bijgewerkt';

  @override
  String get activityEventTripRenamed => 'heeft de reis hernoemd';

  @override
  String get activityEventTripCurrencyChanged => 'heeft de reisvaluta gewijzigd';

  @override
  String get activityEventTripPhotoChanged => 'heeft de reisfoto gewijzigd';

  @override
  String get activityEventTripBudgetChanged => 'heeft het reisbudget gewijzigd';

  @override
  String get activityEventTripDestinationsChanged => 'heeft de reisbestemmingen gewijzigd';

  @override
  String get activityEventTripMembersAdded => 'heeft deelnemers toegevoegd';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'heeft uitnodigingen verzonden: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'heeft zich bij de reis aangesloten';

  @override
  String get activityEventTripInvitationDeclined => 'heeft de reisuitnodiging afgewezen';

  @override
  String get activityEventTripInvitationRevoked => 'heeft een reisuitnodiging geannuleerd';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'heeft $name uit de reis verwijderd';
  }

  @override
  String get activityEventTripMemberLeft => 'heeft de reis verlaten';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'heeft de rol van $name gewijzigd in $role';
  }

  @override
  String get activityEventTripMemberReady => 'heeft aangegeven klaar te zijn om af te rekenen';

  @override
  String get activityEventTripMemberNotReady => 'heeft aangegeven nog niet klaar te zijn';

  @override
  String get activityEventTripAllMembersReady => 'Alle deelnemers zijn klaar om af te rekenen';

  @override
  String get activityEventTripFinished => 'heeft de reis voltooid';

  @override
  String get activityEventTripSettled => 'Alle overschrijvingen zijn bevestigd, de reis is afgerekend';

  @override
  String get activityEventSettlementMarkedSent => 'heeft een overschrijving gemarkeerd als verzonden';

  @override
  String get activityEventSettlementConfirmed => 'heeft een overschrijving bevestigd';

  @override
  String get activityEventSettlementSentCancelled => 'heeft de status ‘verzonden’ geannuleerd';

  @override
  String get activityEventSettlementNotReceived => 'heeft een overschrijving gemarkeerd als niet ontvangen';

  @override
  String get activityEventSettlementReminderSent => 'heeft een betalingsherinnering verzonden';

  @override
  String get activityEventPaymentMarkedSent => 'heeft een betaling geregistreerd';

  @override
  String get activityEventPaymentRequested => 'heeft een betaling aangevraagd';

  @override
  String get activityEventPaymentRequestMarkedSent => 'heeft een aangevraagde betaling gemarkeerd als verzonden';

  @override
  String get activityEventPaymentRequestCancelled => 'heeft een betalingsverzoek geannuleerd';

  @override
  String get activityEventPaymentRequestDeclined => 'heeft een betalingsverzoek afgewezen';

  @override
  String get activityEventPaymentConfirmed => 'heeft een betaling bevestigd';

  @override
  String get activityEventPaymentCancelled => 'heeft een betalingsrecord geannuleerd';

  @override
  String get activityEventPaymentNotReceived => 'heeft een betaling gemarkeerd als niet ontvangen';

  @override
  String get activityEventUnknown => 'heeft een wijziging aangebracht';

  @override
  String get activityRoleAdmin => 'Beheerder';

  @override
  String get accountDeleteTitle => 'Account verwijderen';

  @override
  String get accountDeleteIntro => 'Bevestig de verwijdering via e-mail. Na bevestiging kan dit niet ongedaan worden gemaakt.';

  @override
  String get accountDeleteReasonsHint => 'Reden (optioneel)';

  @override
  String get accountDeleteReasonNotUsing => 'Ik heb Splyto niet langer nodig voor mijn reizen';

  @override
  String get accountDeleteReasonAnotherWay => 'Ik beheer gedeelde uitgaven op een andere manier';

  @override
  String get accountDeleteReasonComplicated => 'Het kost te veel moeite om dingen voor elkaar te krijgen';

  @override
  String get accountDeleteReasonTechnical => 'Ik ben bugs of technische problemen tegengekomen';

  @override
  String get accountDeleteReasonPrivacy => 'Ik wil mijn accountgegevens liever verwijderen';

  @override
  String get accountDeleteReasonOther => 'Ik stop om een andere reden';

  @override
  String get accountDeletePasswordHint => 'Voer je huidige Splyto-wachtwoord in om de bevestigingsmail aan te vragen. Je account is nog steeds actief.';

  @override
  String get accountDeleteInboxTitle => 'Nog één laatste stap in je inbox';

  @override
  String accountDeleteSentBody(String email) {
    return 'Bevestigingslink verzonden naar $email.';
  }

  @override
  String get accountDeleteSentHint => 'Je account blijft actief totdat je de verwijdering bevestigt.';

  @override
  String get accountDeleteSending => 'Bevestigingsmail versturen';

  @override
  String get tripReportTitle => 'Reisrapport';

  @override
  String get tripReportDetailedTitle => 'Gedetailleerd reisrapport';

  @override
  String get tripReportDates => 'Data';

  @override
  String get tripReportDestinations => 'Bestemmingen';

  @override
  String get tripReportTotalSpent => 'Totaal uitgegeven';

  @override
  String get tripReportExpenses => 'Uitgaven';

  @override
  String get tripReportYouPaid => 'Jij betaalde';

  @override
  String get tripReportYourShare => 'Jouw deel';

  @override
  String get tripReportYourBalance => 'Jouw saldo';

  @override
  String get tripReportYourSettlements => 'Jouw afrekeningen';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Jij betaalt $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 betaalt jou';
  }

  @override
  String get tripReportStatus => 'Status';

  @override
  String get tripReportStatusPending => 'Open';

  @override
  String get tripReportStatusSent => 'Verzonden';

  @override
  String get tripReportStatusConfirmed => 'Bevestigd';

  @override
  String get tripReportNoSettlements => 'Je hoeft niets af te rekenen.';

  @override
  String get tripReportByCategory => 'Uitgaven per categorie';

  @override
  String get tripReportCategory => 'Categorie';

  @override
  String get tripReportAmount => 'Bedrag';

  @override
  String get tripReportMembers => 'Leden';

  @override
  String get tripReportMember => 'Lid';

  @override
  String get tripReportPaid => 'Betaald';

  @override
  String get tripReportShare => 'Deel';

  @override
  String get tripReportBalance => 'Saldo';

  @override
  String get tripReportAllExpenses => 'Alle uitgaven';

  @override
  String get tripReportDate => 'Datum';

  @override
  String get tripReportDescription => 'Omschrijving';

  @override
  String get tripReportPaidBy => 'Betaald door';

  @override
  String get tripReportOriginalAmount => 'Oorspronkelijk bedrag';

  @override
  String get tripReportCurrency => 'Valuta';

  @override
  String get tripReportRate => 'Koers';

  @override
  String get tripReportPayments => 'Betalingen';

  @override
  String get tripReportFrom => 'Van';

  @override
  String get tripReportTo => 'Aan';

  @override
  String get tripReportFooter => 'Gemaakt met Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Je reisrapport: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Je reisrapport staat klaar';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Hallo $arg1,';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return '$arg1 is afgerond. Je rapport zit als pdf in de bijlage.';
  }

  @override
  String get tripReportEmailOptOut => 'Je kunt deze e-mails uitzetten in Profiel, onder Meldingen.';

  @override
  String get tripReportEmailSetting => 'Reisrapport per e-mail';

  @override
  String get tripReportEmailSettingSubtitle => 'Ontvang een pdf-overzicht als een reis is afgerond.';

  @override
  String get tripExportAction => 'Reisdetails exporteren';

  @override
  String get tripExportPdf => 'Gedetailleerde pdf';

  @override
  String get tripExportCsv => 'Spreadsheet (CSV)';

  @override
  String get tripExportFailed => 'De export kon niet worden gemaakt. Probeer het opnieuw.';

  @override
  String get yearSummaryTitle => 'Jouw reisjaar';

  @override
  String get yearSummarySubtitle => 'Je reizen, plekken en uitgaven van het jaar.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'Geen afgeronde reizen in $arg1.';
  }

  @override
  String get yearSummaryLoadFailed => 'Je reisjaar kon niet worden geladen.';

  @override
  String get yearSummarySpending => 'Jouw uitgaven';

  @override
  String get yearSummaryBiggestTrip => 'Grootste reis';

  @override
  String get yearSummaryTopCategory => 'Topcategorie';

  @override
  String get yearSummaryTopCompanion => 'De meeste reizen met';

  @override
  String get yearSummaryPartial => 'Sommige bedragen ontbreken omdat er geen wisselkoers beschikbaar was.';

  @override
  String get yearSummaryShareFailed => 'De afbeelding kon niet worden gedeeld.';

  @override
  String get yearSummaryRetry => 'Opnieuw proberen';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Jouw $year op reis';
  }

  @override
  String get yearSummaryBannerHide => 'Verbergen';

  @override
  String get yearSummaryBannerHidden => 'Verborgen. Je kunt het nog steeds openen via Profiel.';

  @override
  String get yearSummaryExpensesAdded => 'Toegevoegde uitgaven';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'reizen',
      one: 'reis',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dagen',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'landen',
      one: 'land',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'steden',
      one: 'stad',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Gelukkig nieuwjaar $year';
  }

  @override
  String get yearSummaryShareAction => 'Deel mijn jaar';

  @override
  String get notificationCommentAddedTitle => 'Nieuwe reactie op je uitgave';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name reageerde op \"$note\".';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name reageerde op je uitgave.';
  }

  @override
  String get profilePushCommentsTitle => 'Reacties en vermeldingen';

  @override
  String get profilePushCommentsSubtitle => 'Nieuwe reacties op je uitgaven en vermeldingen van jou';

  @override
  String get profilePushTripInvitesTitle => 'Reisuitnodigingen en leden';

  @override
  String get profilePushTripInvitesSubtitle => 'Uitnodigingen en mensen die zich bij een reis aansluiten of die verlaten';

  @override
  String get profilePushTripStatusTitle => 'Reisstatus';

  @override
  String get profilePushTripStatusSubtitle => 'Reis afgerond en klaar om te verrekenen';

  @override
  String get profilePushPaymentRequestsTitle => 'Betaalverzoeken';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Ontvangen, geweigerde of geannuleerde verzoeken';

  @override
  String get profilePushPaymentsTitle => 'Betalingen';

  @override
  String get profilePushPaymentsSubtitle => 'Betalingen gemarkeerd als verzonden, bevestigd of niet ontvangen';

  @override
  String get profilePushRemindersTitle => 'Herinneringen';

  @override
  String get profilePushRemindersSubtitle => 'Herinneringen aan openstaande betalingen';

  @override
  String get notificationLiveLocationTitle => 'Live locatie gedeeld';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name deelt nu de live locatie in \"$trip\".';
  }

  @override
  String get profilePushLocationTitle => 'Live locatie';

  @override
  String get profilePushLocationSubtitle => 'Als iemand in je reis zijn locatie begint te delen';

  @override
  String get expenseSplitMethodTitle => 'Verdeelmethode';

  @override
  String get expenseSplitExactHint => 'Vul in wat iedereen betaalt';

  @override
  String get expenseSplitPercentHint => 'Iedereen betaalt een percentage';

  @override
  String get expenseSplitSharesHint => 'Verdeel in delen, bijv. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'Gelijk verdeeld, met een plus of min per persoon';

  @override
  String get expenseSplitItemsHint => 'Iedereen betaalt zijn eigen items';

  @override
  String get tripsSearchFriends => 'Vrienden zoeken';

  @override
  String get expenseSplitEvenly => 'Gelijk verdelen';

  @override
  String expensePaidByName(Object name) {
    return '$name betaalde';
  }

  @override
  String get workspaceChooseCategory => 'Kies categorie';

  @override
  String get workspaceExpenseFilters => 'Uitgavenfilters';

  @override
  String get workspaceClearFilters => 'Filters wissen';

  @override
  String get workspaceFiltersLoadedHint => 'De filters gelden voor geladen uitgaven. Laad meer om oudere uitgaven mee te nemen.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Wijzig of wis de filters om alle geladen uitgaven te zien.';

  @override
  String get receiptAiFillAction => 'Invullen vanaf bon';

  @override
  String get receiptAiReading => 'Bon wordt gelezen…';

  @override
  String get receiptAiFailed => 'De bon kon niet worden gelezen. Je kunt de items zelf invoeren.';

  @override
  String get receiptAiNotReceipt => 'Deze foto lijkt geen bon.';

  @override
  String get receiptAiNoItems => 'Geen items gevonden op de bon.';

  @override
  String get receiptAiTotalsMismatch => 'De totalen kloppen niet, controleer de items.';

  @override
  String get receiptAiCheckItems => 'Sommige regels waren moeilijk leesbaar, controleer ze.';

  @override
  String get receiptAiNoticeTitle => 'Bon lezen met AI?';

  @override
  String get expenseItemsAddFirst => 'Voeg eerst items toe en kies dan wie wat had.';

  @override
  String get quickSplitFromAction => 'Uit een snelle verdeling';

  @override
  String get quickSplitFromTitle => 'Snelle verdeling toevoegen';

  @override
  String get quickSplitNoneLoaded => 'Je snelle verdelingen konden niet worden geladen. Probeer het opnieuw.';

  @override
  String get quickSplitUnfitOnlyYou => 'Alleen jij zit erin';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return '$name heeft geen SPLYTO-account';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name zit niet in deze reis';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name en $count anderen zitten niet in deze reis',
      one: '$name en 1 ander zitten niet in deze reis',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Kan niet aan deze reis worden toegevoegd';

  @override
  String get expenseSplitAmountFirst => 'Vul eerst het bedrag in of kies ‘Items’.';

  @override
  String get tripExportPdfAfterFinish => 'Exporteren naar PDF is beschikbaar nadat je de reis hebt afgerond.';

  @override
  String get yearSummarySeasonNotice => 'Je overzicht van het voorgaande jaar is beschikbaar van 1 januari tot en met 31 maart.';

  @override
  String get expenseItemsClearAll => 'Alle items verwijderen';

  @override
  String get receiptRetakePhoto => 'Opnieuw nemen';

  @override
  String get expenseSplitPersonal => 'Persoonlijk';

  @override
  String get expenseSplitPersonalHint => 'Alleen voor wie betaalt. Niet in het reistotaal of de schulden.';

  @override
  String get expenseFilterOnlyPersonal => 'Alleen persoonlijke';

  @override
  String get expensePersonalLabel => 'Persoonlijke uitgave';

  @override
  String get expenseLockedPersonal => 'Persoonlijke uitgave';

  @override
  String get expensePersonalNoDebts => 'Heeft geen invloed op schulden';

  @override
  String get expenseLockedExplain => 'Alleen wie hem heeft toegevoegd, kan hem openen.';

  @override
  String get expensePersonalDetailsNote => 'Persoonlijk: niet in het reistotaal of de schulden. Anderen zien alleen het bedrag.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Persoonlijk $personal · Totaal uitgegeven $total';
  }

  @override
  String get analyticsNoType => 'Geen type';

  @override
  String get memberStillToSettle => 'Nog te verrekenen';

  @override
  String get memberSettlePaysYou => 'Betaalt jou';

  @override
  String memberSettlePaysName(String name) {
    return 'Betaalt $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Krijgt van jou';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Krijgt van $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'heeft $name toegevoegd (zonder app)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'heeft iemand zonder app toegevoegd';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'heeft $previous hernoemd naar $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'heeft iemand zonder app hernoemd';

  @override
  String activityChangedParts(String parts) {
    return 'gewijzigd: $parts';
  }

  @override
  String get activityChangePayer => 'betaler';

  @override
  String get activityChangeCategory => 'categorie';

  @override
  String get activityChangeNote => 'notitie';

  @override
  String get activityChangeDate => 'datum';

  @override
  String get activityChangeSplit => 'verdeling';

  @override
  String get activityChangeReceipt => 'bon';
}
