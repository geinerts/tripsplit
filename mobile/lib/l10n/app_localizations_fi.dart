// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get homeFirstTrip => 'Ensimmäinen matkasi';

  @override
  String get homeYourShareAllTrips => 'Oma osuutesi kaikista matkoista';

  @override
  String get homeAllTime => 'Koko ajalta';

  @override
  String get homeShareByCurrencyTitle => 'Osuutesi valuutoittain';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Muunnettu valuuttaan $currency kunkin kulun kurssilla';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matkaa',
      one: '1 matka',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Yhteensä';

  @override
  String get homeSolo => 'Yksin';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count henkilöä',
      one: '$count henkilö',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Matkan toiminnot: $name';
  }

  @override
  String get homeNoActiveTrips => 'Ei aktiivisia matkoja';

  @override
  String get homeNoArchivedTrips => 'Ei arkistoituja matkoja';

  @override
  String get homeLoadingTrips => 'Matkojen lataaminen';

  @override
  String get homeLoadErrorTitle => 'Matkojasi ei voitu ladata';

  @override
  String get homeLoadErrorBody => 'Yritä uudelleen hetken kuluttua.';

  @override
  String get homeOfflineTitle => 'Olet offline-tilassa';

  @override
  String get homeOfflineNoData => 'Matkojasi ei ole vielä saatavilla tällä laitteella.';

  @override
  String get homeOfflineCached => 'Offline-tilassa. Tallennettujen matkojen näyttäminen.';

  @override
  String get homeRefreshError => 'Päivitystä ei voitu suorittaa. Näytetään aiemmin ladatut matkat.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Jaa tallennetut maksutietoni henkilölle $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Vain niin kauan kuin tämä pyyntö odottaa maksua. Pyynnön peruuttaminen lopettaa käyttöoikeuden.';

  @override
  String get paymentDetailsUnavailable => 'Maksutietoja ei ole saatavilla. Yhdistä internetiin ja tarkista, onko pyyntö edelleen avoinna.';

  @override
  String get paymentDetailsRetry => 'Yritä uudelleen';

  @override
  String get tripModeSolo => 'Vain minä';

  @override
  String get tripModeGroup => 'Muiden kanssa';

  @override
  String get premiumFree => 'Ilmainen';

  @override
  String get premiumStatusUnavailable => 'Suunnitelman tila ei saatavilla';

  @override
  String premiumGrantedUntil(String date) {
    return 'Premium-oikeudet myönnetty päivään $date asti';
  }

  @override
  String get premiumBillingNotActive => 'Ei aktiivista tilausta';

  @override
  String get premiumRefreshStatus => 'Päivitä suunnitelman tila';

  @override
  String get activeStatus => 'Aktiivinen';

  @override
  String get activeTrips => 'Aktiiviset matkat';

  @override
  String get addAction => 'Lisää';

  @override
  String get addExpenseTitle => 'Lisää kulu';

  @override
  String get addExpensesAction => 'Lisää kuluja';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lähetettyä kutsua',
      one: '$count lähetetty kutsu',
    );
    return '$_temp0.';
  }

  @override
  String get tripInvitationDeclined => 'Matkakutsu hylätty.';

  @override
  String get tripInviteAction => 'Kutsu';

  @override
  String get tripInvitationsPending => 'Odotan vastausta';

  @override
  String get tripInvitationsRetry => 'Kutsuja ei ole saatavilla. Yritä uudelleen';

  @override
  String get tripInvitationRevoke => 'Peruuta kutsu';

  @override
  String get tripInvitationRevokeFailed => 'Kutsua ei voitu peruuttaa. Yritä uudelleen.';

  @override
  String get tripInvitationBody => 'Sinut on kutsuttu matkalle. Avaa kutsu vastataksesi siihen.';

  @override
  String get allFilter => 'Kaikki';

  @override
  String get allTrips => 'Kaikki matkat';

  @override
  String get amountLabel => 'Summa';

  @override
  String get amountMustBeGreaterThanZero => 'Summan on oltava suurempi kuin 0.';

  @override
  String get appearance => 'Ulkoasu';

  @override
  String get archivedStatus => 'Arkistoitu';

  @override
  String get authSubtitleLogin => 'Jaa matkakulut ystävien kanssa';

  @override
  String get authSubtitleRegister => 'Luo tili ja aloita matkojen jakaminen';

  @override
  String get cancelAction => 'Peruuta';

  @override
  String get chooseReceiptFile => 'Valitse kuittitiedosto';

  @override
  String get completeAccountSetupDescription => 'Määritä sähköpostiosoitteesi ja salasanasi tilisi luomiseksi.';

  @override
  String get completeAccountSetupTitle => 'Tilin perustaminen valmis';

  @override
  String get confirmReceivedAction => 'Vahvista vastaanotto';

  @override
  String get confirmedAllSettlementsArchived => 'Kaikki maksut vahvistettu. Matka arkistoitu.';

  @override
  String get confirmedAsReceived => 'Vahvistettu vastaanotetuksi.';

  @override
  String get couldNotOpenReceiptLink => 'Kuitin linkkiä ei voitu avata.';

  @override
  String get createAction => 'Luo';

  @override
  String get createNewTripTitle => 'Luo uusi matka';

  @override
  String get createTripAction => 'Luo matka';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date -  Luonut $creator';
  }

  @override
  String get currentReceiptAttached => 'Liitteenä on nykyinen kuitti.';

  @override
  String get dateLabel => 'Päivämäärä';

  @override
  String get dateMustMatchFormat => 'Päivämäärän on oltava muodossa YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Päivämäärä tuntematon';

  @override
  String get deleteAction => 'Poista';

  @override
  String get deleteExpenseConfirmQuestion => 'Poistetaanko tämä kulu?';

  @override
  String get deleteExpenseTitle => 'Poista kulu';

  @override
  String get editExpenseConfirmTitle => 'Tallennetaanko kulujen muutokset?';

  @override
  String get editExpenseConfirmText => 'Tämä päivittää kaikkien matkan osallistujien saldot.';

  @override
  String get doneStatus => 'Valmis';

  @override
  String get editAction => 'Muokkaa';

  @override
  String get editExpenseTitle => 'Muokkaa kuluja';

  @override
  String get emailAddressLabel => 'Sähköpostiosoite';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'Sähköposti';

  @override
  String get emailRequired => 'Sähköpostiosoite on pakollinen.';

  @override
  String get enterValidExactAmounts => 'Syötä kaikkien osallistujien osalta voimassa olevat ja tarkat summat.';

  @override
  String get enterValidPercentages => 'Syötä kelvolliset prosenttiosuudet kaikille osallistujille.';

  @override
  String get equalSplitLabel => 'Jaa tasan';

  @override
  String get exactAmountsLabel => 'Tarkat summat';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'Tarkka jakosumman on oltava yhteensä $amount.';
  }

  @override
  String get expenseAdded => 'Kulu lisätty.';

  @override
  String get expenseDeleted => 'Kulu poistettu.';

  @override
  String get expenseCommentsTitle => 'Kommentit';

  @override
  String get expenseNoComments => 'Ei vielä kommentteja.';

  @override
  String get expenseAddCommentHint => 'Lisää kommentti...';

  @override
  String get expenseCommentSend => 'Lähetä';

  @override
  String get expenseMentionNoMatches => 'Ei vastaavia jäseniä';

  @override
  String get expenseMentionMembersLabel => 'Mainittavat matkan jäsenet';

  @override
  String get expenseDeleteCommentTitle => 'Poista kommentti?';

  @override
  String get expenseUpdated => 'Kulut päivitetty.';

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kulua',
      one: '$count kulu',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Kulut';

  @override
  String get failedToCreateTrip => 'Matkan luominen epäonnistui.';

  @override
  String get finishSoloTripConfirmationText => 'Haluatko lopettaa tämän matkan ja siirtää sen arkistoosi? Kulusi pysyvät näkyvissä.';

  @override
  String get soloTripArchived => 'Matka on päättynyt ja arkistoitu.';

  @override
  String get finishTripSyncPending => 'Synkronoi odottavat muutokset ennen tämän matkan päättymistä.';

  @override
  String get finishTripAction => 'Lopeta matka';

  @override
  String get finishTripConfirmationText => 'Lopetetaanko tämä matka ja aloitetaanko maksujen selvitys?';

  @override
  String get finishTripStartSettlementsAction => 'Lopeta ja aloita tilitykset';

  @override
  String get finishTripTitle => 'Lopeta matka';

  @override
  String get forgotPassword => 'Unohditko salasanasi?';

  @override
  String get profileSetPassword => 'Aseta salasana';

  @override
  String get profileManagePassword => 'Aseta tai vaihda salasana';

  @override
  String get profilePasswordByEmail => 'Aseta salasana sähköpostitse';

  @override
  String get passwordEmailBackToProfile => 'Takaisin profiiliin';

  @override
  String get forgotPasswordSuccessMessage => 'Jos tällä sähköpostiosoitteella on tili, olemme lähettäneet salasanan nollauslinkin.';

  @override
  String get passwordResetSentTitle => 'Tarkista saapuneet';

  @override
  String get passwordResetSentHint => 'Linkki on voimassa 1 tunnin. Jos et näe viestiä, tarkista roskapostikansio.';

  @override
  String get forgotPasswordTitle => 'Nollaa salasana';

  @override
  String get generateTurnAction => 'Arvo seuraava henkilö';

  @override
  String get hasAccountQuestion => 'Onko sinulla jo tili?';

  @override
  String get iSentAction => 'Lähetin';

  @override
  String get invalidEmailFormat => 'Sähköpostiosoitteen muoto on virheellinen.';

  @override
  String get languageAction => 'Kieli';

  @override
  String get languageEnglish => 'Englanti';

  @override
  String get languageSystem => 'Järjestelmä';

  @override
  String get languageSystemSubtitle => 'Käytä laitteen kieltä';

  @override
  String get logInButton => 'Kirjaudu sisään';

  @override
  String get logOutButton => 'Kirjaudu ulos';

  @override
  String get logoutFromDeviceQuestion => 'Kirjaudutko ulos tästä laitteesta?';

  @override
  String get logoutRevocationUnconfirmed => 'Kirjautuminen tältä laitteelta on päättynyt. Palvelimen istunnon peruuttamista ei voitu vahvistaa.';

  @override
  String get markedAsSent => 'Merkitty lähetetyksi.';

  @override
  String get markSettlementSentConfirmTitle => 'Merkitäänkö siirto lähetetyksi?';

  @override
  String get markSettlementSentConfirmText => 'Käytä tätä vasta, kun olet tosiasiallisesti lähettänyt maksun. Vastaanottajaa pyydetään vahvistamaan se.';

  @override
  String get settlementCancelSentAction => 'Merkitse lähettämättömäksi';

  @override
  String get settlementCancelSentConfirmTitle => 'Peruuta lähetetty tila?';

  @override
  String get settlementCancelSentConfirmText => 'Tämä siirtää siirron takaisin odottavaan tilaan ja ilmoittaa asiasta vastaanottajalle.';

  @override
  String get settlementSentCancelled => 'Siirto palautettiin odottavaan tilaan.';

  @override
  String get settlementNotReceivedAction => 'En ole saanut tätä';

  @override
  String get settlementNotReceivedConfirmTitle => 'Ilmoitetaanko puuttuvasta maksusta?';

  @override
  String get settlementNotReceivedConfirmText => 'Tämä siirtää siirron takaisin odottavaan tilaan ja ilmoittaa asiasta maksajalle.';

  @override
  String get settlementMarkedNotReceived => 'Merkitty vastaanottamattomaksi.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Onko vastaanotto vahvistettu?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Vahvista vasta, kun rahat näkyvät tililläsi. Tämä toiminto saattaa saattaa maksun loppuun.';

  @override
  String get membersLabel => 'Jäsenet';

  @override
  String moreCount(Object count) {
    return '+ $count lisää';
  }

  @override
  String get fullNameHint => 'Matti Virtanen';

  @override
  String get fullNameLabel => 'Koko nimi';

  @override
  String get fullNameValidation => 'Syötä etu- ja sukunimi (vähintään 2 merkkiä kumpikin).';

  @override
  String get navActivities => 'Tilastot';

  @override
  String get navBalances => 'Saldot';

  @override
  String get navExpenses => 'Kulut';

  @override
  String get navFriends => 'Ystävät';

  @override
  String get navHome => 'Koti';

  @override
  String get navProfile => 'Profiili';

  @override
  String get newPasswordLabel => 'Uusi salasana';

  @override
  String get noAccountQuestion => 'Eikö sinulla ole vielä tiliä?';

  @override
  String get noBalancesYet => 'Saldoja ei ole vielä.';

  @override
  String get noChangesToSave => 'Ei muutoksia tallennettavaksi.';

  @override
  String get noExpensesYet => 'Kuluja ei ole vielä.';

  @override
  String get noInternetDeleteQueued => 'Ei internetiä. Poista jonosta.';

  @override
  String get noInternetExpenseQueued => 'Ei internetiä. Kulu jonossa.';

  @override
  String get noInternetUpdateQueued => 'Ei internet-yhteyttä. Päivitys jonossa.';

  @override
  String get noNewMembersAdded => 'Nämä henkilöt ovat jo jäseniä tai heillä on odottavia kutsuja.';

  @override
  String get notificationsToday => 'Tänään';

  @override
  String get notificationsEmptyBody => 'Täältä näkyvät päivitykset matkoista, kuluista ja ystävistä.';

  @override
  String get notificationsCached => 'Offline — tallennettujen ilmoitusten näyttäminen.';

  @override
  String get notificationsRefreshFailed => 'Päivitystä ei voitu suorittaa. Näytetään aiemmin ladatut ilmoitukset.';

  @override
  String get notificationsJustNow => 'Juuri nyt';

  @override
  String notificationsMinutesAgo(int count) {
    return '$count min sitten';
  }

  @override
  String notificationsHoursAgo(int count) {
    return '$count h sitten';
  }

  @override
  String get notificationsUnread => 'Lukematon';

  @override
  String get noNotificationsYet => 'Ilmoituksia ei ole vielä.';

  @override
  String get noPicksYet => 'Ei valintoja vielä.';

  @override
  String get noSettlements => 'Ei velkojen tasauksia';

  @override
  String get noTripDataLoaded => 'Matkan tietoja ei ole ladattu.';

  @override
  String get notSetValue => 'Ei määritetty';

  @override
  String get noteHint => 'Illallinen, taksi, liput...';

  @override
  String get noteLabel => 'Huomautus';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'Muistiinpanon pituus saa olla enintään $max merkkiä.';
  }

  @override
  String get notificationFallbackTitle => 'Ilmoitus';

  @override
  String get notificationsTitle => 'Ilmoitukset';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name lisäsi kulun';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name lähetti sinulle $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name haluaa olla kaverisi';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name on nyt kaverisi';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name mainitsi sinut';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name kommentoi';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Kutsu matkaan $trip';
  }

  @override
  String get notificationAnswerReceived => 'Vastaanotettu';

  @override
  String get notificationAnswerNotReceived => 'Ei vastaanotettu';

  @override
  String get notificationAnswerAccepted => 'Hyväksytty';

  @override
  String get notificationAnswerDeclined => 'Hylätty';

  @override
  String get notificationFriendInviteTitle => 'Kaveripyyntö';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name on lähettänyt sinulle ystäväkutsun.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Olet saanut ystäväkutsun.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Kutsu hyväksytty';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name on hyväksynyt ystäväkutsusi.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Ystäväsi kutsu on hyväksytty.';

  @override
  String get notificationTripAddedTitle => 'Lisätty matkaan';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name lisäsi sinut matkalle ”$trip”.';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Sinut on lisätty matkalle ”$trip”.';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Sinut on lisätty matkalle.';

  @override
  String get notificationExpenseAddedTitle => 'Uusi kulu lisätty';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name lisäsi $amount:n suuruisen kulun matkaan ”$trip”.';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name lisäsi kulun, jonka summa on $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'Uusi kulu on lisätty.';

  @override
  String get notificationCommentMentionTitle => 'Sinut mainittiin kommentissa';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name mainitsi sinut kommentissa kuluun ”$note”.';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name mainitsi sinut kommentissa.';
  }

  @override
  String get notificationTripFinishedTitle => 'Matka päättynyt';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name on suorittanut matkan ”$trip”. Maksut ovat valmiina.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name on suorittanut matkan ”$trip”. Matka on arkistoitu.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '”$trip” on valmis.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Matkan tila on päivitetty.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Jäsen merkitty valmiiksi';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name on valmis osallistumaan matkaan ”$trip”.';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Jäsen on valmis osallistumaan matkaan ”$trip”.';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Jäsen on valmis suorittamaan maksun.';

  @override
  String get notificationTripReadyToSettleTitle => 'Kaikki jäsenet ovat valmiina';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Kaikki jäsenet on merkitty valmiiksi matkassa ”$trip”. Voit aloittaa maksujen selvityksen.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Kaikki jäsenet ovat valmiina. Voit aloittaa maksujen käsittelyn.';

  @override
  String get notificationSettlementReminderTitle => 'Maksumuistutus';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor muistutti $target:ta merkitsemään $amount lähetetyksi.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor muistutti $target:ta vahvistamaan $amount:n vastaanottamisen.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Olet saanut maksumuistutuksen.';

  @override
  String get notificationPaymentReminderTitle => 'Maksumuistutus';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Muistutus: merkitse $amount lähetetyksi kohteeseen $target kohdassa ”$trip”.';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Muistutus: merkitse maksu lähetetyksi.';

  @override
  String get notificationConfirmationReminderTitle => 'Vahvistusmuistutus';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Muistutus: vahvista, että olet vastaanottanut $amount summan $payer:ltä matkan ”$trip” yhteydessä.';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Muistutus: vahvista maksun vastaanottaminen.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Matka alkaa huomenna';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '”$trip” alkaa huomenna.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Matkasi alkaa huomenna.';

  @override
  String get notificationQuickSplitAddedTitle => 'Pikajako';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name lisäsi sinut pikajakoon: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name lisäsi sinut pikajakoon ($amount)';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Sinut lisättiin pikajakoon.';

  @override
  String get notificationSettlementSentTitle => 'Tilisiirto merkitty lähetetyksi';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name merkitsi $amount:n sinulle lähetetyksi.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Siirto merkittiin lähetetyksi.';

  @override
  String get notificationSettlementConfirmedTitle => 'Tilisiirto vahvistettu';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name on vahvistanut vastaanottaneensa sinulta $amount.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'Siirto on vahvistettu.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odottavaa muutosta',
      one: '$count odottava muutos',
    );
    return 'Offline-jono: $_temp0';
  }

  @override
  String get syncAllSynced => 'Kaikki synkronoitu';

  @override
  String syncChangesWaiting(Object count) {
    return '$count odottaa synkronointia';
  }

  @override
  String get offlineQueueStatus => 'Offline-jono';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get onlineStatus => 'Verkossa';

  @override
  String get onlyCreatorCanFinishTrip => 'Vain matkan luoja voi päättää matkan.';

  @override
  String get openLabel => 'Avaa';

  @override
  String get openReceiptAction => 'Avaa kuitti';

  @override
  String get paidByLabel => 'Maksaja';

  @override
  String get paidLabel => 'Maksettu';

  @override
  String get passwordLabel => 'Salasana';

  @override
  String get passwordComplexityValidation => 'Salasanan on sisällettävä 1 iso kirjain, 1 numero ja 1 erikoismerkki.';

  @override
  String get passwordMinLength => 'Salasanan on oltava vähintään 8 merkkiä pitkä.';

  @override
  String get passwordMinLengthShort => 'Salasanan on oltava vähintään 6 merkkiä pitkä.';

  @override
  String get passwordsDoNotMatch => 'Salasanat eivät täsmää.';

  @override
  String payerName(Object name) {
    return '$name (maksaja)';
  }

  @override
  String get percentLabel => 'Prosentti';

  @override
  String get percentagesLabel => 'Prosenttiosuudet';

  @override
  String get pickAtLeastOneParticipant => 'Valitse vähintään yksi osallistuja.';

  @override
  String get pickMembersGenerateTurn => 'Valitse osallistujat ja arvo seuraava henkilö.';

  @override
  String pickedCycleCompleted(Object name) {
    return '$name valittu. Sykli valmis.';
  }

  @override
  String pickedUser(Object name) {
    return '$name valittu.';
  }

  @override
  String get profileRefreshCachedData => 'Profiilia ei voitu päivittää. Näytetään välimuistissa olevia tietoja.';

  @override
  String get profileTitle => 'Profiili';

  @override
  String get profileUpdated => 'Profiili päivitetty.';

  @override
  String get takePhotoAction => 'Ota kuva';

  @override
  String get chooseFromLibraryAction => 'Valitse kirjastosta';

  @override
  String get removeAvatarAction => 'Poista avatar';

  @override
  String get avatarUpdatedMessage => 'Avatar päivitetty.';

  @override
  String get avatarRemovedMessage => 'Avatar poistettu.';

  @override
  String get avatarFileTooLarge => 'Avatar-tiedosto on liian suuri (enintään 5 Mt).';

  @override
  String get avatarPickFailed => 'Avatar-kuvaa ei voitu ladata.';

  @override
  String get queueAddExpense => 'Lisää kulu';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'Jonossa: lisää kulu $amount';
  }

  @override
  String get queueDeleteExpense => 'Poista kulu';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'Jonossa: poista kulu #$id';
  }

  @override
  String get queuePendingStatus => 'Jono odottaa';

  @override
  String get queueUpdateExpense => 'Päivitä kulut';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'Jonossa: päivitä kulu #$id';
  }

  @override
  String get queuedChange => 'Jonossa oleva muutos';

  @override
  String queuedChangesTitle(Object count) {
    return 'Jonossa olevat muutokset ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Sykli $cycleNo, piirrä $drawNo – jäljellä $remaining';
  }

  @override
  String get receiptFallbackName => 'kuitti';

  @override
  String get receiptLinkInvalid => 'Kuitilinkki on virheellinen.';

  @override
  String get recentPicksTitle => 'Viimeisimmät arvonnat';

  @override
  String get repeatNewPasswordLabel => 'Toista uusi salasana';

  @override
  String get repeatPasswordLabel => 'Toista salasana';

  @override
  String get requestFailedTryAgain => 'Pyyntö epäonnistui. Yritä uudelleen.';

  @override
  String get retryAction => 'Yritä uudelleen';

  @override
  String get backToLoginAction => 'Takaisin kirjautumissivulle';

  @override
  String get saveAction => 'Tallenna';

  @override
  String get saveCredentialsButton => 'Tallenna tunnistetiedot';

  @override
  String get sendResetLinkButton => 'Lähetä nollauslinkki';

  @override
  String get selectedPeopleLabel => 'Valitut henkilöt';

  @override
  String get savingButton => 'Tallennetaan...';

  @override
  String get selectAtLeastTwoMembers => 'Valitse vähintään kaksi jäsentä.';

  @override
  String get selectedLabel => 'Valittu';

  @override
  String get settings => 'Asetukset';

  @override
  String get settledLabel => 'Tasattu';

  @override
  String get settledStatus => 'Tasattu';

  @override
  String get settlements => 'Velkojen tasaukset';

  @override
  String get settlingStatus => 'Maksujen selvittäminen';

  @override
  String get shareUnit => 'osuus';

  @override
  String get sharesLabel => 'Osuudet';

  @override
  String get signUpButton => 'Rekisteröidy';

  @override
  String get splitBreakdownTitle => 'Jakautumisen erittely';

  @override
  String get splitHintEqual => 'Jaa summa tasan valittujen osallistujien kesken.';

  @override
  String get splitLabel => 'Jaa';

  @override
  String get splitModeLabel => 'Jaettu tila';

  @override
  String get statusConfirmed => 'Vahvistettu';

  @override
  String get statusPending => 'Odottaa';

  @override
  String get statusSent => 'Lähetetty';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ehdotettua tilisiirtoa',
      one: '$count ehdotettu tilisiirto',
    );
    return '$_temp0';
  }

  @override
  String get syncNowAction => 'Synkronoi nyt';

  @override
  String get syncingStatus => 'Synkronointi';

  @override
  String get themeModeDark => 'Tumma';

  @override
  String get themeModeLight => 'Vaalea';

  @override
  String get themeModeSystem => 'Järjestelmä';

  @override
  String get themeModeSystemSubtitle => 'Käytä laitteen ulkoasua';

  @override
  String get totalLabel => 'Yhteensä';

  @override
  String get travelerFallbackName => 'Matkustaja';

  @override
  String get tripAlreadyClosed => 'Matka on jo päättynyt.';

  @override
  String get tripArchivedReadOnly => 'Matka arkistoidaan. Vain luku -tila.';

  @override
  String get tripClosedExpenseEditingDisabled => 'Matka on päättynyt. Kulujen muokkaus on poistettu käytöstä.';

  @override
  String get tripClosedExpensesReadOnly => 'Matka on päättynyt. Kulut ovat vain luku -tilassa.';

  @override
  String get tripClosedRandomDisabled => 'Matka on päättynyt. Satunnaisarvonta on pois käytöstä.';

  @override
  String tripCreated(Object name) {
    return 'Matka ”$name” luotu.';
  }

  @override
  String get tripFinished => 'Matka on päättynyt.';

  @override
  String get tripFinishedCompleteSettlements => 'Matka on päättynyt. Hoida maksut.';

  @override
  String get tripFinishedSettlementStarted => 'Matka on päättynyt. Velkojen tasaus on alkanut.';

  @override
  String get tripFullySettledArchived => 'Matka on kokonaan maksettu ja arkistoitu.';

  @override
  String get tripNameHint => 'Hiihtomatka Itävaltaan';

  @override
  String get tripNameLabel => 'Matkan nimi';

  @override
  String get tripNameLengthValidation => 'Matkan nimen on oltava vähintään 2 merkkiä pitkä.';

  @override
  String get tripTitleShort => 'Matka';

  @override
  String tripWithId(Object id) {
    return 'Matka nro $id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Odottamaton virhe profiilin lataamisessa';

  @override
  String get unexpectedErrorLoadingTripData => 'Odottamaton virhe matkatietojen lataamisessa';

  @override
  String get unexpectedErrorLoadingTrips => 'Odottamaton virhe matkojen lataamisessa';

  @override
  String get unexpectedErrorSavingChanges => 'Odottamaton virhe muutosten tallennuksessa';

  @override
  String get unexpectedErrorSavingCredentials => 'Odottamaton virhe tunnistetietojen tallennuksessa';

  @override
  String get unexpectedErrorUpdatingProfile => 'Odottamaton virhe profiilin päivittämisessä';

  @override
  String get unknownLabel => 'Tuntematon';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukematonta päivitystä',
      one: '$count lukematon päivitys',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Matkan reittiparametri puuttuu.';

  @override
  String userWithId(Object id) {
    return 'Käyttäjä $id';
  }

  @override
  String get youLabel => 'Sinä';

  @override
  String get yourShare => 'Oma osuus';

  @override
  String get yourTrips => 'Matkanne';

  @override
  String get homeYourActiveTrips => 'Aktiiviset matkasi';

  @override
  String get quickSplitsTitle => 'Pikajaot';

  @override
  String get homeYourQuickSplits => 'Pikajakosi';

  @override
  String get quickSplitLabel => 'Pikajako';

  @override
  String get quickSplitTargetHint => 'Ilman matkaa';

  @override
  String get expenseTargetTitle => 'Lisää kohteeseen';

  @override
  String get expenseTargetChange => 'vaihda';

  @override
  String get quickSplitSplitAction => 'Jaa';

  @override
  String get quickSplitAddPerson => 'Lisää';

  @override
  String get quickSplitAddPersonTitle => 'Lisää henkilö';

  @override
  String get quickSplitNameHint => 'Nimi (ei sovellusta)';

  @override
  String get quickSplitFriendsFailed => 'Kavereita ei voitu ladata. Voit silti lisätä nimen.';

  @override
  String get quickSplitNeedTwoPeople => 'Lisää vähintään yksi henkilö lisää.';

  @override
  String get quickSplitShareResult => 'Jaa tulos';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Yhteensä $amount, maksoi $name';
  }

  @override
  String get quickSplitShareFailed => 'Jakaminen epäonnistui.';

  @override
  String get quickSplitShareLinkTitle => 'Jaa linkki';

  @override
  String get quickSplitShareLinkBody => 'Kuka tahansa linkin saanut näkee laskun: kuka maksoi ja jokaisen osuuden. Sovellusta ei tarvita. Linkki toimii 90 päivää.';

  @override
  String get quickSplitShareIncludeReceipt => 'Liitä kuitin kuva';

  @override
  String get quickSplitShareLinkAction => 'Jaa linkki';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Jaettu linkillä $date asti';
  }

  @override
  String get quickSplitStopSharing => 'Lopeta jakaminen';

  @override
  String get quickSplitStopSharingDone => 'Linkki ei enää toimi.';

  @override
  String get quickSplitStopSharingFailed => 'Jakamista ei voitu lopettaa.';

  @override
  String quickSplitPaidBy(String name) {
    return 'maksoi $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return '/ $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'osuutesi $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Lisää matkaan';

  @override
  String get quickSplitAddToTripHint => 'Muuttuu matkan kuluksi';

  @override
  String get quickSplitStillListed => 'Lisätty matkaan, mutta näkyy yhä pikajaoissa.';

  @override
  String get quickSplitDeleteTitle => 'Poistetaanko pikajako?';

  @override
  String get quickSplitDeleteMessage => 'Se katoaa kaikilta osallisilta.';

  @override
  String get quickSplitDeleted => 'Pikajako poistettu';

  @override
  String get quickSplitsEmpty => 'Pikajaot, joissa olet mukana, näkyvät täällä.';

  @override
  String get quickSplitsLoadFailed => 'Pikajakoja ei voitu ladata.';

  @override
  String get quickSplitsOffline => 'Pikajaot tarvitsevat internetin.';

  @override
  String get quickSplitsShowMore => 'Näytä lisää';

  @override
  String get receiptButtonTooltip => 'Skannaa tai valitse kuitti';

  @override
  String get homeYourArchivedTrips => 'Arkistoidut matkasi';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Apple-kirjautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Google-kirjautuminen epäonnistui. Yritä uudelleen.';

  @override
  String get authIntroCreateAccount => 'Luo tili.';

  @override
  String get authErrorInvalidCredentials => 'Väärä sähköpostiosoite tai salasana.';

  @override
  String get authErrorTooManyAttempts => 'Liian monta yritystä. Odota muutama minuutti ja yritä uudelleen.';

  @override
  String get authErrorNoConnection => 'Ei internetyhteyttä. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get authErrorRegistrationConflict => 'Tämä sähköpostiosoite on jo liitetty tiliin. Kirjaudu sisään tai nollaa salasana.';

  @override
  String get authPasswordRulesHint => 'Vähintään 8 merkkiä, joista yksi iso kirjain, yksi numero ja yksi erikoismerkki.';

  @override
  String get authFullNameLettersOnly => 'Käytä nimessä vain kirjaimia, välilyöntejä, yhdysmerkkejä ja heittomerkkejä.';

  @override
  String get authPasswordRequired => 'Anna salasanasi.';

  @override
  String authLegalNotice(String terms, String privacy) {
    return 'Jatkamalla hyväksyt $terms. $privacy kertoo, miten käsittelemme tietojasi.';
  }

  @override
  String get authLegalTermsLink => 'käyttöehdot';

  @override
  String get authLegalPrivacyLink => 'Tietosuojakäytäntömme';

  @override
  String get profileTermsOfUse => 'Käyttöehdot';

  @override
  String get authShowPassword => 'Näytä salasana';

  @override
  String get authHidePassword => 'Piilota salasana';

  @override
  String get authIntroContinueGoogle => 'Jatka Googlen avulla';

  @override
  String get authIntroContinueApple => 'Jatka Apple-palvelussa';

  @override
  String get authIntroAlreadyHaveAccount => 'Onko sinulla jo tili? ';

  @override
  String get authIntroSignIn => 'Kirjaudu sisään';

  @override
  String get authIntroSignUpWithEmail => 'Rekisteröidy sähköpostilla';

  @override
  String get authIntroOr => 'TAI';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'Google-kirjautuminen ei palauttanut tunnistetunnusta.';

  @override
  String get authAppleSignAvailableIosDevices => 'Apple-kirjautuminen on käytettävissä iOS-laitteilla.';

  @override
  String get authAppleSignNotAvailableDevice => 'Apple-kirjautuminen ei ole käytettävissä tällä laitteella.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'Apple-kirjautuminen ei palauttanut tunnistustunnusta.';

  @override
  String get authCancel => 'Peruuta';

  @override
  String get authSendLink => 'Lähetä linkki';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'Sähköpostiosoitetta ei ole vahvistettu. Syötä sähköpostiosoitteesi pyytääksesi vahvistuslinkin.';

  @override
  String get authEmailNotVerified => 'Sähköpostiosoitetta ei ole vahvistettu';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Lähetetäänkö vahvistuslinkki osoitteeseen $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Vahvistuslinkki on lähetetty. Tarkista sähköpostisi.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'Vahvistuslinkkiä ei voitu lähettää. Yritä uudelleen.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Vahvistussähköposti on lähetetty. Vahvista sähköpostiosoitteesi ennen kirjautumista.';

  @override
  String get authVerifyEmail => 'Vahvista sähköpostiosoitteesi';

  @override
  String get authEmailLabel => 'Sähköposti:';

  @override
  String get authClose => 'Sulje';

  @override
  String get authResendLink => 'Lähetä linkki uudelleen';

  @override
  String get profileAppSettingsSectionTitle => 'SOVELLUKSEN ASETUKSET';

  @override
  String get profileEmailVerified => 'Vahvistettu';

  @override
  String get profileEmailNotVerified => 'Ei vahvistettu';

  @override
  String get profileEmailSendVerification => 'Lähetä linkki';

  @override
  String get profileEmailVerificationSent => 'Vahvistusviesti lähetetty. Tarkista saapuneet viestit.';

  @override
  String get profileAccountSectionTitle => 'TILI';

  @override
  String get profileChangePhoto => 'Vaihda profiilikuva';

  @override
  String get profileUploadingPhoto => 'Ladataan kuvaa…';

  @override
  String get profileAppearance => 'Ulkoasu';

  @override
  String get profileLanguage => 'Kieli';

  @override
  String get profileAppBanners => 'Sovelluksen sisäiset bannerit';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Näytä uudet ilmoitusbannerit sovelluksen sisällä';

  @override
  String get profilePushNotificationsTitle => 'Push-ilmoitukset';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Puhelimen ilmoitukset kuluista, ystävistä, matkoista ja tilityksistä';

  @override
  String get profileContactUs => 'Ota yhteyttä';

  @override
  String get profileRateSplyto => 'Arvostele Splyto';

  @override
  String get profileAccountAndSecurity => 'Tili ja turvallisuus';

  @override
  String get profileHelpTitle => 'Ohje';

  @override
  String get profileChangePassword => 'Vaihda salasana';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'Arvostelutoiminto liitetään mukaan seuraavassa vaiheessa.';

  @override
  String get profileFailedSaveNotificationSettings => 'Ilmoitusasetusten tallentaminen epäonnistui.';

  @override
  String get profilePushNotificationsSectionTitle => 'PUSH-ILMOITUKSET';

  @override
  String get profileInAppBannersSectionTitle => 'SOVELLUKSEN SISÄISET BANNERIT';

  @override
  String get profileInAppTripMemberAddedTitle => 'Jäsen lisätty matkalle';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Automaattinen maksumuistutus';

  @override
  String get profileExpenseUpdates => 'Kulujen päivitykset';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Kulujen lisäysilmoitukset puhelimeen';

  @override
  String get profileFriendInvites => 'Ystävä kutsuu';

  @override
  String get profileFriendRequestResponseNotifications => 'Ystäväpyyntö- ja vastausilmoitukset';

  @override
  String get profileTripUpdates => 'Matkan päivitykset';

  @override
  String get profileSettlementUpdates => 'Maksujen käsittelyn päivitykset';

  @override
  String get profileRemoveImage => 'Poista kuva';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Salasanan vaihtamiseen tarvitaan voimassa oleva tilin sähköpostiosoite. Ota yhteyttä tukeen, jos sähköpostiosoitteesi puuttuu tai on virheellinen.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'Poistolinkkiä ei voitu lähettää. Yritä uudelleen.';

  @override
  String get profileEditOverviewCurrency => 'Valuuttasi';

  @override
  String get profileEditPaymentMethod => 'Maksutapa';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Pankkisiirto, Revolut, PayPal.me';

  @override
  String get profileEditBackProfile => 'Takaisin profiiliin';

  @override
  String get profileEditPasswordUpdated => 'Salasana päivitetty.';

  @override
  String get profileEditFailedUpdatePassword => 'Salasanan päivitys epäonnistui.';

  @override
  String profileEditEmail(Object email) {
    return 'Tili: $email';
  }

  @override
  String get profileEditSearchCurrency => 'Hae valuutta';

  @override
  String get profileEditNoCurrenciesFound => 'Valuuttoja ei löytynyt';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Osuutesi etusivulla lasketaan yhteen myös tässä valuutassa, ja uudet matkat alkavat siinä.';

  @override
  String get profileEditPaymentInfoUpdated => 'Maksutiedot päivitetty.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Maksutietoja ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get profileEditCurrentPassword => 'Nykyinen salasana';

  @override
  String get profileEditBankTransferIbanSwift => 'Pankkisiirto (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'paypal.me-linkki';

  @override
  String get profileEditChoosePaymentMethod => 'Valitse maksutapa';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'Yhdistyneessä kuningaskunnassa suoritettavissa tilisiirroissa pankkitunnuksen on oltava 6-numeroinen ja tilinumero 8-numeroinen.';

  @override
  String get profileEditPaymentInfo => 'Maksutiedot';

  @override
  String get profileEditSaveDetails => 'Tallenna tiedot';

  @override
  String get profileEditBankRegion => 'Pankkialue';

  @override
  String get profileEditEurope => 'Eurooppa';

  @override
  String get profileEditSortCode => 'Pankkitunnus';

  @override
  String get profileEditExample112233 => 'Esimerkki: 112233';

  @override
  String get profileEditNumber => 'Tilinumero';

  @override
  String get profileEdit8Digits => '8 numeroa';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'Yhdistyneen kuningaskunnan kotimaisissa tilisiirroissa käytä pankkitunnusta (sort code) ja tilinumeroa.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Esimerkki: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 tai 11 merkkiä';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'Tilin haltijan nimi otetaan profiilin täydestä nimestä.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/username tai käyttäjätunnus';

  @override
  String get profileEditRevolut => 'Revolut';

  @override
  String get profileEditPaypalMe => 'PayPal.me';

  @override
  String get profileEditWise => 'Wise';

  @override
  String get profileEditWisePayUsername => 'wise.com/pay/me/username';

  @override
  String get profileEditUk => 'Iso-Britannia';

  @override
  String get profileEditIbanLabel => 'IBAN';

  @override
  String get profileEditBicSwiftLabel => 'BIC / SWIFT';

  @override
  String get profileEditRevolutMe => 'Revolut.me';

  @override
  String get imageCropperAdjustAvatar => 'Muokkaa avataria';

  @override
  String get imageCropperAdjustTripImage => 'Mukauta matkan kuvaa';

  @override
  String get imageCropRotate => 'Kierrä kuvaa';

  @override
  String get imageCropReset => 'Nollaa rajaus';

  @override
  String get imageCropEditAction => 'Muokkaa rajausta';

  @override
  String get imageCropZoomIn => 'Lähennä';

  @override
  String get imageCropZoomOut => 'Loitonna';

  @override
  String get imageCropZoomOnly => 'Tästä kuvasta tallennettiin vain rajattu versio, joten voit vain lähentää sitä.';

  @override
  String get imageCropLoadFailed => 'Kuvaa ei voitu avata.';

  @override
  String get imageCropSaveFailed => 'Uutta rajausta ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get imageCropChanged => 'Kuvaa on muutettu sillä välin. Sulje tämä näkymä ja avaa se uudelleen.';

  @override
  String get copyAction => 'Kopioi';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'Ison-Britannian punta';

  @override
  String get currencyNameChf => 'Sveitsin frangi';

  @override
  String get currencyNameNok => 'Norjan kruunu';

  @override
  String get currencyNameSek => 'Ruotsin kruunu';

  @override
  String get currencyNameDkk => 'Tanskan kruunu';

  @override
  String get currencyNamePln => 'Puolan zloty';

  @override
  String get currencyNameCzk => 'Tšekin kruunu';

  @override
  String get currencyNameHuf => 'Unkarin forintti';

  @override
  String get currencyNameRon => 'Romanian leu';

  @override
  String get currencyNameBgn => 'Bulgarian levi';

  @override
  String get currencyNameIsk => 'Islantilainen kruunu';

  @override
  String get currencyNameAll => 'Albanian lek';

  @override
  String get currencyNameBam => 'Bosnia ja Hertsegovina Mark';

  @override
  String get currencyNameByn => 'Valkovenäjän rupla';

  @override
  String get currencyNameMdl => 'Moldovan leu';

  @override
  String get currencyNameMkd => 'Makedonian denar';

  @override
  String get currencyNameRsd => 'Serbian dinaari';

  @override
  String get currencyNameUah => 'Ukrainan hryvnia';

  @override
  String get currencyNameGel => 'Georgian lari';

  @override
  String get currencyNameTry => 'Turkin liira';

  @override
  String get currencyNameUsd => 'Yhdysvaltain dollari';

  @override
  String get currencyNameJpy => 'Japanin jeni';

  @override
  String get currencyNameCny => 'Kiinan juan';

  @override
  String get currencyNameCad => 'Kanadan dollari';

  @override
  String get currencyNameAud => 'Australian dollari';

  @override
  String get currencyNameRub => 'Venäjän rupla';

  @override
  String get currencyNameMxn => 'Meksikon peso';

  @override
  String get currencyNameBrl => 'Brasilian real';

  @override
  String get currencyNameArs => 'Argentiinan peso';

  @override
  String get currencyNameClp => 'Chilen peso';

  @override
  String get currencyNameCop => 'Kolumbian peso';

  @override
  String get currencyNamePen => 'Perun sol';

  @override
  String get currencyNameUyu => 'Uruguayn peso';

  @override
  String get currencyNameBob => 'Bolivian boliviano';

  @override
  String get currencyNamePyg => 'Paraguayn guarani';

  @override
  String get currencyNameCrc => 'Costa Rican colón';

  @override
  String get currencyNameDop => 'Dominikaanisen tasavallan peso';

  @override
  String get currencyNameGtq => 'Guatemalan quetzal';

  @override
  String get currencyNamePab => 'Panaman balboa';

  @override
  String get currencyNameHnl => 'Hondurasin lempira';

  @override
  String get currencyNameNio => 'Nicaraguan córdoba';

  @override
  String get currencyNameJmd => 'Jamaikan dollari';

  @override
  String get currencyNameBbd => 'Barbadosin dollari';

  @override
  String get currencyNameBsd => 'Bahaman dollari';

  @override
  String get currencyNameTtd => 'Trinidadin ja Tobagon dollari';

  @override
  String get currencyNameXcd => 'Itä-Karibian dollari';

  @override
  String get currencyNameBzd => 'Belizen dollari';

  @override
  String get currencyNameAwg => 'Aruban floriini';

  @override
  String get currencyNameBmd => 'Bermudan dollari';

  @override
  String get currencyNameKyd => 'Caymansaarten dollari';

  @override
  String get currencyNameKrw => 'Etelä-Korean won';

  @override
  String get currencyNameInr => 'Intian rupia';

  @override
  String get currencyNameThb => 'Thaimaan baht';

  @override
  String get currencyNameVnd => 'Vietnamin dong';

  @override
  String get currencyNameIdr => 'Indonesian rupia';

  @override
  String get currencyNameMyr => 'Malesian ringgit';

  @override
  String get currencyNameSgd => 'Singaporen dollari';

  @override
  String get currencyNamePhp => 'Filippiinien peso';

  @override
  String get currencyNameHkd => 'Hongkongin dollari';

  @override
  String get currencyNameTwd => 'Taiwanin uusi dollari';

  @override
  String get currencyNameLkr => 'Sri Lankan rupia';

  @override
  String get currencyNameNpr => 'Nepalin rupia';

  @override
  String get currencyNameBdt => 'Bangladeshin taka';

  @override
  String get currencyNamePkr => 'Pakistanin rupia';

  @override
  String get currencyNameKhr => 'Kambodžan riel';

  @override
  String get currencyNameLak => 'Laosin kip';

  @override
  String get currencyNameMmk => 'Myanmarin kyat';

  @override
  String get currencyNameMnt => 'Mongolian tugrik';

  @override
  String get currencyNameMop => 'Macaon pataca';

  @override
  String get currencyNameBnd => 'Brunein dollari';

  @override
  String get currencyNameMvr => 'Malediivien rufiyaa';

  @override
  String get currencyNameBtn => 'Bhutanin ngultrum';

  @override
  String get currencyNameKzt => 'Kazakstanin tenge';

  @override
  String get currencyNameUzs => 'Uzbekistanin som';

  @override
  String get currencyNameKgs => 'Kirgisian som';

  @override
  String get currencyNameTjs => 'Tadžikistanin somoni';

  @override
  String get currencyNameAzn => 'Azerbaidžanin manat';

  @override
  String get currencyNameAmd => 'Armenian dram';

  @override
  String get currencyNameAed => 'Arabiemiirikuntien dirhami';

  @override
  String get currencyNameSar => 'Saudi-Arabian rial';

  @override
  String get currencyNameQar => 'Qatarin rial';

  @override
  String get currencyNameOmr => 'Omanin rial';

  @override
  String get currencyNameKwd => 'Kuwaitin dinaari';

  @override
  String get currencyNameBhd => 'Bahrainin dinaari';

  @override
  String get currencyNameJod => 'Jordanian dinaari';

  @override
  String get currencyNameIls => 'Israelin uusi sekeli';

  @override
  String get currencyNameLbp => 'Libanonin punta';

  @override
  String get currencyNameIqd => 'Irakin dinaari';

  @override
  String get currencyNameZar => 'Etelä-Afrikan randi';

  @override
  String get currencyNameEgp => 'Egyptin punta';

  @override
  String get currencyNameMad => 'Marokon dirhami';

  @override
  String get currencyNameTnd => 'Tunisian dinaari';

  @override
  String get currencyNameDzd => 'Algerian dinaari';

  @override
  String get currencyNameKes => 'Kenian šillinki';

  @override
  String get currencyNameTzs => 'Tansanian šillinki';

  @override
  String get currencyNameUgx => 'Ugandan šillinki';

  @override
  String get currencyNameRwf => 'Ruandan frangi';

  @override
  String get currencyNameEtb => 'Etiopian birr';

  @override
  String get currencyNameGhs => 'Ghanan cedi';

  @override
  String get currencyNameNgn => 'Nigerian naira';

  @override
  String get currencyNameXof => 'CFA-frangi BCEAO';

  @override
  String get currencyNameXaf => 'CFA-frangi BEAC';

  @override
  String get currencyNameMur => 'Mauritiuksen rupia';

  @override
  String get currencyNameScr => 'Seychellien rupia';

  @override
  String get currencyNameNad => 'Namibian dollari';

  @override
  String get currencyNameBwp => 'Botswanan pula';

  @override
  String get currencyNameZmw => 'Sambian kwacha';

  @override
  String get currencyNameMzn => 'Mosambikin metical';

  @override
  String get currencyNameAoa => 'Angolan kwanza';

  @override
  String get currencyNameMga => 'Madagaskarin ariary';

  @override
  String get currencyNameCve => 'Kap Verden escudo';

  @override
  String get currencyNameGmd => 'Gambian dalasi';

  @override
  String get currencyNameNzd => 'Uuden-Seelannin dollari';

  @override
  String get currencyNameFjd => 'Fidžin dollari';

  @override
  String get currencyNameXpf => 'CFP-frangi';

  @override
  String get currencyNameWst => 'Samoan tala';

  @override
  String get currencyNameVuv => 'Vanuatun vatu';

  @override
  String get currencyNameTop => 'Tongan pa’anga';

  @override
  String get currencyNamePgk => 'Papua-Uuden-Guinean kina';

  @override
  String get expenseCategoryFood => 'Ruoka';

  @override
  String get expenseCategoryGroceries => 'Ruokaostokset';

  @override
  String get expenseCategoryFuel => 'Polttoaine';

  @override
  String get expenseCategoryTransport => 'Liikenne';

  @override
  String get expenseCategoryAccommodation => 'Majoitus';

  @override
  String get expenseCategoryActivities => 'Aktiviteetit';

  @override
  String get expenseCategoryTickets => 'Liput';

  @override
  String get expenseCategoryShopping => 'Ostokset';

  @override
  String get expenseCategoryParty => 'Juhlat';

  @override
  String get expenseCategoryParking => 'Pysäköinti';

  @override
  String get expenseCategoryOther => 'Muu';

  @override
  String get shellTripAlreadyInListOpened => 'Matka on jo luettelossasi. Avasimme sen sinulle.';

  @override
  String get shellJoinedTripFromInviteLink => 'Liityin matkaan kutsulinkin kautta.';

  @override
  String get shellFailedToOpenInviteLink => 'Kutsulinkin avaaminen epäonnistui.';

  @override
  String get shellFailedToOpenFriendLink => 'Ystävälinkin avaaminen epäonnistui.';

  @override
  String get shellTripInviteTitle => 'Matkakutsu';

  @override
  String get shellNoAction => 'Ei';

  @override
  String get shellYesAction => 'Kyllä';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Vain matkan luoja voi poistaa tämän matkan.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Vain aktiiviset matkat voidaan poistaa.';

  @override
  String get shellTripDeleted => 'Matka on poistettu.';

  @override
  String get shellFailedToDeleteTrip => 'Matkan poistaminen epäonnistui.';

  @override
  String get shellFailedToLoadNotifications => 'Ilmoitusten lataaminen epäonnistui.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Uusi ilmoitus: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Ilmoitusten päivittäminen epäonnistui.';

  @override
  String get shellMarkAllAsReadAction => 'Merkitse kaikki luetuiksi';

  @override
  String get shellEarlierSection => 'Aiemmin';

  @override
  String get shellShowMoreEarlierAction => 'Näytä lisää aikaisempia';

  @override
  String get shellLoadingMore => 'Ladataan lisää...';

  @override
  String get shellLoadMoreNotificationsAction => 'Lataa lisää ilmoituksia';

  @override
  String get shellTripNoLongerAvailable => 'Tämä matka ei ole enää saatavilla.';

  @override
  String get shellFailedToOpenTrip => 'Matkan avaaminen epäonnistui.';

  @override
  String get pushExpenseNotFound => 'Tätä kulua ei enää ole matkassa.';

  @override
  String get shellYesterday => 'Eilen';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Olet jo jäsenenä matkalla ”$tripName”. Haluatko avata tämän matkan nyt?\n\nKutsunut: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Haluatko liittyä matkaan ”$tripName”?\n\nKutsunut: $inviterName';
  }

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Matka luotu, mutta kuvan lataus epäonnistui.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Matka luotu, mutta kuvan lataus epäonnistui: $arg1';
  }

  @override
  String get tripsLoadMore => 'Lataa lisää';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return 'Poistaako ”$arg1”? Tämä on sallittua vain ennen kuin kuluja on lisätty.';
  }

  @override
  String get tripsFrom => 'Lähde:';

  @override
  String get tripsSelectDate => 'Valitse päivämäärä';

  @override
  String get tripsTo => 'To';

  @override
  String get tripsMainCurrency => 'Päävaluutta';

  @override
  String get tripsSelectStartDate => 'Valitse, milloin matka alkaa.';

  @override
  String get tripsEndDateOptional => 'Valinnainen';

  @override
  String get tripsClearEndDate => 'Poista päättymispäivä';

  @override
  String get workspaceTripMembers => 'Matkan osallistujat';

  @override
  String get workspaceFailedToLoadFriends => 'Ystävien lataaminen epäonnistui.';

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'Ystäviä ei ole saatavilla. Lisää ensin ystäviä.';

  @override
  String get workspaceSettle => 'Selvitä';

  @override
  String get workspaceOwesToTheGroup => 'Velka ryhmälle';

  @override
  String get workspaceOpenFlow => 'Yksityiskohdat';

  @override
  String get workspaceReadyToSettle => 'Valmis maksamaan';

  @override
  String get workspaceIMReady => 'Olen valmis';

  @override
  String get workspaceGetsBackFromTheGroup => 'Saa rahaa takaisin ryhmältä';

  @override
  String get workspaceSettledWithTheGroup => 'Sovittu ryhmän kanssa';

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Kaikkien jäsenten on merkittävä olevansa valmiina ennen maksujen selvittämisen aloittamista.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Olet merkinnyt itsesi valmiiksi maksamaan.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Merkintä ”valmis maksettavaksi” on poistettu.';

  @override
  String get workspaceReminderSent => 'Muistutus lähetetty.';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Vain matkan luoja voi muokata tätä matkaa.';

  @override
  String get workspaceTripUpdated => 'Matka päivitetty.';

  @override
  String get workspaceFailedToUpdateTrip => 'Matkan päivittäminen epäonnistui.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Ei internetiä. Kulu tallennetaan ilman kuittikuvaa.';

  @override
  String get workspaceRandomPicker => 'Arvonta';

  @override
  String get workspaceCurrency => 'Valuutta';

  @override
  String get workspaceCategory => 'Luokka';

  @override
  String get workspaceCustomCategory => 'Mukautettu luokka';

  @override
  String get workspaceApartmentRentParkingEtc => 'Asunnon vuokra, pysäköinti jne.';

  @override
  String get workspaceEnterACustomCategory => 'Syötä mukautettu luokka.';

  @override
  String get workspacePickAnExpenseCategory => 'Valitse kululuokka.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'Luokan on oltava vähintään 2 merkkiä pitkä.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'Luokan pituus saa olla enintään 64 merkkiä.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'Prosentuaalisen jaon summan on oltava 100 %.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Jokaisen osallistujan osuuksien määrän on oltava suurempi kuin 0.';

  @override
  String get workspaceMemberProfile => 'Jäsenprofiili';

  @override
  String get workspaceTripOwner => 'Matkan järjestäjä';

  @override
  String get workspaceMember => 'Jäsen';

  @override
  String get workspaceReadyForSettlement => 'Valmis maksamiseen';

  @override
  String get workspaceNotReadyForSettlement => 'Ei valmis sovitteluun';

  @override
  String get workspaceBankDetails => 'Pankkitiedot';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'IBAN-numero ja maksutiedot lisätään tähän seuraavassa päivityksessä.';

  @override
  String get workspacePaymentDetails => 'Maksutiedot';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Tämä jäsen ei ole vielä lisännyt maksutietoja.';

  @override
  String get workspaceBankTransfer => 'Pankkisiirto';

  @override
  String get workspaceHolder => 'Holder';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'Maksulinkkiä ei voitu avata.';

  @override
  String get workspaceTripActivity => 'Matkan toiminta';

  @override
  String get workspacePaidExpenses => 'Maksetut kulut';

  @override
  String get workspacePaidTotal => 'Maksettu kokonaissumma';

  @override
  String get workspaceInvolvedIn => 'Osallistuu';

  @override
  String get workspaceCurrentTrip => 'Nykyinen matka';

  @override
  String get workspaceCommonTrips => 'Yhteiset matkat';

  @override
  String get workspaceLoadingCommonTrips => 'Ladataan yhteisiä matkoja…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Yhteisiä matkoja ei vielä löytynyt.';

  @override
  String get workspaceLoadingMoreExpenses => 'Ladataan lisää kuluja...';

  @override
  String get workspaceTripFinished => 'Matka päättynyt';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'Maksut on avattu tälle matkalle.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Lopeta matka, jotta maksujen selvitys voi alkaa.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 merkitsi siirron lähetetyksi.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Odotetaan, että $arg1 merkitsee maksun suoritetuksi.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 on vahvistanut maksun vastaanottamisen.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Odotetaan $arg1:n vahvistusta.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Kaikki matkan maksut on suoritettu kokonaan.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Lopullinen tila, kun kaikki siirrot on vahvistettu.';

  @override
  String get workspaceSettlementFlow => 'Maksun käsittelyprosessi';

  @override
  String get workspaceActions => 'Toiminnot';

  @override
  String get workspaceQuickPay => 'Pikamaksu';

  @override
  String get workspacePayWithRevolut => 'Maksa Revolutilla';

  @override
  String get workspacePayWithPaypal => 'Maksa PayPalilla';

  @override
  String get workspacePayWithWise => 'Maksa Wise-palvelulla';

  @override
  String get workspaceTransferIsConfirmed => 'Siirto on vahvistettu.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Odotetaan, että toinen jäsen suorittaa seuraavan vaiheen.';

  @override
  String get workspaceSendReminder => 'Lähetä muistutus';

  @override
  String get workspaceInProgress => 'Käynnissä';

  @override
  String get workspaceNoRecentActivityYet => 'Ei vielä viimeaikaista toimintaa.';

  @override
  String get workspaceUnknownTime => 'Tuntematon aika';

  @override
  String get workspaceJustNow => 'Juuri nyt';

  @override
  String workspaceMinAgo(Object arg1) {
    return '$arg1 min sitten';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return '$arg1 h sitten';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return '$arg1 pv sitten';
  }

  @override
  String get friendsRemoveFriend => 'Poista ystävä';

  @override
  String get friendsRemoveThisFriend => 'Poistetaanko tämä ystävä?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 poistetaan ystäväluettelostasi. Voit lisätä hänet uudelleen myöhemmin.';
  }

  @override
  String get friendsContinue => 'Jatka';

  @override
  String get friendsFriendRemoved => 'Ystävä poistettu.';

  @override
  String get friendsCouldNotRemoveFriend => 'Ystävää ei voitu poistaa.';

  @override
  String get friendsFriendProfile => 'Ystävän profiili';

  @override
  String get friendsMoreActions => 'Lisää toimintoja';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Tämä ystävä ei ole vielä lisännyt maksutietoja.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'Yhteisiä matkoja ei voitu ladata juuri nyt.';

  @override
  String friendsMembers(Object arg1) {
    return 'Jäsenet: $arg1';
  }

  @override
  String get friendsRequests => 'Pyynnöt';

  @override
  String get friendsIncomingRequestSubtitle => 'haluaa olla ystävä';

  @override
  String get friendsOutgoingInviteSubtitle => 'Kutsu lähetetty';

  @override
  String get friendsNoPendingActivity => 'Ei ystäväpyyntöjä';

  @override
  String get friendsDecline => 'Hylkää';

  @override
  String get friendsAccept => 'Hyväksy';

  @override
  String get friendsNoFriendsYet => 'Ei vielä ystäviä';

  @override
  String get friendsUser => 'Käyttäjä';

  @override
  String get friendsScanQr => 'Skannaa QR-koodi';

  @override
  String get friendsMyQr => 'Oma QR-koodi';

  @override
  String get friendsScanFriendQrTitle => 'Skannaa ystävän QR-koodi';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Sijoita ystävän QR-koodi kehyksen sisään';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Pidä QR-koodi kehyksen sisällä';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return 'Lisätäänkö $arg1 ystäväksi?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 saa ystäväpyyntösi.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return 'Hyväksytkö $arg1:n ystäväpyynnön?';
  }

  @override
  String get friendsMyFriendQrTitle => 'My Friend QR';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Lisää minut Splytoon.';

  @override
  String get friendsTripSplitFriendCode => 'Splyto-ystävälinkki';

  @override
  String get shareAction => 'Jaa';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'QR-koodi ei ole kelvollinen ystäväkoodi.';

  @override
  String get friendsYouCannotAddYourself => 'Et voi lisätä itseäsi.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Tämä käyttäjä on jo ystäväluettelossasi.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'Kutsu tälle käyttäjälle on jo lähetetty.';

  @override
  String get friendsFriendRequestProcessed => 'Ystäväpyyntö käsitelty.';

  @override
  String get friendsFailedToProcessFriendQr => 'Ystävän QR-koodin käsittely epäonnistui.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Käyttäjäprofiiliasi ei voitu ladata.';

  @override
  String get friendsMyProfile => 'Oma profiili';

  @override
  String get friendsFriendAdded => 'Ystävä lisätty.';

  @override
  String get friendsRequestDeclined => 'Pyyntö hylätty.';

  @override
  String get friendsFailedToUpdateRequest => 'Pyynnön päivittäminen epäonnistui.';

  @override
  String get friendsKeep => 'Säilytä';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Kutsu $arg1:een peruutettu.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Kutsun peruuttaminen epäonnistui.';

  @override
  String get analyticsDailySpending => 'Päivittäiset menot';

  @override
  String get analyticsByCategory => 'Luokittain';

  @override
  String get friendsAddFriend => 'Lisää ystävä';

  @override
  String get friendsInviteAction => 'Kutsu';

  @override
  String get paymentHolderNameCopied => 'Käyttäjän nimi kopioitu.';

  @override
  String get paymentIbanCopied => 'IBAN kopioitu.';

  @override
  String get paymentSwiftCopied => 'SWIFT kopioitu.';

  @override
  String get paymentRevtagCopied => 'Revtag kopioitu.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Kopiointi leikepöydälle epäonnistui.';

  @override
  String get paymentCopied => 'Kopioitu.';

  @override
  String get paymentRequestAction => 'Pyydä maksua';

  @override
  String get paymentRecordAction => 'Tallenna maksu';

  @override
  String get paymentRequestSheetTitle => 'Pyydä maksua';

  @override
  String get paymentRecordSheetTitle => 'Tallenna maksu';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Pyydä $arg1:tä maksamaan summa, jonka hän on sinulle tällä hetkellä velkaa.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Käytä tätä, kun olet maksanut $arg1:lle Splyton ulkopuolella. He vahvistavat maksun vastaanottamisen.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Enintään $arg1';
  }

  @override
  String get paymentNoteHint => 'Pankkisiirto, Revolut, käteinen...';

  @override
  String get paymentAmountPositiveError => 'Summan on oltava suurempi kuin nolla.';

  @override
  String get paymentAmountTooHighError => 'Summa ei voi olla suurempi kuin maksamaton saldo.';

  @override
  String get paymentRequestCreated => 'Maksupyyntö lähetetty.';

  @override
  String get paymentRecordedWaiting => 'Maksu kirjattu. Odotetaan vahvistusta.';

  @override
  String get paymentConfirmTitle => 'Vahvista maksu';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Vahvista, että olet vastaanottanut maksun, jonka summa on $arg1 ja lähettäjä $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Maksu vahvistettu.';

  @override
  String get paymentCancelRecordTitle => 'Peruuta maksutietue';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'Perutaanko merkintä maksustasi, jonka summa on $arg1 ja saaja $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Maksutapahtuma peruutettu.';

  @override
  String get paymentNotReceivedTitle => 'Maksua ei ole vastaanotettu';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'Merkitäänkö $arg1-maksu $arg2:lta vastaanottamattomaksi?';
  }

  @override
  String get paymentMarkedNotReceived => 'Maksu on merkitty vastaanottamattomaksi.';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Avoimet maksupyynnöt: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Vahvistusta odottavat maksut: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Kirjatut maksut';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 pyysi maksua $arg2:lta';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 maksoi henkilölle $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Maksua pyydetty';

  @override
  String get paymentAwaitingConfirmationStatus => 'Odottaa vahvistusta';

  @override
  String get paymentReviewRequestAction => 'Tarkista pyyntö';

  @override
  String get paymentViewDetailsAction => 'Maksutiedot';

  @override
  String get paymentMarkPaidAction => 'Olen maksanut';

  @override
  String get paymentDeclineAction => 'Hylkää';

  @override
  String get paymentRequestReviewTitle => 'Maksupyyntö';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 pyysi sinulta $arg2. Maksa Splyton ulkopuolella ja merkitse maksu sitten maksetuksi.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Merkitäänkö pyyntö maksetuksi?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Vahvista vasta, kun olet maksanut $arg1:n $arg2:lle Splyton ulkopuolella.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Merkitty maksetuksi. Odotetaan vahvistusta.';

  @override
  String get paymentRequestCancelTitle => 'Peruuta maksupyyntö?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Haluatko peruuttaa $arg1-pyyntösi $arg2:lle?';
  }

  @override
  String get paymentRequestCancelled => 'Maksupyyntö peruutettu.';

  @override
  String get paymentRequestDeclineTitle => 'Hylätä maksupyyntö?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Hylätäänkö henkilön $arg2 lähettämä maksupyyntö, jonka summa on $arg1? Hänelle lähetetään ilmoitus.';
  }

  @override
  String get paymentRequestDeclined => 'Maksupyyntö hylätty.';

  @override
  String get paymentPendingBeforeFinish => 'Selvitä avoimet maksupyynnöt ja vahvistamattomat maksut ennen lopullista tilitystä.';

  @override
  String get notificationPaymentRequestedTitle => 'Maksua pyydetty';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 pyysi sinulta $arg2.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Olet saanut maksupyynnön.';

  @override
  String get notificationPaymentRequestSentTitle => 'Pyydetty maksu lähetetty';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 merkitsi $arg2-maksupyyntösi maksetuksi.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Maksupyyntösi on merkitty maksetuksi.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Maksupyyntö peruutettu';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 peruutti $arg2-maksupyynnön.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Maksupyyntö peruutettiin.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Maksupyyntö hylätty';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 on hylännyt $arg2-maksupyyntösi.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Maksupyyntösi hylättiin.';

  @override
  String get notificationPaymentSentTitle => 'Maksu merkitty lähetetyksi';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 merkitsi $arg2:n sinulle maksetuksi.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Maksu on merkitty sinulle lähetetyksi.';

  @override
  String get notificationPaymentConfirmedTitle => 'Maksu vahvistettu';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 on vahvistanut vastaanottaneensa $arg2 sinulta.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Maksusi on vahvistettu.';

  @override
  String get notificationPaymentCancelledTitle => 'Maksu peruutettu';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 peruutti $arg2-maksumerkinnän.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Maksumerkintä peruutettiin.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Maksua ei ole vastaanotettu';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 merkitsi $arg2-maksun vastaanottamattomaksi.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Maksu on merkitty vastaanottamattomaksi.';

  @override
  String get quickStartTitle => 'Pikaopas';

  @override
  String get quickStartCreateTitle => 'Yksin tai ystävien kanssa';

  @override
  String get quickStartCreateBody => 'Luo matka itsellesi tai ryhmälle. Lisää ystäviä linkillä tai QR-koodilla ja kutsu heidät mukaan.';

  @override
  String get quickStartExpenseTitle => 'Kulut monissa valuutoissa';

  @override
  String get quickStartExpenseBody => 'Valitse, kuka maksoi ja miten kulu jaetaan. Muut valuutat muunnetaan ostopäivän kurssilla, vaikka lisäisit ne myöhemmin.';

  @override
  String get quickStartSettleTitle => 'Selvitä maksut helposti';

  @override
  String get quickStartSettleBody => 'Katso, kuka on velkaa kenelle, maksa haluamallasi tavalla ja vahvista se sovelluksessa.';

  @override
  String get quickStartAnalyticsTitle => 'Budjetti ja kulut';

  @override
  String get quickStartAnalyticsBody => 'Aseta budjetti matkalle tai ryhmälle ja katso kulut luokittain, matkoittain ja päivittäin.';

  @override
  String get quickStartMapTitle => 'Tallenna paikkasi';

  @override
  String get quickStartMapBody => 'Lisää vierailemasi kaupungit yksityiseen matkakarttaasi. Vain sinä näet sen.';

  @override
  String get quickStartLiveTitle => 'Löytäkää toisenne';

  @override
  String get quickStartLiveBody => 'Ryhmämatkoilla voit jakaa sijaintisi reaaliajassa valitsemaksesi ajaksi. Matkan jäsenet näkevät sen, ja voit lopettaa milloin tahansa.';

  @override
  String get quickStartNext => 'Seuraava';

  @override
  String get quickStartBack => 'Takaisin';

  @override
  String get quickStartSkip => 'Ohita';

  @override
  String get quickStartCreateAction => 'Luo matka';

  @override
  String get quickStartSignUpAction => 'Rekisteröidy';

  @override
  String quickStartStep(int step, int total) {
    return 'Vaihe $step / $total';
  }

  @override
  String get workspaceTripTotal => 'Matkan kokonaissumma';

  @override
  String get workspacePersonalTotal => 'Kokonaiskulut';

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Saat takaisin $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Jäsenet: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Hae kuluja';

  @override
  String get workspaceExpensesToday => 'Tänään';

  @override
  String get workspaceClearSearch => 'Selkeä haku';

  @override
  String get workspaceSearchLoadedHint => 'Haku kattaa ladatut kulut. Lataa lisää, jos haluat sisällyttää vanhempia kuluja.';

  @override
  String get workspaceNoExpenseMatches => 'Ei vastaavia kuluja';

  @override
  String get workspaceNoExpenseMatchesBody => 'Kokeile toista hakua tai tyhjennä haku nähdäksesi kaikki ladatut kulut.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Lisää ensimmäinen kulusi aloittaaksesi kulujen seurannan.';

  @override
  String get workspaceEmptyGroupExpenses => 'Lisää ensimmäinen jaettu kulusi nähdäksesi kaikkien osuudet.';

  @override
  String get workspaceLoadMoreExpenses => 'Lataa lisää kuluja';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Alkuperäinen summa: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Kommentit: $count';
  }

  @override
  String get workspaceLoadErrorTitle => 'Tätä matkaa ei voitu ladata';

  @override
  String get workspaceCachedWarning => 'Tallennettujen tietojen näyttäminen. Tiedot voivat olla vanhentuneita.';

  @override
  String get workspaceActivityTab => 'Toiminta';

  @override
  String get workspaceLoadingTrip => 'Matkan lataaminen';

  @override
  String get workspaceRefreshFailed => 'Päivitys epäonnistui';

  @override
  String get expenseDetailsTitle => 'Kulutiedot';

  @override
  String get expenseReceiptUploading => 'Ladataan kuittia…';

  @override
  String get expenseReceiptUploadOnSave => 'Kuitti ladataan, kun tallennat.';

  @override
  String get expenseCommentsLoadFailed => 'Kommentteja ei voitu ladata. Yritä uudelleen.';

  @override
  String get expenseReplyAction => 'Vastaa';

  @override
  String get expenseReplyHint => 'Kirjoita vastaus…';

  @override
  String expenseReplyTo(String name) {
    return 'Vastaa $name';
  }

  @override
  String get balanceEmptyBody => 'Saldot näkyvät, kun kulut on lisätty.';

  @override
  String get balanceAfterPayments => 'Saldot sisältävät vahvistetut maksut.';

  @override
  String get settlementEmptyActive => 'Merkitse kaikki valmiiksi ennen lopullisten tilitysten aloittamista.';

  @override
  String get settlementEmptyClosed => 'Tälle matkalle ei ole lueteltu yhtään rahansiirtoa.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return '$count / $total siirtoa vahvistettu';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count / $total jäsentä valmiina';
  }

  @override
  String get settlementMemberReady => 'Valmis';

  @override
  String get settlementMemberNotReady => 'Ei valmis';

  @override
  String get activityLoadFailed => 'Toimintaa ei voitu päivittää. Näkyvät merkinnät voivat olla vanhentuneita.';

  @override
  String get activityMember => 'Matkan osallistuja';

  @override
  String get friendsEmptyBody => 'Lisää ystäviä QR-koodilla tai jakamalla ystävälinkkisi.';

  @override
  String get friendsDeclineAction => 'Hylkää';

  @override
  String get friendsLoading => 'Ystävien lataaminen';

  @override
  String get memberActivityScope => 'Perustuu syötettyihin kuluihin; tämä ei välttämättä kata koko matkaa.';

  @override
  String get sharedTripsLoadedLimit => 'Näytetään enintään 20 jaettua matkaa.';

  @override
  String get memberRemoveTitle => 'Poistetaanko jäsen?';

  @override
  String memberRemoveBody(String name) {
    return 'Poistetaanko $name tästä matkasta? Tämä on mahdollista vain, jos hänellä ei ole kuluja, tilityksiä tai saldoja.';
  }

  @override
  String get memberRemoveAction => 'Poista matkalta';

  @override
  String memberRemoved(String name) {
    return '$name on poistettu matkalta.';
  }

  @override
  String get profilePaymentNotAdded => 'Ei vielä lisätty';

  @override
  String get friendRelationshipLabel => 'Ystävä';

  @override
  String get sharedTripsEmptyBody => 'Matkanne, joihin molemmat osallistutte, näkyvät tässä.';

  @override
  String get analyticsAllTrips => 'Kaikki matkat';

  @override
  String get analyticsByTrip => 'Matkan mukaan';

  @override
  String get analyticsYourSpending => 'Omat kulut';

  @override
  String get analyticsActiveArchived => 'Aktiiviset ja arkistoidut matkat';

  @override
  String get analyticsTrips => 'Matkan';

  @override
  String get analyticsPaidByMember => 'Jäsen maksaa';

  @override
  String get analyticsYouPaid => 'Sinä maksoit.';

  @override
  String get analyticsYouGetBack => 'Saat takaisin';

  @override
  String get analyticsYouOwe => 'Olet velkaa';

  @override
  String get analyticsPaidForOthers => 'Maksoit muiden puolesta';

  @override
  String get analyticsOthersPaidForYou => 'Muut maksoivat puolestasi';

  @override
  String get analyticsParticipants => 'Osallistujat';

  @override
  String get analyticsYourCategories => 'Kulutuksesi luokittain';

  @override
  String get analyticsTripTotalByCategory => 'Matkan kokonaissumma luokittain';

  @override
  String get analyticsLargestShares => 'Suurimmat kuluosuuteni';

  @override
  String get analyticsLargestExpenses => 'Suurimmat kulut';

  @override
  String get analyticsSpendingByTrip => 'Kulut matkaa kohden';

  @override
  String get analyticsEmptyTitle => 'Ei vielä kuluja';

  @override
  String get analyticsEmptyBody => 'Kulut näkyvät tässä, kun lisäät kuluja matkaan.';

  @override
  String get analyticsPeriodEmptyBody => 'Tätä näkymää ei veloiteta. Kokeile toista matkaa tai ajanjaksoa.';

  @override
  String get analyticsLoadFailed => 'Koko kuluraporttia ei voitu ladata. Yritä uudelleen.';

  @override
  String get analyticsLastLoaded => 'Näytetään viimeisin onnistuneesti ladattu raportti.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kulua',
      one: '$count kulu',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Matka-asetukset';

  @override
  String get editTripAction => 'Muokkaa matkaa';

  @override
  String get deleteTripAction => 'Poista matka';

  @override
  String get inviteTripMembersAction => 'Kutsu jäseniä';

  @override
  String get tripCoverPhoto => 'Kansikuva';

  @override
  String get tripInviteLaterHint => 'Voit kutsua ihmisiä matkan luomisen jälkeen.';

  @override
  String get friendInviteToTrip => 'Kutsu matkalle';

  @override
  String get friendChooseTrip => 'Valitse matka';

  @override
  String get friendNoInvitableTrips => 'Käytettävissä olevia matkoja ei ole. Voit kutsua ystäviä hallinnoimiisi aktiivisiin ryhmämatkoihin, elleivät he ole jo jäseniä tai heillä ole odottavaa kutsua.';

  @override
  String get friendTripInviteSent => 'Kutsu lähetetty.';

  @override
  String get friendTripUnavailable => 'Tätä matkaa ei voi enää käyttää tähän toimintoon. Päivitä sivu ja yritä uudelleen.';

  @override
  String get friendTripActionFailed => 'Toimintoa ei voitu suorittaa. Yritä uudelleen.';

  @override
  String get profileContactDescription => 'Onko sinulla ongelma, ehdotus tai kysymys Splytosta? Lähetä meille sähköpostia – autamme mielellämme.';

  @override
  String get profileContactEmailAction => 'Kirjoita sähköpostiviesti';

  @override
  String get profileContactEmailUnavailable => 'Sähköpostisovellusta ei voitu avata. Kopioi osoite ja kirjoita meille sähköpostisovelluksestasi.';

  @override
  String get profilePrivacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get addReceiptAction => 'Lisää kuitti';

  @override
  String get receiptPickFailed => 'Kuittia ei voitu ladata. Yritä uudelleen.';

  @override
  String get receiptPdfUnreadable => 'Tätä PDF-tiedostoa ei voitu avata. Se voi olla vioittunut tai salasanasuojattu.';

  @override
  String get receiptPdfTooLarge => 'PDF-tiedosto on liian suuri. Valitse alle 20 Mt:n tiedosto.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'PDF-tiedostosta lisätyt sivut: $added/$total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Päivitä Splyto';

  @override
  String get appUpdateRequiredBody => 'Tätä Splyton versiota ei enää tueta. Päivitä sovellus, jotta voit jatkaa sen käyttöä. Matkasi ja kulusi ovat tallessa.';

  @override
  String get appUpdateRecommendedBody => 'Splytosta on saatavilla uusi versio.';

  @override
  String get appUpdateRecommendedTitle => 'Päivitys saatavilla';

  @override
  String get appUpdateAction => 'Päivitä';

  @override
  String get appUpdateLaterAction => 'Myöhemmin';

  @override
  String get receiptPhotoAccessDenied => 'Salli Splytolle pääsy kameraan tai valokuvakirjastoon Asetuksissa ja yritä sitten uudelleen.';

  @override
  String get receiptPhotoLabel => 'Kuitin kuva';

  @override
  String get replaceReceiptAction => 'Korvaa kuitti';

  @override
  String get removeReceiptAction => 'Poista kuitti';

  @override
  String get restoreReceiptAction => 'Palauta edellinen kuitti';

  @override
  String get expenseSplitBetween => 'Jaa seuraavasti';

  @override
  String get expenseCustomSplit => 'Mukautettu jakaminen';

  @override
  String get expenseAdjustmentsLabel => 'Oikaisut';

  @override
  String get expenseAdjustmentFieldLabel => '+ tai −';

  @override
  String get expenseAdjustmentsHint => 'Lisää tai vähennä jokaiselle henkilölle. Loput jaetaan tasan.';

  @override
  String get expenseAdjustmentsMustFit => 'Oikaisut eivät voi ylittää kokonaissummaa, eikä kenenkään osuus voi olla alle nollan.';

  @override
  String get expenseItemsLabel => 'Tuotteet';

  @override
  String get expenseAddItem => 'Lisää tuote';

  @override
  String get expenseRemoveItem => 'Poista tuote';

  @override
  String get expenseItemName => 'Tuote';

  @override
  String get expenseItemExtra => 'Vero tai juomaraha';

  @override
  String get expenseItemsPeople => 'Henkilöt';

  @override
  String get expenseItemsEntered => 'Syötetty kuitista';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered / $total';
  }

  @override
  String get expenseItemList => 'Tuotelista';

  @override
  String expenseItemEach(String price) {
    return '$price / kpl';
  }

  @override
  String get expenseItemPriceEach => 'Kappalehinta';

  @override
  String get expenseItemQty => 'Määrä';

  @override
  String get expenseNextItem => 'Seuraava tuote';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Tuotteet $items + vero tai juomaraha $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Kuitin loppusummasta puuttuu $amount';
  }

  @override
  String expenseItemsOver(String amount) {
    return '$amount yli kuitin loppusumman';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jäljellä',
      one: '$count jäljellä',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count/$total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Jaettu: $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Ei vielä jaettu';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Kaikki tuotteet jaettu · $total';
  }

  @override
  String get expenseItemsExtraShort => 'Osuuksien mukaan';

  @override
  String get expenseItemShared => 'Jaettu';

  @override
  String expenseItemsTotal(String total) {
    return 'Tuotteet yhteensä: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Tuotteiden summan on oltava $total.';
  }

  @override
  String get tripGuestAddAction => 'Lisää henkilö ilman sovellusta';

  @override
  String get tripGuestNameLabel => 'Nimi';

  @override
  String get tripGuestAddHint => 'Henkilö ei tarvitse sovellusta. Sinä kirjaat, mitä hän maksoi, ja merkitset hänen maksunsa.';

  @override
  String get tripGuestBadge => 'Ilman sovellusta';

  @override
  String get tripGuestRenameAction => 'Muuta nimeä';

  @override
  String tripGuestAdded(String name) {
    return '$name lisätty';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Koko $amount jaettu';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Jäljellä jaettava summa: $amount';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount yli kokonaissumman';
  }

  @override
  String get profilePaymentSharingTitle => 'Jaa maksutavat matkoilleni';

  @override
  String get profilePaymentSharingDescription => 'Salli luomieni matkojen ja niiden matkojen, joihin liityn, hyväksyttyjen osallistujien nähdä maksutapani. Tämä koskee nykyisiä ja tulevia matkoja. Voit poistaa jakamisen käytöstä milloin tahansa estääksesi tietojen katselun jatkossa.';

  @override
  String get memberPaymentDetailsNotShared => 'Maksutapoja ei jaeta tai ne eivät ole tällä hetkellä käytettävissä.';

  @override
  String get homeTripInvitations => 'Matkakutsut';

  @override
  String get homeNoTripInvitations => 'Ei odottavia matkakutsuja';

  @override
  String get homeInvitationsLoadFailed => 'Kutsuja ei voitu ladata. Yritä uudelleen.';

  @override
  String get homeInvitationResponseFailed => 'Kutsuun ei voitu vastata. Yritä uudelleen.';

  @override
  String get homeTripShareFailed => 'Matkaa ei voitu jakaa. Yritä uudelleen.';

  @override
  String get settleStillToReceive => 'Vielä saamatta';

  @override
  String get settleStillToPay => 'Vielä maksamatta';

  @override
  String get settleStepReady => 'Valmiit';

  @override
  String get settleStepTripEnds => 'Matka päättyy';

  @override
  String get settleStepPay => 'Maksu';

  @override
  String get settleEstimateBadge => 'arvio';

  @override
  String get settleAddedAllMyExpenses => 'Lisäsin kaikki kuluni';

  @override
  String get settleToYou => 'Sinulle';

  @override
  String get settleYouPaySection => 'Sinä maksat';

  @override
  String get settleBetweenOthers => 'Muiden kesken';

  @override
  String get settlePaysYou => 'maksaa sinulle';

  @override
  String get settleYouPayRow => 'sinä maksat';

  @override
  String get settleRequestShort => 'Pyydä';

  @override
  String get settleRecordShort => 'Maksoin';

  @override
  String get memberHistoryPayment => 'Maksu';

  @override
  String get memberHistoryShare => 'osuus';

  @override
  String get memberHistorySent => 'lähetetty';

  @override
  String get memberHistoryReceived => 'vastaanotettu';

  @override
  String get memberPaymentsSent => 'Lähetetty';

  @override
  String get memberPaymentsReceived => 'Vastaanotettu';

  @override
  String get expenseReceiptChip => 'Kuitti';

  @override
  String get expenseTypeRestaurant => 'Ravintola';

  @override
  String get expenseTypeCafe => 'Kahvila';

  @override
  String get expenseTypeBar => 'Baari';

  @override
  String get expenseTypeFastFood => 'Pikaruoka';

  @override
  String get expenseTypeSnacks => 'Välipalat';

  @override
  String get expenseTypeTaxi => 'Taksi';

  @override
  String get expenseTypeFlight => 'Lento';

  @override
  String get expenseTypeTrain => 'Juna';

  @override
  String get expenseTypeBus => 'Bussi';

  @override
  String get expenseTypeCarRental => 'Vuokra-auto';

  @override
  String get expenseTypeFerry => 'Lautta';

  @override
  String get expenseTypePublicTransport => 'Joukkoliikenne';

  @override
  String get expenseTypeButton => 'Tyyppi';

  @override
  String get expenseTypeTitleFood => 'Ruoan tyyppi';

  @override
  String get expenseTypeTitleTransport => 'Kulkuneuvo';

  @override
  String get expenseTypeOptional => 'valinnainen';

  @override
  String get expenseTypeNoneFood => 'Pelkkä ruoka';

  @override
  String get expenseTypeNoneTransport => 'Pelkkä kuljetus';

  @override
  String get expenseTypeCustom => 'Oma tyyppi…';

  @override
  String get expenseTypeCustomHint => 'Oma tyyppisi';

  @override
  String get expenseTypeHotel => 'Hotelli';

  @override
  String get expenseTypeHostel => 'Hostelli';

  @override
  String get expenseTypeApartment => 'Huoneisto';

  @override
  String get expenseTypeCamping => 'Leirintä';

  @override
  String get expenseTypeTitleAccommodation => 'Majoituksen tyyppi';

  @override
  String get expenseTypeTitleActivities => 'Aktiviteetin tyyppi';

  @override
  String get expenseTypeTitleShopping => 'Ostoksen tyyppi';

  @override
  String get expenseTypeNoneAccommodation => 'Pelkkä majoitus';

  @override
  String get expenseTypeNoneActivities => 'Pelkkä aktiviteetti';

  @override
  String get expenseTypeNoneShopping => 'Pelkät ostokset';

  @override
  String memberHistoryPaid(String amount) {
    return 'maksettu $amount';
  }

  @override
  String get tripBudgetEnable => 'Aseta budjetti';

  @override
  String get tripBudgetSoloHint => 'Valinnainen kulutustavoite tälle matkalle.';

  @override
  String get tripBudgetGroupHint => 'Yksi jaettu budjetti koko ryhmälle.';

  @override
  String get tripBudgetAmount => 'Budjetin määrä';

  @override
  String get tripBudgetInvalid => 'Syötä summa väliltä 0,01–999999999,99, enintään kahden desimaalin tarkkuudella.';

  @override
  String get tripBudgetTitle => 'Matkan budjetti';

  @override
  String get tripBudgetGroupTitle => 'Ryhmän budjetti';

  @override
  String get tripBudgetRemaining => 'Jäljellä';

  @override
  String get tripBudgetOver => 'Yli budjetin';

  @override
  String get tripBudgetSpent => 'Käytetty';

  @override
  String get tripBudgetLimit => 'Budjetti';

  @override
  String get travelMapTitle => 'Matkakarttani';

  @override
  String get travelMapSubtitle => 'Käydyt paikat, juuri sinulle.';

  @override
  String get travelMapHere => 'Olen ollut täällä';

  @override
  String get travelMapAdd => 'Lisää paikka';

  @override
  String get travelMapSearch => 'Hae kaupunki ja maa';

  @override
  String get travelMapSearchAction => 'Haku';

  @override
  String get travelMapSearchHint => 'Esimerkiksi Lissabon, Portugali';

  @override
  String get travelMapEmpty => 'Seuraava muistosi alkaa tästä';

  @override
  String get travelMapEmptyBody => 'Lisää kaupunki, jossa olet käynyt, tai kirjaudu sisään nykyiseen sijaintiisi.';

  @override
  String get travelMapConfirm => 'Tallennetaanko tämä vierailu?';

  @override
  String get travelMapConfirmBody => 'Tarkista kaupunki ja päivämäärä ennen kuin tallennat ne yksityiselle kartallesi.';

  @override
  String get travelMapDate => 'Vierailupäivä';

  @override
  String get travelMapSave => 'Tallenna kartalleni';

  @override
  String get travelMapCancel => 'Peruuta';

  @override
  String get travelMapClose => 'Sulje';

  @override
  String get travelMapNoResults => 'Kaupunkia ei löytynyt. Kokeile lisätä maata hakuun.';

  @override
  String get travelMapLookupError => 'Kaupunkia ei löytynyt. Tarkista yhteytesi tai lisää paikka manuaalisesti.';

  @override
  String get travelMapDenied => 'Sijainnin käyttöoikeus on pois päältä. Voit silti lisätä kaupungin manuaalisesti.';

  @override
  String get travelMapDisabled => 'Ota sijaintipalvelut käyttöön tai lisää kaupunki manuaalisesti.';

  @override
  String get travelMapError => 'Matkakarttaa ei voitu ladata. Yritä uudelleen.';

  @override
  String get travelMapSaveError => 'Vierailua ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get travelMapUnavailable => 'Matkakartta vaatii palvelinpäivityksen.';

  @override
  String get travelMapOffline => 'Offline · tallennettujen paikkojen näyttäminen';

  @override
  String get travelMapRetry => 'Yritä uudelleen';

  @override
  String get travelMapDelete => 'Poista vierailu';

  @override
  String get travelMapDeleteConfirm => 'Poistetaanko tämä vierailu yksityiseltä kartaltasi?';

  @override
  String get travelMapFit => 'Näytä kaikki paikat';

  @override
  String get travelMapSaved => 'Käy tallennetussa';

  @override
  String get travelMapLimit => 'Karttasi on saavuttanut 1 000 käyntiä. Poista vanha käynti ennen uuden lisäämistä.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries maata',
      one: '$countries maa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities kaupunkia',
      one: '$cities kaupunki',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vierailua',
      one: '$count vierailu',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Kohteet (valinnainen)';

  @override
  String get travelAddDestination => 'Lisää määränpää';

  @override
  String get travelRemoveDestination => 'Poista määränpää';

  @override
  String get travelFromTrip => 'Matkan näkökulmasta';

  @override
  String get travelChooseTrip => 'Valitse matka';

  @override
  String get travelNoTrips => 'Matkoja ei ole vielä saatavilla. Voit lisätä paikan manuaalisesti.';

  @override
  String get travelAddToMap => 'Lisää kartalleni';

  @override
  String get travelTripConfirm => 'Tallenna vain paikat, joissa olet todella käynyt. Tämä lisää yksityisen muiston kartallesi.';

  @override
  String get travelVisitTitle => 'Otsikko (valinnainen)';

  @override
  String get travelAddPhoto => 'Lisää valokuva';

  @override
  String get travelChangePhoto => 'Vaihda valokuva';

  @override
  String get travelRemovePhoto => 'Poista valokuva';

  @override
  String get travelPhotoError => 'Tätä valokuvaa ei voitu valmistella. Valitse toinen.';

  @override
  String get travelEditVisit => 'Muokkaa vierailua';

  @override
  String get travelOpenTrip => 'Avoin matka';

  @override
  String get travelPreviousVisit => 'Edellinen vierailu';

  @override
  String get travelNextVisit => 'Seuraava vierailu';

  @override
  String get travelDuplicate => 'Tämä vierailu on jo kartallasi.';

  @override
  String get liveMapTitle => 'Reaaliaikainen kartta';

  @override
  String get liveShareTitle => 'Jaa sijaintini';

  @override
  String get liveShareShort => 'Matkan jäsenet näkevät, missä olet. Voit lopettaa milloin tahansa.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Näkyy $count jäsenelle matkalla $trip',
      one: 'Näkyy 1 jäsenelle matkalla $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Kuinka kauan';

  @override
  String liveSharingUntil(String time) {
    return 'Jaetaan klo $time asti, sitten jakaminen loppuu itsestään.';
  }

  @override
  String get liveStart => 'Aloita jakaminen';

  @override
  String get liveStop => 'Lopeta jakaminen';

  @override
  String get liveNotification => 'Sijaintisi jaetaan matkaseurueellesi. Avaa Splyto lopettaaksesi jakamisen.';

  @override
  String get livePermissionError => 'Salli sijainnin käyttö puhelimen asetuksissa, jotta voit jakaa sijaintisi.';

  @override
  String get liveStartError => 'Jakamista ei voitu aloittaa. Tarkista sijainnin käyttöoikeudet, internetyhteys sekä puhelimesi päivämäärä ja kellonaika.';

  @override
  String get liveStopPending => 'Päivitykset on keskeytetty. Odotetaan internetyhteyttä viimeisen sijaintisi poistamiseksi; se katoaa kartalta 2 minuutin kuluessa ilman päivityksiä.';

  @override
  String get liveSharing => 'jakaa sijaintia';

  @override
  String get liveUnavailable => 'Tätä reaaliaikaista karttaa ei ole saatavilla. Palaa matkaan ja päivitä sivu.';

  @override
  String get liveMapLoadError => 'Karttaa ei voitu ladata. Tarkista verkkoyhteytesi ja avaa kartta uudelleen.';

  @override
  String get liveLoadError => 'Sijainteja ei voitu päivittää. Vain viimeisimmät päivitykset näytetään.';

  @override
  String get liveFit => 'Näytä kaikki kartalla';

  @override
  String get liveEmpty => 'Kukaan ei vielä jaa viimeaikaista sijaintiaan.';

  @override
  String get liveRecent => 'Juuri päivitetty';

  @override
  String get liveLastKnown => 'Viimeksi päivitetty';

  @override
  String get liveAccuracy => 'Tarkkuus';

  @override
  String get liveUntil => 'Jakaminen kestää';

  @override
  String get liveOtherSession => 'Aloitettu toisessa istunnossa. Voit lopettaa sen täällä.';

  @override
  String get liveUpdatesPaused => 'Päivitykset keskeytetty. Tarkista sijainnin käyttöoikeudet ja internetyhteys.';

  @override
  String get livePrivateUntilShared => 'Sijaintisi pysyy yksityisenä, kunnes päätät jakaa sen.';

  @override
  String get activityEventExpenseCreated => 'lisäsi kulun';

  @override
  String get activityEventExpenseUpdated => 'päivitti kulun';

  @override
  String get activityEventExpenseDeleted => 'poisti kulun';

  @override
  String get activityEventExpenseCommentAdded => 'kommentoi kulua';

  @override
  String get activityEventTripCreated => 'loi matkan';

  @override
  String get activityEventTripUpdated => 'päivitti matkan tiedot';

  @override
  String get activityEventTripRenamed => 'nimesi matkan uudelleen';

  @override
  String get activityEventTripCurrencyChanged => 'vaihtoi matkan valuutan';

  @override
  String get activityEventTripPhotoChanged => 'vaihtoi matkan kuvan';

  @override
  String get activityEventTripBudgetChanged => 'muutti matkan budjettia';

  @override
  String get activityEventTripDestinationsChanged => 'muutti matkan kohteita';

  @override
  String get activityEventTripMembersAdded => 'lisäsi jäseniä';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'lähetti kutsuja: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'liittyi matkaan';

  @override
  String get activityEventTripInvitationDeclined => 'hylkäsi matkakutsun';

  @override
  String get activityEventTripInvitationRevoked => 'peruutti matkakutsun';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'poisti käyttäjän $name matkalta';
  }

  @override
  String get activityEventTripMemberLeft => 'poistui matkalta';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'muutti käyttäjän $name rooliksi $role';
  }

  @override
  String get activityEventTripMemberReady => 'ilmoitti olevansa valmis maksamaan';

  @override
  String get activityEventTripMemberNotReady => 'ilmoitti, ettei ole vielä valmis';

  @override
  String get activityEventTripAllMembersReady => 'Kaikki jäsenet ovat valmiita maksamaan';

  @override
  String get activityEventTripFinished => 'päätti matkan';

  @override
  String get activityEventTripSettled => 'Kaikki siirrot on vahvistettu, matkan maksut on selvitetty';

  @override
  String get activityEventSettlementMarkedSent => 'merkitsi siirron lähetetyksi';

  @override
  String get activityEventSettlementConfirmed => 'vahvisti siirron';

  @override
  String get activityEventSettlementSentCancelled => 'peruutti lähetetty-tilan';

  @override
  String get activityEventSettlementNotReceived => 'merkitsi siirron vastaanottamattomaksi';

  @override
  String get activityEventSettlementReminderSent => 'lähetti maksumuistutuksen';

  @override
  String get activityEventPaymentMarkedSent => 'kirjasi maksun';

  @override
  String get activityEventPaymentRequested => 'pyysi maksua';

  @override
  String get activityEventPaymentRequestMarkedSent => 'merkitsi pyydetyn maksun lähetetyksi';

  @override
  String get activityEventPaymentRequestCancelled => 'peruutti maksupyynnön';

  @override
  String get activityEventPaymentRequestDeclined => 'hylkäsi maksupyynnön';

  @override
  String get activityEventPaymentConfirmed => 'vahvisti maksun';

  @override
  String get activityEventPaymentCancelled => 'peruutti maksutapahtuman';

  @override
  String get activityEventPaymentNotReceived => 'merkitsi maksun vastaanottamattomaksi';

  @override
  String get activityEventUnknown => 'teki muutoksen';

  @override
  String get activityRoleAdmin => 'Järjestelmänvalvoja';

  @override
  String get accountDeleteTitle => 'Poista tili';

  @override
  String get accountDeleteIntro => 'Vahvista poistaminen sähköpostitse. Vahvistuksen jälkeen sitä ei voi perua.';

  @override
  String get accountDeleteReasonsHint => 'Syy (vapaaehtoinen)';

  @override
  String get accountDeleteReasonNotUsing => 'En enää tarvitse Splytoa matkoillani';

  @override
  String get accountDeleteReasonAnotherWay => 'Hallinnoin jaettuja kuluja toisella tavalla';

  @override
  String get accountDeleteReasonComplicated => 'Asioiden hoitaminen vaatii liikaa vaivaa';

  @override
  String get accountDeleteReasonTechnical => 'Olen kohdannut virheitä tai teknisiä ongelmia';

  @override
  String get accountDeleteReasonPrivacy => 'Haluaisin poistaa tilitietoni';

  @override
  String get accountDeleteReasonOther => 'Haluan poistaa tilini muusta syystä';

  @override
  String get accountDeletePasswordHint => 'Syötä nykyinen Splyto-salasanasi pyytääksesi vahvistussähköpostia. Tilisi on edelleen aktiivinen.';

  @override
  String get accountDeleteInboxTitle => 'Vielä yksi vaihe sähköpostilaatikossasi';

  @override
  String accountDeleteSentBody(String email) {
    return 'Vahvistuslinkki lähetetty osoitteeseen $email.';
  }

  @override
  String get accountDeleteSentHint => 'Tilisi pysyy aktiivisena, kunnes vahvistat poistamisen.';

  @override
  String get accountDeleteSending => 'Lähetetään vahvistussähköpostia';

  @override
  String get tripReportTitle => 'Matkaraportti';

  @override
  String get tripReportDetailedTitle => 'Yksityiskohtainen matkaraportti';

  @override
  String get tripReportDates => 'Päivät';

  @override
  String get tripReportDestinations => 'Kohteet';

  @override
  String get tripReportTotalSpent => 'Kulut yhteensä';

  @override
  String get tripReportExpenses => 'Kulut';

  @override
  String get tripReportYouPaid => 'Sinä maksoit';

  @override
  String get tripReportYourShare => 'Sinun osuutesi';

  @override
  String get tripReportYourBalance => 'Saldosi';

  @override
  String get tripReportYourSettlements => 'Maksujen selvitys';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Maksat: $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 maksaa sinulle';
  }

  @override
  String get tripReportStatus => 'Tila';

  @override
  String get tripReportStatusPending => 'Odottaa';

  @override
  String get tripReportStatusSent => 'Lähetetty';

  @override
  String get tripReportStatusConfirmed => 'Vahvistettu';

  @override
  String get tripReportNoSettlements => 'Sinulla ei ole mitään tilitettävää.';

  @override
  String get tripReportByCategory => 'Kulut luokittain';

  @override
  String get tripReportCategory => 'Luokka';

  @override
  String get tripReportAmount => 'Summa';

  @override
  String get tripReportMembers => 'Jäsenet';

  @override
  String get tripReportMember => 'Jäsen';

  @override
  String get tripReportPaid => 'Maksettu';

  @override
  String get tripReportShare => 'Osuus';

  @override
  String get tripReportBalance => 'Saldo';

  @override
  String get tripReportAllExpenses => 'Kaikki kulut';

  @override
  String get tripReportDate => 'Päivä';

  @override
  String get tripReportDescription => 'Kuvaus';

  @override
  String get tripReportPaidBy => 'Maksaja';

  @override
  String get tripReportOriginalAmount => 'Alkuperäinen summa';

  @override
  String get tripReportCurrency => 'Valuutta';

  @override
  String get tripReportRate => 'Kurssi';

  @override
  String get tripReportPayments => 'Maksut';

  @override
  String get tripReportFrom => 'Keneltä';

  @override
  String get tripReportTo => 'Kenelle';

  @override
  String get tripReportFooter => 'Luotu Splytolla';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Matkaraporttisi: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Matkaraporttisi on valmis';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Hei $arg1,';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return '$arg1 on päättynyt. Raporttisi on liitteenä PDF-tiedostona.';
  }

  @override
  String get tripReportEmailOptOut => 'Voit poistaa nämä sähköpostit käytöstä kohdassa Profiili, Ilmoitukset.';

  @override
  String get tripReportEmailSetting => 'Matkaraportti sähköpostiin';

  @override
  String get tripReportEmailSettingSubtitle => 'Saat PDF-yhteenvedon, kun matka päättyy.';

  @override
  String get tripExportAction => 'Vie matkan tiedot';

  @override
  String get tripExportPdf => 'Yksityiskohtainen PDF';

  @override
  String get tripExportCsv => 'Taulukko (CSV)';

  @override
  String get tripExportFailed => 'Vientiä ei voitu luoda. Yritä uudelleen.';

  @override
  String get yearSummaryTitle => 'Matkavuotesi';

  @override
  String get yearSummarySubtitle => 'Vuoden matkasi, paikkasi ja kulusi.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'Ei päättyneitä matkoja vuonna $arg1.';
  }

  @override
  String get yearSummaryLoadFailed => 'Matkavuottasi ei voitu ladata.';

  @override
  String get yearSummarySpending => 'Sinun kulusi';

  @override
  String get yearSummaryBiggestTrip => 'Suurin matka';

  @override
  String get yearSummaryTopCategory => 'Suurin luokka';

  @override
  String get yearSummaryTopCompanion => 'Eniten yhteisiä matkoja';

  @override
  String get yearSummaryPartial => 'Joitakin summia puuttuu, koska valuuttakurssia ei ollut saatavilla.';

  @override
  String get yearSummaryShareFailed => 'Kuvaa ei voitu jakaa.';

  @override
  String get yearSummaryRetry => 'Yritä uudelleen';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Matkavuotesi $year';
  }

  @override
  String get yearSummaryBannerHide => 'Piilota';

  @override
  String get yearSummaryBannerHidden => 'Piilotettu. Voit yhä avata sen Profiilista.';

  @override
  String get yearSummaryExpensesAdded => 'Lisätyt kulut';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'matkaa',
      one: 'matka',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'päivää',
      one: 'päivä',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'maata',
      one: 'maa',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kaupunkia',
      one: 'kaupunki',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Hyvää uutta vuotta $year';
  }

  @override
  String get yearSummaryShareAction => 'Jaa vuoteni';

  @override
  String get notificationCommentAddedTitle => 'Uusi kommentti kuluusi';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name kommentoi kulua \"$note\".';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name kommentoi kuluasi.';
  }

  @override
  String get profilePushCommentsTitle => 'Kommentit ja maininnat';

  @override
  String get profilePushCommentsSubtitle => 'Uudet kommentit kuluihisi ja sinua koskevat maininnat';

  @override
  String get profilePushTripInvitesTitle => 'Matkakutsut ja jäsenet';

  @override
  String get profilePushTripInvitesSubtitle => 'Kutsut sekä matkaan liittyvät tai siitä lähtevät henkilöt';

  @override
  String get profilePushTripStatusTitle => 'Matkan tila';

  @override
  String get profilePushTripStatusSubtitle => 'Matka päättynyt ja valmis tilitettäväksi';

  @override
  String get profilePushPaymentRequestsTitle => 'Maksupyynnöt';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Sinulle lähetetyt, hylätyt tai perutut pyynnöt';

  @override
  String get profilePushPaymentsTitle => 'Maksut';

  @override
  String get profilePushPaymentsSubtitle => 'Lähetetyiksi, vahvistetuiksi tai saapumattomiksi merkityt maksut';

  @override
  String get profilePushRemindersTitle => 'Muistutukset';

  @override
  String get profilePushRemindersSubtitle => 'Muistutukset maksamattomista summista';

  @override
  String get notificationLiveLocationTitle => 'Reaaliaikainen sijainti jaettu';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name alkoi jakaa reaaliaikaista sijaintiaan matkalla \"$trip\".';
  }

  @override
  String get profilePushLocationTitle => 'Reaaliaikainen sijainti';

  @override
  String get profilePushLocationSubtitle => 'Kun joku matkalla alkaa jakaa sijaintiaan';

  @override
  String get expenseSplitMethodTitle => 'Jakotapa';

  @override
  String get expenseSplitExactHint => 'Syötä, mitä kukin maksaa';

  @override
  String get expenseSplitPercentHint => 'Kukin maksaa prosenttiosuuden';

  @override
  String get expenseSplitSharesHint => 'Jaa osiin, esim. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'Tasan, plus tai miinus henkilöä kohden';

  @override
  String get expenseSplitItemsHint => 'Kukin maksaa omat tuotteensa';

  @override
  String get tripsSearchFriends => 'Hae ystäviä';

  @override
  String get expenseSplitEvenly => 'Jaa tasan';

  @override
  String expensePaidByName(Object name) {
    return '$name maksoi';
  }

  @override
  String get workspaceChooseCategory => 'Valitse luokka';

  @override
  String get workspaceExpenseFilters => 'Kulujen suodattimet';

  @override
  String get workspaceClearFilters => 'Tyhjennä suodattimet';

  @override
  String get workspaceFiltersLoadedHint => 'Suodattimet koskevat ladattuja kuluja. Lataa lisää, jotta myös vanhemmat kulut tulevat mukaan.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Muuta tai tyhjennä suodattimet nähdäksesi kaikki ladatut kulut.';

  @override
  String get receiptAiFillAction => 'Täytä kuitista';

  @override
  String get receiptAiReading => 'Luetaan kuittia…';

  @override
  String get receiptAiFailed => 'Kuittia ei voitu lukea. Voit lisätä tuotteet itse.';

  @override
  String get receiptAiNotReceipt => 'Tämä kuva ei näytä kuitilta.';

  @override
  String get receiptAiNoItems => 'Kuitista ei löytynyt tuotteita.';

  @override
  String get receiptAiTotalsMismatch => 'Summat eivät täsmää, tarkista tuotteet.';

  @override
  String get receiptAiCheckItems => 'Joitakin rivejä oli vaikea lukea, tarkista ne.';

  @override
  String get receiptAiNoticeTitle => 'Luetaanko kuitti tekoälyllä?';

  @override
  String get expenseItemsAddFirst => 'Lisää ensin tuotteet ja valitse sitten, kuka otti mitäkin.';

  @override
  String get quickSplitFromAction => 'Pikajaosta';

  @override
  String get quickSplitFromTitle => 'Lisää pikajako';

  @override
  String get quickSplitNoneLoaded => 'Pikajakoja ei voitu ladata. Yritä uudelleen.';

  @override
  String get quickSplitUnfitOnlyYou => 'Siinä olet vain sinä';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return 'Käyttäjällä $name ei ole SPLYTO-tiliä';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name ei ole tällä matkalla';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name ja $count muuta eivät ole tällä matkalla',
      one: '$name ja 1 muu eivät ole tällä matkalla',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Ei voi lisätä tälle matkalle';

  @override
  String get expenseSplitAmountFirst => 'Syötä ensin summa tai valitse ”Tuotteet”.';

  @override
  String get tripExportPdfAfterFinish => 'PDF-vienti on käytettävissä, kun olet päättänyt matkan.';

  @override
  String get yearSummarySeasonNotice => 'Edellisen vuoden yhteenveto on saatavilla 1. tammikuuta–31. maaliskuuta.';

  @override
  String get expenseItemsClearAll => 'Poista kaikki tuotteet';

  @override
  String get receiptRetakePhoto => 'Ota uudelleen';

  @override
  String get expenseSplitPersonal => 'Henkilökohtainen';

  @override
  String get expenseSplitPersonalHint => 'Vain maksajalle. Ei kuulu matkan kokonaissummaan eikä velkoihin.';

  @override
  String get expenseFilterOnlyPersonal => 'Vain henkilökohtaiset';

  @override
  String get expensePersonalLabel => 'Henkilökohtainen kulu';

  @override
  String get expenseLockedPersonal => 'Henkilökohtainen kulu';

  @override
  String get expensePersonalNoDebts => 'Ei vaikuta velkoihin';

  @override
  String get expenseLockedExplain => 'Vain sen lisännyt henkilö voi avata sen.';

  @override
  String get expensePersonalDetailsNote => 'Henkilökohtainen: ei kuulu matkan kokonaissummaan eikä velkoihin. Muut näkevät vain summan.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Henkilökohtaiset $personal · Yhteensä käytetty $total';
  }

  @override
  String get analyticsNoType => 'Ei tyyppiä';

  @override
  String get memberStillToSettle => 'Vielä selvitettävää';

  @override
  String get memberSettlePaysYou => 'Maksaa sinulle';

  @override
  String memberSettlePaysName(String name) {
    return 'Maksaa: $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Saa sinulta';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Saa henkilöltä $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'lisäsi henkilön $name (ilman sovellusta)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'lisäsi henkilön ilman sovellusta';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'nimesi henkilön $previous uudelleen: $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'nimesi henkilön ilman sovellusta uudelleen';

  @override
  String activityChangedParts(String parts) {
    return 'muutettu: $parts';
  }

  @override
  String get activityChangePayer => 'maksaja';

  @override
  String get activityChangeCategory => 'luokka';

  @override
  String get activityChangeNote => 'muistiinpano';

  @override
  String get activityChangeDate => 'päivämäärä';

  @override
  String get activityChangeSplit => 'jako';

  @override
  String get activityChangeReceipt => 'kuitti';
}
