// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get homeFirstTrip => 'Il tuo primo viaggio';

  @override
  String get homeYourShareAllTrips => 'La tua quota per tutti i viaggi';

  @override
  String get homeAllTime => 'Sempre';

  @override
  String get homeShareByCurrencyTitle => 'La tua quota per valuta';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Convertito in $currency al cambio di ogni spesa';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viaggi',
      one: '1 viaggio',
    );
    return '$_temp0';
  }

  @override
  String get homeShareByCurrencyTotal => 'Totale';

  @override
  String get homeSolo => 'In solitaria';

  @override
  String homePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '$count persona',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Azioni relative al viaggio: $name';
  }

  @override
  String get homeNoActiveTrips => 'Nessun viaggio attivo';

  @override
  String get homeNoArchivedTrips => 'Nessun viaggio archiviato';

  @override
  String get homeLoadingTrips => 'Caricamento dei tuoi viaggi';

  @override
  String get homeLoadErrorTitle => 'Impossibile caricare i tuoi viaggi';

  @override
  String get homeLoadErrorBody => 'Si prega di riprovare tra qualche istante.';

  @override
  String get homeOfflineTitle => 'Sei offline';

  @override
  String get homeOfflineNoData => 'I tuoi viaggi non sono ancora disponibili su questo dispositivo.';

  @override
  String get homeOfflineCached => 'Offline. Visualizzazione dei viaggi salvati.';

  @override
  String get homeRefreshError => 'Impossibile aggiornare. Vengono visualizzati i viaggi caricati in precedenza.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Condividi i miei dati di pagamento salvati con $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Solo mentre questa richiesta è in attesa di pagamento. L’annullamento della richiesta interrompe l’accesso.';

  @override
  String get paymentDetailsUnavailable => 'I dettagli di pagamento non sono disponibili. Connettiti a Internet e verifica che la richiesta sia ancora aperta.';

  @override
  String get paymentDetailsRetry => 'Riprova';

  @override
  String get tripModeSolo => 'Solo io';

  @override
  String get tripModeGroup => 'Con altri';

  @override
  String get premiumFree => 'Gratuito';

  @override
  String get premiumStatusUnavailable => 'Stato del piano non disponibile';

  @override
  String premiumGrantedUntil(String date) {
    return 'Abbonamento Premium concesso fino al $date';
  }

  @override
  String get premiumBillingNotActive => 'Nessun abbonamento attivo';

  @override
  String get premiumRefreshStatus => 'Aggiorna lo stato del piano';

  @override
  String get activeStatus => 'Attivo';

  @override
  String get activeTrips => 'Viaggi attivi';

  @override
  String get addAction => 'Aggiungi';

  @override
  String get addExpenseTitle => 'Aggiungi una spesa';

  @override
  String get addExpensesAction => 'Aggiungi spese';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inviti inviati',
      one: '$count invito inviato',
    );
    return '$_temp0.';
  }

  @override
  String get tripInvitationDeclined => 'Invito al viaggio rifiutato.';

  @override
  String get tripInviteAction => 'Invita';

  @override
  String get tripInvitationsPending => 'In attesa di risposta';

  @override
  String get tripInvitationsRetry => 'Inviti non disponibili. Riprova';

  @override
  String get tripInvitationRevoke => 'Annulla invito';

  @override
  String get tripInvitationRevokeFailed => 'Impossibile annullare l’invito. Riprova.';

  @override
  String get tripInvitationBody => 'Sei stato invitato a un viaggio. Apri l’invito per rispondere.';

  @override
  String get allFilter => 'Tutto';

  @override
  String get allTrips => 'Tutti i viaggi';

  @override
  String get amountLabel => 'Importo';

  @override
  String get amountMustBeGreaterThanZero => 'L’importo deve essere maggiore di 0.';

  @override
  String get appearance => 'Aspetto';

  @override
  String get archivedStatus => 'Archiviato';

  @override
  String get authSubtitleLogin => 'Dividi le spese di viaggio con gli amici';

  @override
  String get authSubtitleRegister => 'Crea un account e inizia a dividere le spese dei viaggi';

  @override
  String get cancelAction => 'Annulla';

  @override
  String get chooseReceiptFile => 'Scegli il file della ricevuta';

  @override
  String get completeAccountSetupDescription => 'Imposta la tua e-mail e la password per completare la creazione del tuo account.';

  @override
  String get completeAccountSetupTitle => 'Completa la configurazione dell’account';

  @override
  String get confirmReceivedAction => 'Conferma ricezione';

  @override
  String get confirmedAllSettlementsArchived => 'Tutti i pagamenti confermati. Viaggio archiviato.';

  @override
  String get confirmedAsReceived => 'Ricevuto e confermato.';

  @override
  String get couldNotOpenReceiptLink => 'Impossibile aprire il link della ricevuta.';

  @override
  String get createAction => 'Crea';

  @override
  String get createNewTripTitle => 'Crea un nuovo viaggio';

  @override
  String get createTripAction => 'Crea viaggio';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date -  Creato da $creator';
  }

  @override
  String get currentReceiptAttached => 'In allegato la ricevuta attuale.';

  @override
  String get dateLabel => 'Data';

  @override
  String get dateMustMatchFormat => 'La data deve essere nel formato YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Data sconosciuta';

  @override
  String get deleteAction => 'Elimina';

  @override
  String get deleteExpenseConfirmQuestion => 'Eliminare questa spesa?';

  @override
  String get deleteExpenseTitle => 'Elimina spesa';

  @override
  String get editExpenseConfirmTitle => 'Salvare le modifiche alle spese?';

  @override
  String get editExpenseConfirmText => 'Questo aggiornerà i saldi di tutti i partecipanti al viaggio.';

  @override
  String get doneStatus => 'Fatto';

  @override
  String get editAction => 'Modifica';

  @override
  String get editExpenseTitle => 'Modifica spesa';

  @override
  String get emailAddressLabel => 'Indirizzo e-mail';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailRequired => 'L’indirizzo e-mail è obbligatorio.';

  @override
  String get enterValidExactAmounts => 'Inserire importi validi ed esatti per tutti i partecipanti.';

  @override
  String get enterValidPercentages => 'Inserire percentuali valide per tutti i partecipanti.';

  @override
  String get equalSplitLabel => 'Divisione in parti uguali';

  @override
  String get exactAmountsLabel => 'Importi esatti';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'La somma esatta delle quote deve essere pari a $amount.';
  }

  @override
  String get expenseAdded => 'Spesa aggiunta.';

  @override
  String get expenseDeleted => 'Spesa eliminata.';

  @override
  String get expenseCommentsTitle => 'Commenti';

  @override
  String get expenseNoComments => 'Nessun commento per ora.';

  @override
  String get expenseAddCommentHint => 'Aggiungi un commento...';

  @override
  String get expenseCommentSend => 'Invia';

  @override
  String get expenseMentionNoMatches => 'Nessun membro corrispondente';

  @override
  String get expenseMentionMembersLabel => 'Membri del viaggio da menzionare';

  @override
  String get expenseDeleteCommentTitle => 'Eliminare il commento?';

  @override
  String get expenseUpdated => 'Spesa aggiornata.';

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese',
      one: '$count spesa',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Spese';

  @override
  String get failedToCreateTrip => 'Impossibile creare il viaggio.';

  @override
  String get finishSoloTripConfirmationText => 'Vuoi concludere questo viaggio e spostarlo nel tuo archivio? Le tue spese rimarranno visibili.';

  @override
  String get soloTripArchived => 'Viaggio terminato e archiviato.';

  @override
  String get finishTripSyncPending => 'Sincronizza le modifiche in sospeso prima di concludere questo viaggio.';

  @override
  String get finishTripAction => 'Concludi il viaggio';

  @override
  String get finishTripConfirmationText => 'Concludere questo viaggio e avviare i conteggi?';

  @override
  String get finishTripStartSettlementsAction => 'Concludi e avvia i conteggi';

  @override
  String get finishTripTitle => 'Concludi il viaggio';

  @override
  String get forgotPassword => 'Hai dimenticato la password?';

  @override
  String get profileSetPassword => 'Imposta password';

  @override
  String get profileManagePassword => 'Imposta o modifica password';

  @override
  String get profilePasswordByEmail => 'Imposta la password tramite e-mail';

  @override
  String get passwordEmailBackToProfile => 'Torna al profilo';

  @override
  String get forgotPasswordSuccessMessage => 'Se esiste un account con questo indirizzo e-mail, abbiamo inviato un link per reimpostare la password.';

  @override
  String get passwordResetSentTitle => 'Controlla la posta in arrivo';

  @override
  String get passwordResetSentHint => 'Il link è valido per 1 ora. Se non vedi l’e-mail, controlla la cartella spam.';

  @override
  String get forgotPasswordTitle => 'Reimposta password';

  @override
  String get generateTurnAction => 'Estrai la prossima persona';

  @override
  String get hasAccountQuestion => 'Hai già un account?';

  @override
  String get iSentAction => 'Ho inviato';

  @override
  String get invalidEmailFormat => 'Formato e-mail non valido.';

  @override
  String get languageAction => 'Lingua';

  @override
  String get languageEnglish => 'Inglese';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageSystemSubtitle => 'Usa la lingua del dispositivo';

  @override
  String get logInButton => 'Accedi';

  @override
  String get logOutButton => 'Esci';

  @override
  String get logoutFromDeviceQuestion => 'Disconnettersi da questo dispositivo?';

  @override
  String get logoutRevocationUnconfirmed => 'Disconnessione da questo dispositivo. Impossibile confermare la revoca della sessione sul server.';

  @override
  String get markedAsSent => 'Contrassegnato come inviato.';

  @override
  String get markSettlementSentConfirmTitle => 'Contrassegnare il trasferimento come inviato?';

  @override
  String get markSettlementSentConfirmText => 'Utilizzare questa opzione solo dopo aver effettivamente inviato il pagamento. Al destinatario verrà chiesto di confermare.';

  @override
  String get settlementCancelSentAction => 'Contrassegna come non inviato';

  @override
  String get settlementCancelSentConfirmTitle => 'Annullare lo stato “inviato”?';

  @override
  String get settlementCancelSentConfirmText => 'In questo modo il trasferimento tornerà allo stato \"in sospeso\" e il destinatario ne verrà informato.';

  @override
  String get settlementSentCancelled => 'Il trasferimento è stato riportato allo stato “in sospeso”.';

  @override
  String get settlementNotReceivedAction => 'Non ho ricevuto questo messaggio';

  @override
  String get settlementNotReceivedConfirmTitle => 'Segnalare il pagamento non ricevuto?';

  @override
  String get settlementNotReceivedConfirmText => 'In questo modo il trasferimento tornerà allo stato \"in sospeso\" e il pagatore ne verrà informato.';

  @override
  String get settlementMarkedNotReceived => 'Contrassegnato come non ricevuto.';

  @override
  String get confirmSettlementReceivedConfirmTitle => 'Hai ricevuto la conferma?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Conferma solo dopo che il denaro è visibile sul tuo conto. Questa azione potrebbe completare il regolamento.';

  @override
  String get membersLabel => 'Membri';

  @override
  String moreCount(Object count) {
    return '+ $count altri';
  }

  @override
  String get fullNameHint => 'Mario Rossi';

  @override
  String get fullNameLabel => 'Nome completo';

  @override
  String get fullNameValidation => 'Inserisci nome e cognome (almeno 2 caratteri ciascuno).';

  @override
  String get navActivities => 'Statistiche';

  @override
  String get navBalances => 'Saldi';

  @override
  String get navExpenses => 'Spese';

  @override
  String get navFriends => 'Amici';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profilo';

  @override
  String get newPasswordLabel => 'Nuova password';

  @override
  String get noAccountQuestion => 'Non hai ancora un account?';

  @override
  String get noBalancesYet => 'Non ci sono ancora saldi.';

  @override
  String get noChangesToSave => 'Nessuna modifica da salvare.';

  @override
  String get noExpensesYet => 'Non ci sono ancora spese.';

  @override
  String get noInternetDeleteQueued => 'Nessuna connessione a Internet. Elimina dalla coda.';

  @override
  String get noInternetExpenseQueued => 'Nessuna connessione a Internet. Spesa in coda.';

  @override
  String get noInternetUpdateQueued => 'Nessuna connessione a Internet. Aggiornamento in coda.';

  @override
  String get noNewMembersAdded => 'Queste persone sono già membri o hanno inviti in sospeso.';

  @override
  String get notificationsToday => 'Oggi';

  @override
  String get notificationsEmptyBody => 'Qui appariranno gli aggiornamenti relativi a viaggi, spese e amici.';

  @override
  String get notificationsCached => 'Offline — visualizzazione delle notifiche salvate.';

  @override
  String get notificationsRefreshFailed => 'Impossibile aggiornare. Vengono visualizzate le notifiche caricate in precedenza.';

  @override
  String get notificationsJustNow => 'Proprio ora';

  @override
  String notificationsMinutesAgo(int count) {
    return '$count min fa';
  }

  @override
  String notificationsHoursAgo(int count) {
    return '$count h fa';
  }

  @override
  String get notificationsUnread => 'Non letto';

  @override
  String get noNotificationsYet => 'Non ci sono ancora notifiche.';

  @override
  String get noPicksYet => 'Nessuna selezione per ora.';

  @override
  String get noSettlements => 'Nessun saldo dei conti';

  @override
  String get noTripDataLoaded => 'Nessun dato relativo al viaggio caricato.';

  @override
  String get notSetValue => 'Non impostato';

  @override
  String get noteHint => 'Cena, taxi, biglietti...';

  @override
  String get noteLabel => 'Nota';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'La nota deve contenere al massimo $max caratteri.';
  }

  @override
  String get notificationFallbackTitle => 'Notifica';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name ha aggiunto una spesa';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name ti ha inviato $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name vuole essere tuo amico';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name ora è tuo amico';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name ti ha menzionato';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name ha commentato';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Invito a $trip';
  }

  @override
  String get notificationAnswerReceived => 'Ricevuto';

  @override
  String get notificationAnswerNotReceived => 'Non ricevuto';

  @override
  String get notificationAnswerAccepted => 'Accettato';

  @override
  String get notificationAnswerDeclined => 'Rifiutato';

  @override
  String get notificationFriendInviteTitle => 'Richiesta di amicizia';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name ti ha inviato un invito di amicizia.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Hai ricevuto un invito da un amico.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Invito accettato';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name ha accettato il tuo invito di amicizia.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Il tuo invito è stato accettato.';

  @override
  String get notificationTripAddedTitle => 'Aggiunto al viaggio';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name ti ha aggiunto al viaggio \"$trip\".';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Sei stato aggiunto al viaggio \"$trip\".';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Sei stato aggiunto a un viaggio.';

  @override
  String get notificationExpenseAddedTitle => 'Aggiunta una nuova spesa';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name ha aggiunto una spesa di $amount in \"$trip\".';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name ha aggiunto una spesa di $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'È stata aggiunta una nuova spesa.';

  @override
  String get notificationCommentMentionTitle => 'Sei stato menzionato in un commento';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name ti ha menzionato in un commento su \"$note\".';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name ti ha menzionato in un commento.';
  }

  @override
  String get notificationTripFinishedTitle => 'Viaggio terminato';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name ha completato \"$trip\". I pagamenti sono pronti.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name ha completato \"$trip\". Il viaggio è stato archiviato.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '«$trip» è stato completato.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Lo stato del viaggio è stato aggiornato.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Membro contrassegnato come pronto';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name è pronto per partecipare a \"$trip\".';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Un membro è pronto a partecipare a “$trip”.';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Un membro è pronto a saldare.';

  @override
  String get notificationTripReadyToSettleTitle => 'Tutti i membri sono pronti';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Tutti i membri sono contrassegnati come pronti in «$trip». È possibile avviare i conteggi.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Tutti i membri sono pronti. È possibile avviare i conteggi.';

  @override
  String get notificationSettlementReminderTitle => 'Promemoria di regolamento';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor ha ricordato a $target di contrassegnare $amount come inviato.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor ha ricordato a $target di confermare la ricezione di $amount.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Hai ricevuto un promemoria di pagamento.';

  @override
  String get notificationPaymentReminderTitle => 'Promemoria di pagamento';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Promemoria: si prega di contrassegnare $amount come inviato a $target in \"$trip\".';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Promemoria: si prega di contrassegnare il pagamento come inviato.';

  @override
  String get notificationConfirmationReminderTitle => 'Promemoria di conferma';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Promemoria: si prega di confermare la ricezione di $amount da $payer in \"$trip\".';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Promemoria: si prega di confermare la ricezione del pagamento.';

  @override
  String get notificationTripStartsTomorrowTitle => 'Il viaggio inizia domani';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '“$trip” inizia domani.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Il tuo viaggio inizia domani.';

  @override
  String get notificationQuickSplitAddedTitle => 'Divisione rapida';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name ti ha aggiunto a una divisione rapida: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name ti ha aggiunto a una divisione rapida di $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Sei stato aggiunto a una divisione rapida.';

  @override
  String get notificationSettlementSentTitle => 'Bonifico contrassegnato come inviato';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name ha contrassegnato $amount come inviato a te.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Un bonifico è stato contrassegnato come inviato.';

  @override
  String get notificationSettlementConfirmedTitle => 'Bonifico confermato';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name ha confermato di aver ricevuto $amount da te.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'È stato confermato un trasferimento.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifiche in sospeso',
      one: '$count modifica in sospeso',
    );
    return 'Coda offline: $_temp0';
  }

  @override
  String get syncAllSynced => 'Tutto sincronizzato';

  @override
  String syncChangesWaiting(Object count) {
    return '$count in attesa di sincronizzazione';
  }

  @override
  String get offlineQueueStatus => 'Coda offline';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get onlineStatus => 'Online';

  @override
  String get onlyCreatorCanFinishTrip => 'Solo il creatore del viaggio può concludere il viaggio.';

  @override
  String get openLabel => 'Apri';

  @override
  String get openReceiptAction => 'Apri scontrino';

  @override
  String get paidByLabel => 'Pagato da';

  @override
  String get paidLabel => 'A pagamento';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordComplexityValidation => 'La password deve includere 1 lettera maiuscola, 1 numero e 1 simbolo.';

  @override
  String get passwordMinLength => 'La password deve contenere almeno 8 caratteri.';

  @override
  String get passwordMinLengthShort => 'La password deve essere composta da almeno 6 caratteri.';

  @override
  String get passwordsDoNotMatch => 'Le password non corrispondono.';

  @override
  String payerName(Object name) {
    return '$name (pagatore)';
  }

  @override
  String get percentLabel => 'Percentuale';

  @override
  String get percentagesLabel => 'Percentuali';

  @override
  String get pickAtLeastOneParticipant => 'Scegli almeno un partecipante.';

  @override
  String get pickMembersGenerateTurn => 'Scegli i partecipanti ed estrai la prossima persona.';

  @override
  String pickedCycleCompleted(Object name) {
    return 'Selezionato $name. Ciclo completato.';
  }

  @override
  String pickedUser(Object name) {
    return 'Selezionato $name.';
  }

  @override
  String get profileRefreshCachedData => 'Impossibile aggiornare il profilo. Vengono visualizzati i dati memorizzati nella cache.';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get profileUpdated => 'Profilo aggiornato.';

  @override
  String get takePhotoAction => 'Fai una foto';

  @override
  String get chooseFromLibraryAction => 'Scegli dalla Libreria';

  @override
  String get removeAvatarAction => 'Rimuovi l’avatar';

  @override
  String get avatarUpdatedMessage => 'Avatar aggiornato.';

  @override
  String get avatarRemovedMessage => 'Avatar rimosso.';

  @override
  String get avatarFileTooLarge => 'Il file dell’avatar è troppo grande (max 5 MB).';

  @override
  String get avatarPickFailed => 'Impossibile caricare l’immagine dell’avatar.';

  @override
  String get queueAddExpense => 'Aggiungi una spesa';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'In coda: aggiungi spesa $amount';
  }

  @override
  String get queueDeleteExpense => 'Elimina spesa';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'In coda: elimina la spesa n. $id';
  }

  @override
  String get queuePendingStatus => 'In coda in sospeso';

  @override
  String get queueUpdateExpense => 'Aggiorna le spese';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'In coda: aggiorna la spesa n. $id';
  }

  @override
  String get queuedChange => 'Modifiche in coda';

  @override
  String queuedChangesTitle(Object count) {
    return 'Modifiche in coda ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Ciclo $cycleNo, prelievo $drawNo - $remaining rimanenti';
  }

  @override
  String get receiptFallbackName => 'scontrino';

  @override
  String get receiptLinkInvalid => 'Il link alla ricevuta non è valido.';

  @override
  String get recentPicksTitle => 'Ultime estrazioni';

  @override
  String get repeatNewPasswordLabel => 'Ripeti la nuova password';

  @override
  String get repeatPasswordLabel => 'Ripeti la password';

  @override
  String get requestFailedTryAgain => 'Richiesta non riuscita. Riprovare.';

  @override
  String get retryAction => 'Riprova';

  @override
  String get backToLoginAction => 'Torna alla pagina di accesso';

  @override
  String get saveAction => 'Salva';

  @override
  String get saveCredentialsButton => 'Salva le credenziali';

  @override
  String get sendResetLinkButton => 'Invia link di reimpostazione';

  @override
  String get selectedPeopleLabel => 'Persone selezionate';

  @override
  String get savingButton => 'Salvataggio in corso...';

  @override
  String get selectAtLeastTwoMembers => 'Selezionare almeno due membri.';

  @override
  String get selectedLabel => 'Selezionato';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settledLabel => 'Saldato';

  @override
  String get settledStatus => 'Saldato';

  @override
  String get settlements => 'Saldi dei conti';

  @override
  String get settlingStatus => 'Regolamento';

  @override
  String get shareUnit => 'quota';

  @override
  String get sharesLabel => 'Quote';

  @override
  String get signUpButton => 'Registrati';

  @override
  String get splitBreakdownTitle => 'Ripartizione delle spese';

  @override
  String get splitHintEqual => 'Dividere equamente tra i partecipanti selezionati.';

  @override
  String get splitLabel => 'Spalato';

  @override
  String get splitModeLabel => 'Modalità Split';

  @override
  String get statusConfirmed => 'Confermato';

  @override
  String get statusPending => 'In sospeso';

  @override
  String get statusSent => 'Inviato';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trasferimenti suggeriti',
      one: '$count trasferimento suggerito',
    );
    return '$_temp0';
  }

  @override
  String get syncNowAction => 'Sincronizza ora';

  @override
  String get syncingStatus => 'Sincronizzazione';

  @override
  String get themeModeDark => 'Scuro';

  @override
  String get themeModeLight => 'Chiaro';

  @override
  String get themeModeSystem => 'Sistema';

  @override
  String get themeModeSystemSubtitle => 'Utilizzare l’aspetto del dispositivo';

  @override
  String get totalLabel => 'Totale';

  @override
  String get travelerFallbackName => 'Viaggiatore';

  @override
  String get tripAlreadyClosed => 'Viaggio già concluso.';

  @override
  String get tripArchivedReadOnly => 'Il viaggio viene archiviato. Modalità di sola lettura.';

  @override
  String get tripClosedExpenseEditingDisabled => 'Il viaggio è chiuso. La modifica delle spese è disabilitata.';

  @override
  String get tripClosedExpensesReadOnly => 'Il viaggio è chiuso. Le spese sono di sola lettura.';

  @override
  String get tripClosedRandomDisabled => 'Il viaggio è chiuso. L’estrazione casuale è disabilitata.';

  @override
  String tripCreated(Object name) {
    return 'Viaggio «$name» creato.';
  }

  @override
  String get tripFinished => 'Viaggio terminato.';

  @override
  String get tripFinishedCompleteSettlements => 'Il viaggio è terminato. Completa i pagamenti tra i partecipanti.';

  @override
  String get tripFinishedSettlementStarted => 'Viaggio terminato. Avviata la liquidazione.';

  @override
  String get tripFullySettledArchived => 'Viaggio completamente saldato e archiviato.';

  @override
  String get tripNameHint => 'Viaggio sciistico in Austria';

  @override
  String get tripNameLabel => 'Nome del viaggio';

  @override
  String get tripNameLengthValidation => 'Il nome del viaggio deve contenere almeno 2 caratteri.';

  @override
  String get tripTitleShort => 'Viaggio';

  @override
  String tripWithId(Object id) {
    return 'Viaggio n. $id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Errore imprevisto durante il caricamento del profilo';

  @override
  String get unexpectedErrorLoadingTripData => 'Errore imprevisto durante il caricamento dei dati del viaggio';

  @override
  String get unexpectedErrorLoadingTrips => 'Errore imprevisto durante il caricamento dei viaggi';

  @override
  String get unexpectedErrorSavingChanges => 'Errore imprevisto durante il salvataggio delle modifiche';

  @override
  String get unexpectedErrorSavingCredentials => 'Errore imprevisto durante il salvataggio delle credenziali';

  @override
  String get unexpectedErrorUpdatingProfile => 'Errore imprevisto durante l’aggiornamento del profilo';

  @override
  String get unknownLabel => 'Sconosciuto';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aggiornamenti non letti',
      one: '$count aggiornamento non letto',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Manca l’argomento relativo al percorso del viaggio.';

  @override
  String userWithId(Object id) {
    return 'Utente $id';
  }

  @override
  String get youLabel => 'Tu';

  @override
  String get yourShare => 'La tua parte';

  @override
  String get yourTrips => 'I tuoi viaggi';

  @override
  String get homeYourActiveTrips => 'I tuoi viaggi attivi';

  @override
  String get quickSplitsTitle => 'Divisioni rapide';

  @override
  String get homeYourQuickSplits => 'Le tue divisioni rapide';

  @override
  String get quickSplitLabel => 'Divisione rapida';

  @override
  String get quickSplitTargetHint => 'Senza viaggio';

  @override
  String get expenseTargetTitle => 'Aggiungi a';

  @override
  String get expenseTargetChange => 'cambia';

  @override
  String get quickSplitSplitAction => 'Dividi';

  @override
  String get quickSplitAddPerson => 'Aggiungi';

  @override
  String get quickSplitAddPersonTitle => 'Aggiungi qualcuno';

  @override
  String get quickSplitNameHint => 'Nome (senza app)';

  @override
  String get quickSplitFriendsFailed => 'Impossibile caricare gli amici. Puoi comunque aggiungere un nome.';

  @override
  String get quickSplitNeedTwoPeople => 'Aggiungi almeno un\'altra persona.';

  @override
  String get quickSplitShareResult => 'Condividi il risultato';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Totale $amount, pagato da $name';
  }

  @override
  String get quickSplitShareFailed => 'Condivisione non riuscita.';

  @override
  String get quickSplitShareLinkTitle => 'Condividi un link';

  @override
  String get quickSplitShareLinkBody => 'Chiunque abbia il link vedrà questo conto: chi ha pagato e la quota di ognuno. Non serve l\'app. Il link vale 90 giorni.';

  @override
  String get quickSplitShareIncludeReceipt => 'Includi la foto dello scontrino';

  @override
  String get quickSplitShareLinkAction => 'Condividi link';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Condiviso tramite link fino al $date';
  }

  @override
  String get quickSplitStopSharing => 'Interrompi condivisione';

  @override
  String get quickSplitStopSharingDone => 'Il link non funziona più.';

  @override
  String get quickSplitStopSharingFailed => 'Impossibile interrompere la condivisione.';

  @override
  String quickSplitPaidBy(String name) {
    return 'pagato da $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'su $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'la tua parte $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Aggiungi a un viaggio';

  @override
  String get quickSplitAddToTripHint => 'Diventa una spesa del viaggio';

  @override
  String get quickSplitStillListed => 'Aggiunta al viaggio, ma è ancora nelle divisioni rapide.';

  @override
  String get quickSplitDeleteTitle => 'Eliminare la divisione rapida?';

  @override
  String get quickSplitDeleteMessage => 'Scompare per tutte le persone coinvolte.';

  @override
  String get quickSplitDeleted => 'Divisione rapida eliminata';

  @override
  String get quickSplitsEmpty => 'Qui compaiono le divisioni rapide di cui fai parte.';

  @override
  String get quickSplitsLoadFailed => 'Impossibile caricare le divisioni rapide.';

  @override
  String get quickSplitsOffline => 'Le divisioni rapide richiedono internet.';

  @override
  String get quickSplitsShowMore => 'Mostra altro';

  @override
  String get receiptButtonTooltip => 'Scansiona o scegli uno scontrino';

  @override
  String get homeYourArchivedTrips => 'I tuoi viaggi archiviati';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Accesso Apple non riuscito. Riprova.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Accesso con Google non riuscito. Riprova.';

  @override
  String get authIntroCreateAccount => 'Crea il tuo account.';

  @override
  String get authErrorInvalidCredentials => 'E-mail o password non corretti.';

  @override
  String get authErrorTooManyAttempts => 'Troppi tentativi. Attendi qualche minuto e riprova.';

  @override
  String get authErrorNoConnection => 'Nessuna connessione a internet. Controlla la connessione e riprova.';

  @override
  String get authErrorRegistrationConflict => 'Questa e-mail è già associata a un account. Accedi o reimposta la password.';

  @override
  String get authPasswordRulesHint => 'Almeno 8 caratteri, con una lettera maiuscola, un numero e un simbolo.';

  @override
  String get authFullNameLettersOnly => 'Usa solo lettere, spazi, trattini e apostrofi nel nome.';

  @override
  String get authPasswordRequired => 'Inserisci la password.';

  @override
  String authLegalNotice(String terms, String privacy) {
    return 'Continuando, accetti i $terms. La nostra $privacy spiega come trattiamo i tuoi dati.';
  }

  @override
  String get authLegalTermsLink => 'Termini di utilizzo';

  @override
  String get authLegalPrivacyLink => 'Informativa sulla privacy';

  @override
  String get profileTermsOfUse => 'Termini di utilizzo';

  @override
  String get authShowPassword => 'Mostra password';

  @override
  String get authHidePassword => 'Nascondi password';

  @override
  String get authIntroContinueGoogle => 'Continua con Google';

  @override
  String get authIntroContinueApple => 'Continua con Apple';

  @override
  String get authIntroAlreadyHaveAccount => 'Hai già un account? ';

  @override
  String get authIntroSignIn => 'Accedi';

  @override
  String get authIntroSignUpWithEmail => 'Registrati con l’e-mail';

  @override
  String get authIntroOr => 'OPPURE';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'L\'accesso tramite Google non ha restituito un token ID.';

  @override
  String get authAppleSignAvailableIosDevices => 'L’accesso con Apple è disponibile sui dispositivi iOS.';

  @override
  String get authAppleSignNotAvailableDevice => 'L’accesso con Apple non è disponibile su questo dispositivo.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'L’accesso con Apple non ha restituito un token di identità.';

  @override
  String get authCancel => 'Annulla';

  @override
  String get authSendLink => 'Invia link';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'L’indirizzo e-mail non è verificato. Inserisci il tuo indirizzo e-mail per richiedere il link di verifica.';

  @override
  String get authEmailNotVerified => 'Indirizzo e-mail non verificato';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return 'Inviare il link di verifica a $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Link di verifica inviato. Controlla la tua e-mail.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'Impossibile inviare il link di verifica. Riprova.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'E-mail di verifica inviata. Verifica il tuo indirizzo e-mail prima di effettuare l’accesso.';

  @override
  String get authVerifyEmail => 'Verifica il tuo indirizzo e-mail';

  @override
  String get authEmailLabel => 'E-mail:';

  @override
  String get authClose => 'Chiudi';

  @override
  String get authResendLink => 'Invia nuovamente il link';

  @override
  String get profileAppSettingsSectionTitle => 'IMPOSTAZIONI DELL’APP';

  @override
  String get profileEmailVerified => 'Verificata';

  @override
  String get profileEmailNotVerified => 'Non verificata';

  @override
  String get profileEmailSendVerification => 'Invia link';

  @override
  String get profileEmailVerificationSent => 'Email di verifica inviata. Controlla la posta in arrivo.';

  @override
  String get profileAccountSectionTitle => 'ACCOUNT';

  @override
  String get profileChangePhoto => 'Modifica la foto del profilo';

  @override
  String get profileUploadingPhoto => 'Caricamento della foto…';

  @override
  String get profileAppearance => 'Aspetto';

  @override
  String get profileLanguage => 'Lingua';

  @override
  String get profileAppBanners => 'Banner all’interno dell’app';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Mostra i nuovi banner di notifica all’interno dell’app';

  @override
  String get profilePushNotificationsTitle => 'Notifiche push';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Notifiche sul telefono relative a spese, amici, viaggi e liquidazioni';

  @override
  String get profileContactUs => 'Contattaci';

  @override
  String get profileRateSplyto => 'Valuta Splyto';

  @override
  String get profileAccountAndSecurity => 'Account e sicurezza';

  @override
  String get profileHelpTitle => 'Aiuto';

  @override
  String get profileChangePassword => 'Cambia password';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'L’azione di valutazione del negozio verrà collegata nella fase successiva.';

  @override
  String get profileFailedSaveNotificationSettings => 'Impossibile salvare le impostazioni delle notifiche.';

  @override
  String get profilePushNotificationsSectionTitle => 'NOTIFICHE PUSH';

  @override
  String get profileInAppBannersSectionTitle => 'BANNER NELL’APP';

  @override
  String get profileInAppTripMemberAddedTitle => 'Membro aggiunto al viaggio';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Promemoria automatico di regolamento';

  @override
  String get profileExpenseUpdates => 'Aggiornamenti sulle spese';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Notifiche relative alle spese aggiunte sul telefono';

  @override
  String get profileFriendInvites => 'Inviti da parte di amici';

  @override
  String get profileFriendRequestResponseNotifications => 'Notifiche relative alle richieste di amicizia e alle risposte';

  @override
  String get profileTripUpdates => 'Aggiornamenti sul viaggio';

  @override
  String get profileSettlementUpdates => 'Aggiornamenti sui pagamenti';

  @override
  String get profileRemoveImage => 'Rimuovi immagine';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Per modificare la password è necessario un indirizzo e-mail valido associato all’account. Contatta l’assistenza se il tuo indirizzo e-mail manca o è errato.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'Impossibile inviare il link di cancellazione. Riprovare.';

  @override
  String get profileEditOverviewCurrency => 'La tua valuta';

  @override
  String get profileEditPaymentMethod => 'Metodo di pagamento';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Bonifico bancario, Revolut, PayPal.me';

  @override
  String get profileEditBackProfile => 'Torna al profilo';

  @override
  String get profileEditPasswordUpdated => 'Password aggiornata.';

  @override
  String get profileEditFailedUpdatePassword => 'Impossibile aggiornare la password.';

  @override
  String profileEditEmail(Object email) {
    return 'Account: $email';
  }

  @override
  String get profileEditSearchCurrency => 'Cerca valuta';

  @override
  String get profileEditNoCurrenciesFound => 'Nessuna valuta trovata';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'La tua quota nella Home viene sommata anche in questa valuta e i nuovi viaggi partono da essa.';

  @override
  String get profileEditPaymentInfoUpdated => 'Informazioni di pagamento aggiornate.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'Impossibile salvare le informazioni di pagamento. Riprova.';

  @override
  String get profileEditCurrentPassword => 'Password attuale';

  @override
  String get profileEditBankTransferIbanSwift => 'Bonifico bancario (IBAN / SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN + SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag / revolut.me';

  @override
  String get profileEditPaypalMeLink => 'link paypal.me';

  @override
  String get profileEditChoosePaymentMethod => 'Scegli il metodo di pagamento';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'Per i bonifici nel Regno Unito, il codice di identificazione della banca deve essere di 6 cifre e il numero di conto di 8 cifre.';

  @override
  String get profileEditPaymentInfo => 'Informazioni sui pagamenti';

  @override
  String get profileEditSaveDetails => 'Salva i dettagli';

  @override
  String get profileEditBankRegion => 'Area bancaria';

  @override
  String get profileEditEurope => 'Europa';

  @override
  String get profileEditSortCode => 'Codice di identificazione della banca';

  @override
  String get profileEditExample112233 => 'Esempio: 112233';

  @override
  String get profileEditNumber => 'Numero di conto';

  @override
  String get profileEdit8Digits => '8 cifre';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'Per i bonifici nazionali nel Regno Unito, utilizzare il codice di ordinamento + il numero di conto.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Esempio: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 o 11 caratteri';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'Il nome del titolare del conto viene ricavato dal nome completo presente nel profilo.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'Revtag';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/username o nome utente';

  @override
  String get profileEditRevolut => 'Revolut';

  @override
  String get profileEditPaypalMe => 'PayPal.me';

  @override
  String get profileEditWise => 'Wise';

  @override
  String get profileEditWisePayUsername => 'wise.com/pay/me/username';

  @override
  String get profileEditUk => 'Regno Unito';

  @override
  String get profileEditIbanLabel => 'IBAN';

  @override
  String get profileEditBicSwiftLabel => 'BIC / SWIFT';

  @override
  String get profileEditRevolutMe => 'Revolut.me';

  @override
  String get imageCropperAdjustAvatar => 'Modifica l’avatar';

  @override
  String get imageCropperAdjustTripImage => 'Modifica l’immagine del viaggio';

  @override
  String get imageCropRotate => 'Ruota foto';

  @override
  String get imageCropReset => 'Reimposta ritaglio';

  @override
  String get imageCropEditAction => 'Modifica ritaglio';

  @override
  String get imageCropZoomIn => 'Ingrandisci';

  @override
  String get imageCropZoomOut => 'Riduci';

  @override
  String get imageCropZoomOnly => 'È stata salvata solo la versione ritagliata di questa foto, quindi puoi solo ingrandirla.';

  @override
  String get imageCropLoadFailed => 'Impossibile aprire questa foto.';

  @override
  String get imageCropSaveFailed => 'Impossibile salvare il nuovo ritaglio. Riprova.';

  @override
  String get imageCropChanged => 'Questa foto è stata modificata nel frattempo. Chiudi questa schermata e riaprila.';

  @override
  String get copyAction => 'Copia';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'Sterlina britannica';

  @override
  String get currencyNameChf => 'Franco svizzero';

  @override
  String get currencyNameNok => 'Corona norvegese';

  @override
  String get currencyNameSek => 'Corona svedese';

  @override
  String get currencyNameDkk => 'Corona danese';

  @override
  String get currencyNamePln => 'Zloty polacco';

  @override
  String get currencyNameCzk => 'Corona ceca';

  @override
  String get currencyNameHuf => 'Forint ungherese';

  @override
  String get currencyNameRon => 'Leu rumeno';

  @override
  String get currencyNameBgn => 'Lev bulgaro';

  @override
  String get currencyNameIsk => 'Corona islandese';

  @override
  String get currencyNameAll => 'Lek albanese';

  @override
  String get currencyNameBam => 'Bosnia-Erzegovina Mark';

  @override
  String get currencyNameByn => 'Rublo bielorusso';

  @override
  String get currencyNameMdl => 'Leu moldavo';

  @override
  String get currencyNameMkd => 'Denar macedone';

  @override
  String get currencyNameRsd => 'Dinar serbo';

  @override
  String get currencyNameUah => 'Grivna ucraina';

  @override
  String get currencyNameGel => 'Lari georgiano';

  @override
  String get currencyNameTry => 'Lira turca';

  @override
  String get currencyNameUsd => 'Dollaro statunitense';

  @override
  String get currencyNameJpy => 'Yen giapponese';

  @override
  String get currencyNameCny => 'Yuan cinese';

  @override
  String get currencyNameCad => 'Dollaro canadese';

  @override
  String get currencyNameAud => 'Dollaro australiano';

  @override
  String get currencyNameRub => 'Rublo russo';

  @override
  String get currencyNameMxn => 'Peso messicano';

  @override
  String get currencyNameBrl => 'Real brasiliano';

  @override
  String get currencyNameArs => 'Peso argentino';

  @override
  String get currencyNameClp => 'Peso cileno';

  @override
  String get currencyNameCop => 'Peso colombiano';

  @override
  String get currencyNamePen => 'Sol peruviano';

  @override
  String get currencyNameUyu => 'Peso uruguayano';

  @override
  String get currencyNameBob => 'Boliviano';

  @override
  String get currencyNamePyg => 'Guaraní paraguayano';

  @override
  String get currencyNameCrc => 'Colón costaricano';

  @override
  String get currencyNameDop => 'Peso dominicano';

  @override
  String get currencyNameGtq => 'Quetzal guatemalteco';

  @override
  String get currencyNamePab => 'Balboa panamense';

  @override
  String get currencyNameHnl => 'Lempira honduregna';

  @override
  String get currencyNameNio => 'Córdoba nicaraguense';

  @override
  String get currencyNameJmd => 'Dollaro giamaicano';

  @override
  String get currencyNameBbd => 'Dollaro di Barbados';

  @override
  String get currencyNameBsd => 'Dollaro delle Bahamas';

  @override
  String get currencyNameTtd => 'Dollaro di Trinidad e Tobago';

  @override
  String get currencyNameXcd => 'Dollaro dei Caraibi orientali';

  @override
  String get currencyNameBzd => 'Dollaro del Belize';

  @override
  String get currencyNameAwg => 'Fiorino di Aruba';

  @override
  String get currencyNameBmd => 'Dollaro delle Bermuda';

  @override
  String get currencyNameKyd => 'Dollaro delle Isole Cayman';

  @override
  String get currencyNameKrw => 'Won sudcoreano';

  @override
  String get currencyNameInr => 'Rupia indiana';

  @override
  String get currencyNameThb => 'Baht thailandese';

  @override
  String get currencyNameVnd => 'Dong vietnamita';

  @override
  String get currencyNameIdr => 'Rupia indonesiana';

  @override
  String get currencyNameMyr => 'Ringgit malese';

  @override
  String get currencyNameSgd => 'Dollaro di Singapore';

  @override
  String get currencyNamePhp => 'Peso filippino';

  @override
  String get currencyNameHkd => 'Dollaro di Hong Kong';

  @override
  String get currencyNameTwd => 'Nuovo dollaro taiwanese';

  @override
  String get currencyNameLkr => 'Rupia di Sri Lanka';

  @override
  String get currencyNameNpr => 'Rupia nepalese';

  @override
  String get currencyNameBdt => 'Taka bangladese';

  @override
  String get currencyNamePkr => 'Rupia pakistana';

  @override
  String get currencyNameKhr => 'Riel cambogiano';

  @override
  String get currencyNameLak => 'Kip laotiano';

  @override
  String get currencyNameMmk => 'Kyat di Myanmar';

  @override
  String get currencyNameMnt => 'Tugrik mongolo';

  @override
  String get currencyNameMop => 'Pataca di Macao';

  @override
  String get currencyNameBnd => 'Dollaro del Brunei';

  @override
  String get currencyNameMvr => 'Rufiyaa delle Maldive';

  @override
  String get currencyNameBtn => 'Ngultrum bhutanese';

  @override
  String get currencyNameKzt => 'Tenge kazako';

  @override
  String get currencyNameUzs => 'Sum uzbeco';

  @override
  String get currencyNameKgs => 'Som kirghiso';

  @override
  String get currencyNameTjs => 'Somoni tagiko';

  @override
  String get currencyNameAzn => 'Manat azero';

  @override
  String get currencyNameAmd => 'Dram armeno';

  @override
  String get currencyNameAed => 'Dirham degli Emirati Arabi Uniti';

  @override
  String get currencyNameSar => 'Riyal saudita';

  @override
  String get currencyNameQar => 'Rial qatariano';

  @override
  String get currencyNameOmr => 'Rial omanita';

  @override
  String get currencyNameKwd => 'Dinaro kuwaitiano';

  @override
  String get currencyNameBhd => 'Dinaro del Bahrein';

  @override
  String get currencyNameJod => 'Dinaro giordano';

  @override
  String get currencyNameIls => 'Nuovo siclo israeliano';

  @override
  String get currencyNameLbp => 'Lira libanese';

  @override
  String get currencyNameIqd => 'Dinaro iracheno';

  @override
  String get currencyNameZar => 'Rand sudafricano';

  @override
  String get currencyNameEgp => 'Sterlina egiziana';

  @override
  String get currencyNameMad => 'Dirham marocchino';

  @override
  String get currencyNameTnd => 'Dinaro tunisino';

  @override
  String get currencyNameDzd => 'Dinaro algerino';

  @override
  String get currencyNameKes => 'Scellino keniota';

  @override
  String get currencyNameTzs => 'Scellino della Tanzania';

  @override
  String get currencyNameUgx => 'Scellino ugandese';

  @override
  String get currencyNameRwf => 'Franco ruandese';

  @override
  String get currencyNameEtb => 'Birr etiope';

  @override
  String get currencyNameGhs => 'Cedi ghanese';

  @override
  String get currencyNameNgn => 'Naira nigeriana';

  @override
  String get currencyNameXof => 'Franco CFA BCEAO';

  @override
  String get currencyNameXaf => 'Franco CFA BEAC';

  @override
  String get currencyNameMur => 'Rupia mauriziana';

  @override
  String get currencyNameScr => 'Rupia delle Seychelles';

  @override
  String get currencyNameNad => 'Dollaro namibiano';

  @override
  String get currencyNameBwp => 'Pula del Botswana';

  @override
  String get currencyNameZmw => 'Kwacha zambiano';

  @override
  String get currencyNameMzn => 'Metical mozambicano';

  @override
  String get currencyNameAoa => 'Kwanza angolano';

  @override
  String get currencyNameMga => 'Ariary malgascio';

  @override
  String get currencyNameCve => 'Escudo capoverdiano';

  @override
  String get currencyNameGmd => 'Dalasi gambiano';

  @override
  String get currencyNameNzd => 'Dollaro neozelandese';

  @override
  String get currencyNameFjd => 'Dollaro delle Figi';

  @override
  String get currencyNameXpf => 'Franco CFP';

  @override
  String get currencyNameWst => 'Tala samoano';

  @override
  String get currencyNameVuv => 'Vatu di Vanuatu';

  @override
  String get currencyNameTop => 'Paʻanga tongano';

  @override
  String get currencyNamePgk => 'Kina papuana';

  @override
  String get expenseCategoryFood => 'Ristorazione';

  @override
  String get expenseCategoryGroceries => 'Spesa alimentare';

  @override
  String get expenseCategoryFuel => 'Carburante';

  @override
  String get expenseCategoryTransport => 'Trasporti';

  @override
  String get expenseCategoryAccommodation => 'Alloggio';

  @override
  String get expenseCategoryActivities => 'Attività';

  @override
  String get expenseCategoryTickets => 'Biglietti';

  @override
  String get expenseCategoryShopping => 'Shopping';

  @override
  String get expenseCategoryParty => 'Festa';

  @override
  String get expenseCategoryParking => 'Parcheggio';

  @override
  String get expenseCategoryOther => 'Altro';

  @override
  String get shellTripAlreadyInListOpened => 'Il viaggio è già nella tua lista. L’abbiamo aperto per te.';

  @override
  String get shellJoinedTripFromInviteLink => 'Ha aderito al viaggio tramite il link di invito.';

  @override
  String get shellFailedToOpenInviteLink => 'Impossibile aprire il link di invito.';

  @override
  String get shellFailedToOpenFriendLink => 'Impossibile aprire il link dell’amico.';

  @override
  String get shellTripInviteTitle => 'Invito al viaggio';

  @override
  String get shellNoAction => 'No';

  @override
  String get shellYesAction => 'Sì';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Solo il creatore del viaggio può eliminare questo viaggio.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'È possibile eliminare solo i viaggi attivi.';

  @override
  String get shellTripDeleted => 'Viaggio eliminato.';

  @override
  String get shellFailedToDeleteTrip => 'Impossibile eliminare il viaggio.';

  @override
  String get shellFailedToLoadNotifications => 'Impossibile caricare le notifiche.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Nuova notifica: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'Impossibile aggiornare le notifiche.';

  @override
  String get shellMarkAllAsReadAction => 'Contrassegna tutto come letto';

  @override
  String get shellEarlierSection => 'Precedente';

  @override
  String get shellShowMoreEarlierAction => 'Mostra di più in precedenza';

  @override
  String get shellLoadingMore => 'Caricamento in corso...';

  @override
  String get shellLoadMoreNotificationsAction => 'Carica altre notifiche';

  @override
  String get shellTripNoLongerAvailable => 'Questo viaggio non è più disponibile.';

  @override
  String get shellFailedToOpenTrip => 'Impossibile aprire il viaggio.';

  @override
  String get pushExpenseNotFound => 'Questa spesa non è più nel viaggio.';

  @override
  String get shellYesterday => 'Ieri';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Sei già membro di \"$tripName\". Vuoi aprire questo viaggio adesso?\n\nInvitato da: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return 'Vuoi partecipare al viaggio \"$tripName\"?\n\nInvitato da: $inviterName';
  }

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Viaggio creato, ma caricamento dell’immagine non riuscito.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Viaggio creato, ma caricamento dell’immagine non riuscito: $arg1';
  }

  @override
  String get tripsLoadMore => 'Carica altro';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return 'Eliminare «$arg1»? Ciò è consentito solo prima che vengano aggiunte spese.';
  }

  @override
  String get tripsFrom => 'Da';

  @override
  String get tripsSelectDate => 'Seleziona la data';

  @override
  String get tripsTo => 'A';

  @override
  String get tripsMainCurrency => 'Valuta principale';

  @override
  String get tripsSelectStartDate => 'Scegli quando inizia il viaggio.';

  @override
  String get tripsEndDateOptional => 'Facoltativo';

  @override
  String get tripsClearEndDate => 'Rimuovi data di fine';

  @override
  String get workspaceTripMembers => 'Partecipanti al viaggio';

  @override
  String get workspaceFailedToLoadFriends => 'Impossibile caricare gli amici.';

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'Nessun amico disponibile. Aggiungi prima degli amici.';

  @override
  String get workspaceSettle => 'Concludi';

  @override
  String get workspaceOwesToTheGroup => 'Debito nei confronti del gruppo';

  @override
  String get workspaceOpenFlow => 'Dettagli';

  @override
  String get workspaceReadyToSettle => 'Pronti per il saldo';

  @override
  String get workspaceIMReady => 'Sono pronto';

  @override
  String get workspaceGetsBackFromTheGroup => 'Deve ricevere denaro dal gruppo';

  @override
  String get workspaceSettledWithTheGroup => 'Concordato con il gruppo';

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Tutti i membri devono contrassegnarsi come pronti prima di avviare i conteggi.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Ti sei contrassegnato come pronto per il pagamento.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Il contrassegno «Pronto per il saldo» è stato rimosso.';

  @override
  String get workspaceReminderSent => 'Promemoria inviato.';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Solo il creatore del viaggio può modificare questo viaggio.';

  @override
  String get workspaceTripUpdated => 'Viaggio aggiornato.';

  @override
  String get workspaceFailedToUpdateTrip => 'Impossibile aggiornare il viaggio.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Nessuna connessione a Internet. La spesa verrà salvata senza l’immagine della ricevuta.';

  @override
  String get workspaceRandomPicker => 'Selezione casuale';

  @override
  String get workspaceCurrency => 'Valuta';

  @override
  String get workspaceCategory => 'Categoria';

  @override
  String get workspaceCustomCategory => 'Categoria personalizzata';

  @override
  String get workspaceApartmentRentParkingEtc => 'Affitto dell’appartamento, parcheggio, ecc.';

  @override
  String get workspaceEnterACustomCategory => 'Inserisci una categoria personalizzata.';

  @override
  String get workspacePickAnExpenseCategory => 'Scegli una categoria di spesa.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'La categoria deve contenere almeno 2 caratteri.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'La categoria deve contenere al massimo 64 caratteri.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'La ripartizione percentuale deve ammontare complessivamente al 100%.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'Il numero di quote deve essere maggiore di 0 per ogni partecipante.';

  @override
  String get workspaceMemberProfile => 'Profilo del membro';

  @override
  String get workspaceTripOwner => 'Organizzatore del viaggio';

  @override
  String get workspaceMember => 'Membro';

  @override
  String get workspaceReadyForSettlement => 'Pronti per il regolamento';

  @override
  String get workspaceNotReadyForSettlement => 'Non pronto per il regolamento';

  @override
  String get workspaceBankDetails => 'Dati bancari';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'L’IBAN e i dettagli relativi ai pagamenti saranno aggiunti qui in un prossimo aggiornamento.';

  @override
  String get workspacePaymentDetails => 'Dettagli di pagamento';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Questo membro non ha ancora aggiunto i dettagli per il pagamento.';

  @override
  String get workspaceBankTransfer => 'Bonifico bancario';

  @override
  String get workspaceHolder => 'Titolare';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'Impossibile aprire il link di pagamento.';

  @override
  String get workspaceTripActivity => 'Attività del viaggio';

  @override
  String get workspacePaidExpenses => 'Spese pagate';

  @override
  String get workspacePaidTotal => 'Totale pagato';

  @override
  String get workspaceInvolvedIn => 'Coinvolti in';

  @override
  String get workspaceCurrentTrip => 'Viaggio in corso';

  @override
  String get workspaceCommonTrips => 'Viaggi in comune';

  @override
  String get workspaceLoadingCommonTrips => 'Caricamento dei viaggi in comune…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Nessun viaggio in comune per ora.';

  @override
  String get workspaceLoadingMoreExpenses => 'Caricamento di altre spese in corso...';

  @override
  String get workspaceTripFinished => 'Viaggio terminato';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'I pagamenti sono sbloccati per questo viaggio.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Completa il viaggio per avviare i conteggi.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 ha contrassegnato il trasferimento come inviato.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'In attesa che $arg1 contrassegni come pagato.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 ha confermato la ricezione del pagamento.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'In attesa della conferma da parte di $arg1.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Tutti i conteggi relativi al viaggio sono stati completati integralmente.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Stato finale dopo la conferma di tutti i trasferimenti.';

  @override
  String get workspaceSettlementFlow => 'Flusso di regolamento';

  @override
  String get workspaceActions => 'Azioni';

  @override
  String get workspaceQuickPay => 'Pagamento rapido';

  @override
  String get workspacePayWithRevolut => 'Paga con Revolut';

  @override
  String get workspacePayWithPaypal => 'Paga con PayPal';

  @override
  String get workspacePayWithWise => 'Paga con Wise';

  @override
  String get workspaceTransferIsConfirmed => 'Il trasferimento è confermato.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'In attesa che l’altro membro completi il passaggio successivo.';

  @override
  String get workspaceSendReminder => 'Invia promemoria';

  @override
  String get workspaceInProgress => 'In corso';

  @override
  String get workspaceNoRecentActivityYet => 'Nessuna attività recente al momento.';

  @override
  String get workspaceUnknownTime => 'Ora sconosciuta';

  @override
  String get workspaceJustNow => 'Proprio ora';

  @override
  String workspaceMinAgo(Object arg1) {
    return '$arg1 min fa';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return '$arg1 h fa';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return '$arg1 g fa';
  }

  @override
  String get friendsRemoveFriend => 'Rimuovi amico';

  @override
  String get friendsRemoveThisFriend => 'Rimuovere questo amico?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 verrà rimosso dalla tua lista di amici. Potrai aggiungerlo nuovamente in un secondo momento.';
  }

  @override
  String get friendsContinue => 'Continua';

  @override
  String get friendsFriendRemoved => 'Amico rimosso.';

  @override
  String get friendsCouldNotRemoveFriend => 'Impossibile rimuovere un amico.';

  @override
  String get friendsFriendProfile => 'Profilo dell’amico';

  @override
  String get friendsMoreActions => 'Altre azioni';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Questo amico non ha ancora aggiunto i dettagli per il pagamento.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'Impossibile caricare i viaggi in comune al momento.';

  @override
  String friendsMembers(Object arg1) {
    return 'Membri: $arg1';
  }

  @override
  String get friendsRequests => 'Richieste';

  @override
  String get friendsIncomingRequestSubtitle => 'vuole diventare amico';

  @override
  String get friendsOutgoingInviteSubtitle => 'Invito inviato';

  @override
  String get friendsNoPendingActivity => 'Nessuna richiesta di amicizia';

  @override
  String get friendsDecline => 'Rifiuta';

  @override
  String get friendsAccept => 'Accetta';

  @override
  String get friendsNoFriendsYet => 'Non hai ancora amici';

  @override
  String get friendsUser => 'Utente';

  @override
  String get friendsScanQr => 'Scansiona il codice QR';

  @override
  String get friendsMyQr => 'Il mio QR';

  @override
  String get friendsScanFriendQrTitle => 'Scansiona il QR code di un amico';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Inserisci il codice QR dell’amico all’interno della cornice';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Tenere il codice QR all’interno dell’inquadratura';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return 'Aggiungere $arg1 come amico?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 riceverà la tua richiesta di amicizia.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return 'Accettare la richiesta di amicizia di $arg1?';
  }

  @override
  String get friendsMyFriendQrTitle => 'My Friend QR';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Aggiungimi su Splyto.';

  @override
  String get friendsTripSplitFriendCode => 'Link amico Splyto';

  @override
  String get shareAction => 'Condividi';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'Il codice QR non è un codice amico valido.';

  @override
  String get friendsYouCannotAddYourself => 'Non è possibile aggiungersi autonomamente.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Questo utente è già presente nella tua lista degli amici.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'L’invito a questo utente è già stato inviato.';

  @override
  String get friendsFriendRequestProcessed => 'Richiesta di amicizia elaborata.';

  @override
  String get friendsFailedToProcessFriendQr => 'Impossibile elaborare il QR dell’amico.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'Impossibile caricare il tuo profilo utente.';

  @override
  String get friendsMyProfile => 'Il mio profilo';

  @override
  String get friendsFriendAdded => 'Amico aggiunto.';

  @override
  String get friendsRequestDeclined => 'Richiesta respinta.';

  @override
  String get friendsFailedToUpdateRequest => 'Impossibile aggiornare la richiesta.';

  @override
  String get friendsKeep => 'Mantieni';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Invito a $arg1 annullato.';
  }

  @override
  String get friendsFailedToCancelInvite => 'Impossibile annullare l’invito.';

  @override
  String get analyticsDailySpending => 'Spese giornaliere';

  @override
  String get analyticsByCategory => 'Per categoria';

  @override
  String get friendsAddFriend => 'Aggiungi amico';

  @override
  String get friendsInviteAction => 'Invita';

  @override
  String get paymentHolderNameCopied => 'Nome del titolare copiato.';

  @override
  String get paymentIbanCopied => 'IBAN copiato.';

  @override
  String get paymentSwiftCopied => 'SWIFT copiato.';

  @override
  String get paymentRevtagCopied => 'Revtag copiato.';

  @override
  String get paymentCouldNotCopyToClipboard => 'Impossibile copiare negli appunti.';

  @override
  String get paymentCopied => 'Copiato.';

  @override
  String get paymentRequestAction => 'Richiedi il pagamento';

  @override
  String get paymentRecordAction => 'Registrazione del pagamento';

  @override
  String get paymentRequestSheetTitle => 'Richiedi il pagamento';

  @override
  String get paymentRecordSheetTitle => 'Registrazione del pagamento';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Chiedi a $arg1 di pagare l’importo che ti deve attualmente.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Utilizza questa funzione dopo aver pagato $arg1 al di fuori di Splyto. L’utente confermerà di aver ricevuto il pagamento.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Massimo $arg1';
  }

  @override
  String get paymentNoteHint => 'Bonifico bancario, Revolut, contanti...';

  @override
  String get paymentAmountPositiveError => 'L’importo deve essere maggiore di zero.';

  @override
  String get paymentAmountTooHighError => 'L’importo non può essere superiore al saldo in sospeso.';

  @override
  String get paymentRequestCreated => 'Richiesta di pagamento inviata.';

  @override
  String get paymentRecordedWaiting => 'Pagamento registrato. In attesa di conferma.';

  @override
  String get paymentConfirmTitle => 'Conferma del pagamento';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Conferma di aver ricevuto $arg1 da $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Pagamento confermato.';

  @override
  String get paymentCancelRecordTitle => 'Annulla la registrazione del pagamento';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return 'Annullare la registrazione del tuo pagamento di $arg1 a $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Registrazione del pagamento annullata.';

  @override
  String get paymentNotReceivedTitle => 'Pagamento non ricevuto';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return 'Contrassegnare il pagamento $arg1 da $arg2 come non ricevuto?';
  }

  @override
  String get paymentMarkedNotReceived => 'Pagamento contrassegnato come non ricevuto.';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Richieste di pagamento in sospeso: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Pagamenti in attesa di conferma: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Pagamenti registrati';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 ha richiesto un pagamento a $arg2';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 ha pagato $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Pagamento richiesto';

  @override
  String get paymentAwaitingConfirmationStatus => 'In attesa di conferma';

  @override
  String get paymentReviewRequestAction => 'Rivedi la richiesta';

  @override
  String get paymentViewDetailsAction => 'Dettagli di pagamento';

  @override
  String get paymentMarkPaidAction => 'Ho pagato';

  @override
  String get paymentDeclineAction => 'Rifiuta';

  @override
  String get paymentRequestReviewTitle => 'Richiesta di pagamento';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 ti ha richiesto $arg2. Effettua il pagamento al di fuori di Splyto, quindi contrassegnalo come pagato.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => 'Contrassegnare la richiesta come pagata?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Conferma solo dopo aver pagato $arg1 a $arg2 al di fuori di Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Contrassegnato come pagato. In attesa di conferma.';

  @override
  String get paymentRequestCancelTitle => 'Annullare la richiesta di pagamento?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return 'Annullare la richiesta $arg1 a $arg2?';
  }

  @override
  String get paymentRequestCancelled => 'Richiesta di pagamento annullata.';

  @override
  String get paymentRequestDeclineTitle => 'Rifiutare la richiesta di pagamento?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return 'Rifiutare la richiesta di pagamento di $arg1 inviata da $arg2? La persona riceverà una notifica.';
  }

  @override
  String get paymentRequestDeclined => 'Richiesta di pagamento rifiutata.';

  @override
  String get paymentPendingBeforeFinish => 'Risolvere le richieste di pagamento in sospeso e i pagamenti non confermati prima della liquidazione finale.';

  @override
  String get notificationPaymentRequestedTitle => 'Pagamento richiesto';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 ti ha richiesto $arg2.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Hai ricevuto una richiesta di pagamento.';

  @override
  String get notificationPaymentRequestSentTitle => 'Pagamento richiesto inviato';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 ha contrassegnato la tua richiesta di pagamento $arg2 come pagata.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'La tua richiesta di pagamento è stata contrassegnata come pagata.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Richiesta di pagamento annullata';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 ha annullato la richiesta di pagamento $arg2.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Una richiesta di pagamento è stata annullata.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Richiesta di pagamento rifiutata';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 ha rifiutato la tua richiesta di pagamento $arg2.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'La tua richiesta di pagamento è stata rifiutata.';

  @override
  String get notificationPaymentSentTitle => 'Pagamento contrassegnato come inviato';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 ha contrassegnato $arg2 come pagato a te.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Un pagamento è stato contrassegnato come inviato a te.';

  @override
  String get notificationPaymentConfirmedTitle => 'Pagamento confermato';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 ha confermato di aver ricevuto $arg2 da te.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Il tuo pagamento è stato confermato.';

  @override
  String get notificationPaymentCancelledTitle => 'Pagamento annullato';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 ha annullato il contrassegno di pagamento $arg2.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Un segno di pagamento è stato annullato.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Pagamento non ricevuto';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 ha contrassegnato il pagamento $arg2 come non ricevuto.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Un pagamento è stato contrassegnato come non ricevuto.';

  @override
  String get quickStartTitle => 'Guida rapida';

  @override
  String get quickStartCreateTitle => 'Da solo o con gli amici';

  @override
  String get quickStartCreateBody => 'Crea un viaggio per te o per un gruppo. Aggiungi amici con un link o un codice QR e invitali.';

  @override
  String get quickStartExpenseTitle => 'Spese in molte valute';

  @override
  String get quickStartExpenseBody => 'Scegli chi ha pagato e come dividere. Le altre valute vengono convertite al cambio della data di acquisto, anche se le aggiungi dopo.';

  @override
  String get quickStartSettleTitle => 'Salda in modo semplice';

  @override
  String get quickStartSettleBody => 'Vedi chi deve quanto a chi, paga come preferisci e conferma nell’app.';

  @override
  String get quickStartAnalyticsTitle => 'Budget e spese';

  @override
  String get quickStartAnalyticsBody => 'Imposta un budget per il viaggio o il gruppo e guarda le spese per categoria, viaggio e giorno.';

  @override
  String get quickStartMapTitle => 'Salva i tuoi luoghi';

  @override
  String get quickStartMapBody => 'Aggiungi le città visitate alla tua mappa di viaggio privata. Puoi vederla solo tu.';

  @override
  String get quickStartLiveTitle => 'Ritrovatevi';

  @override
  String get quickStartLiveBody => 'Nei viaggi di gruppo, condividi la posizione in tempo reale per il tempo che scegli. I membri del viaggio possono vederla e puoi interrompere quando vuoi.';

  @override
  String get quickStartNext => 'Avanti';

  @override
  String get quickStartBack => 'Indietro';

  @override
  String get quickStartSkip => 'Salta';

  @override
  String get quickStartCreateAction => 'Crea viaggio';

  @override
  String get quickStartSignUpAction => 'Registrati';

  @override
  String quickStartStep(int step, int total) {
    return 'Passo $step di $total';
  }

  @override
  String get workspaceTripTotal => 'Totale del viaggio';

  @override
  String get workspacePersonalTotal => 'Totale speso';

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Devi ricevere $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Membri: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Cerca le spese';

  @override
  String get workspaceExpensesToday => 'Oggi';

  @override
  String get workspaceClearSearch => 'Ricerca chiara';

  @override
  String get workspaceSearchLoadedHint => 'La ricerca include le spese già caricate. Carica altre spese per includere quelle più vecchie.';

  @override
  String get workspaceNoExpenseMatches => 'Nessuna spesa corrispondente';

  @override
  String get workspaceNoExpenseMatchesBody => 'Prova a effettuare un’altra ricerca o a cancellarla per visualizzare tutte le spese caricate.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Aggiungi la tua prima spesa per iniziare a tenere traccia delle tue spese.';

  @override
  String get workspaceEmptyGroupExpenses => 'Aggiungi la tua prima spesa condivisa per vedere la quota di ciascuno.';

  @override
  String get workspaceLoadMoreExpenses => 'Carica altre spese';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Importo originale: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Commenti: $count';
  }

  @override
  String get workspaceLoadErrorTitle => 'Impossibile caricare questo viaggio';

  @override
  String get workspaceCachedWarning => 'Visualizzazione dei dati salvati. Potrebbero non essere aggiornati.';

  @override
  String get workspaceActivityTab => 'Attività';

  @override
  String get workspaceLoadingTrip => 'Caricamento del viaggio';

  @override
  String get workspaceRefreshFailed => 'Aggiornamento non riuscito';

  @override
  String get expenseDetailsTitle => 'Dettagli delle spese';

  @override
  String get expenseReceiptUploading => 'Caricamento della ricevuta…';

  @override
  String get expenseReceiptUploadOnSave => 'La ricevuta verrà caricata al salvataggio.';

  @override
  String get expenseCommentsLoadFailed => 'Impossibile caricare i commenti. Riprova.';

  @override
  String get expenseReplyAction => 'Rispondi';

  @override
  String get expenseReplyHint => 'Scrivi una risposta…';

  @override
  String expenseReplyTo(String name) {
    return 'Rispondi a $name';
  }

  @override
  String get balanceEmptyBody => 'I saldi vengono visualizzati dopo l’aggiunta delle spese.';

  @override
  String get balanceAfterPayments => 'I saldi includono i pagamenti confermati.';

  @override
  String get settlementEmptyActive => 'Contrassegnare tutti come pronti prima di avviare i conteggi finali.';

  @override
  String get settlementEmptyClosed => 'Non sono presenti trasferimenti per questo viaggio.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return '$count di $total trasferimenti confermati';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count su $total membri pronti';
  }

  @override
  String get settlementMemberReady => 'Pronto';

  @override
  String get settlementMemberNotReady => 'Non pronto';

  @override
  String get activityLoadFailed => 'Impossibile aggiornare l’attività. Le voci visibili potrebbero non essere aggiornate.';

  @override
  String get activityMember => 'Membro del viaggio';

  @override
  String get friendsEmptyBody => 'Aggiungi amici con un codice QR o condividendo il tuo link amico.';

  @override
  String get friendsDeclineAction => 'Rifiuta';

  @override
  String get friendsLoading => 'Caricamento degli amici';

  @override
  String get memberActivityScope => 'In base alle spese inserite; ciò potrebbe non coprire l’intero viaggio.';

  @override
  String get sharedTripsLoadedLimit => 'Vengono visualizzati fino a 20 viaggi condivisi.';

  @override
  String get memberRemoveTitle => 'Rimuovere un partecipante?';

  @override
  String memberRemoveBody(String name) {
    return 'Rimuovere $name da questo viaggio? Ciò è possibile solo se non ha spese, liquidazioni o saldi.';
  }

  @override
  String get memberRemoveAction => 'Rimuovi dal viaggio';

  @override
  String memberRemoved(String name) {
    return '$name è stato rimosso dal viaggio.';
  }

  @override
  String get profilePaymentNotAdded => 'Non ancora aggiunto';

  @override
  String get friendRelationshipLabel => 'Amico';

  @override
  String get sharedTripsEmptyBody => 'I viaggi a cui entrambi partecipate appariranno qui.';

  @override
  String get analyticsAllTrips => 'Tutti i viaggi';

  @override
  String get analyticsByTrip => 'Per viaggio';

  @override
  String get analyticsYourSpending => 'Le tue spese';

  @override
  String get analyticsActiveArchived => 'Viaggi attivi e archiviati';

  @override
  String get analyticsTrips => 'Viaggi';

  @override
  String get analyticsPaidByMember => 'Pagato dal membro';

  @override
  String get analyticsYouPaid => 'Hai pagato.';

  @override
  String get analyticsYouGetBack => 'Devi ricevere';

  @override
  String get analyticsYouOwe => 'Devi pagare';

  @override
  String get analyticsPaidForOthers => 'Pagato per gli altri';

  @override
  String get analyticsOthersPaidForYou => 'Gli altri hanno pagato per te';

  @override
  String get analyticsParticipants => 'Partecipanti';

  @override
  String get analyticsYourCategories => 'Le tue spese per categoria';

  @override
  String get analyticsTripTotalByCategory => 'Totale del viaggio per categoria';

  @override
  String get analyticsLargestShares => 'Le mie quote di spesa maggiori';

  @override
  String get analyticsLargestExpenses => 'Spese più ingenti';

  @override
  String get analyticsSpendingByTrip => 'Le tue spese per viaggio';

  @override
  String get analyticsEmptyTitle => 'Nessuna spesa per ora';

  @override
  String get analyticsEmptyBody => 'Le tue spese appariranno qui quando aggiungi delle spese a un viaggio.';

  @override
  String get analyticsPeriodEmptyBody => 'Non ci sono spese per questa visualizzazione. Prova un altro viaggio o un altro periodo.';

  @override
  String get analyticsLoadFailed => 'Impossibile caricare il resoconto completo delle spese. Riprovare.';

  @override
  String get analyticsLastLoaded => 'Visualizzazione dell’ultimo rapporto caricato con successo.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese',
      one: '$count spesa',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Opzioni di viaggio';

  @override
  String get editTripAction => 'Modifica viaggio';

  @override
  String get deleteTripAction => 'Elimina viaggio';

  @override
  String get inviteTripMembersAction => 'Invita i membri';

  @override
  String get tripCoverPhoto => 'Foto di copertina';

  @override
  String get tripInviteLaterHint => 'È possibile invitare persone dopo aver creato il viaggio.';

  @override
  String get friendInviteToTrip => 'Invita al viaggio';

  @override
  String get friendChooseTrip => 'Scegli un viaggio';

  @override
  String get friendNoInvitableTrips => 'Nessun viaggio disponibile. Puoi invitare amici a viaggi di gruppo attivi da te gestiti, a meno che non siano già membri o abbiano un invito in sospeso.';

  @override
  String get friendTripInviteSent => 'Invito inviato.';

  @override
  String get friendTripUnavailable => 'Questo viaggio non è più disponibile per questa azione. Aggiorna la pagina e riprova.';

  @override
  String get friendTripActionFailed => 'Impossibile completare questa azione. Riprova.';

  @override
  String get profileContactDescription => 'Hai un problema, un suggerimento o una domanda su Splyto? Scrivici un’e-mail: saremo lieti di aiutarti.';

  @override
  String get profileContactEmailAction => 'Scrivi un’e-mail';

  @override
  String get profileContactEmailUnavailable => 'Impossibile aprire l’app di posta elettronica. Copia l’indirizzo e scrivici dalla tua app di posta elettronica.';

  @override
  String get profilePrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get addReceiptAction => 'Aggiungi ricevuta';

  @override
  String get receiptPickFailed => 'Impossibile caricare la ricevuta. Riprovare.';

  @override
  String get receiptPdfUnreadable => 'Impossibile aprire questo PDF. Potrebbe essere danneggiato o protetto da password.';

  @override
  String get receiptPdfTooLarge => 'Questo PDF è troppo grande. Scegli un file inferiore a 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'Pagine aggiunte dal PDF: $added di $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Aggiorna Splyto';

  @override
  String get appUpdateRequiredBody => 'Questa versione di Splyto non è più supportata. Aggiorna l’app per continuare a usarla. I tuoi viaggi e le tue spese sono al sicuro.';

  @override
  String get appUpdateRecommendedBody => 'È disponibile una nuova versione di Splyto.';

  @override
  String get appUpdateRecommendedTitle => 'Aggiornamento disponibile';

  @override
  String get appUpdateAction => 'Aggiorna';

  @override
  String get appUpdateLaterAction => 'Più tardi';

  @override
  String get receiptPhotoAccessDenied => 'Consenti a Splyto l’accesso alla fotocamera o alla libreria delle foto nelle Impostazioni, quindi riprova.';

  @override
  String get receiptPhotoLabel => 'Foto dello scontrino';

  @override
  String get replaceReceiptAction => 'Sostituisci la ricevuta';

  @override
  String get removeReceiptAction => 'Rimuovi la ricevuta';

  @override
  String get restoreReceiptAction => 'Ripristina la ricevuta precedente';

  @override
  String get expenseSplitBetween => 'Distinguere tra';

  @override
  String get expenseCustomSplit => 'Ripartizione personalizzata';

  @override
  String get expenseAdjustmentsLabel => 'Rettifiche';

  @override
  String get expenseAdjustmentFieldLabel => '+ o −';

  @override
  String get expenseAdjustmentsHint => 'Aggiungi o togli per ogni persona. Il resto viene diviso in parti uguali.';

  @override
  String get expenseAdjustmentsMustFit => 'Le rettifiche non possono superare il totale e nessuno può dovere meno di zero.';

  @override
  String get expenseItemsLabel => 'Voci';

  @override
  String get expenseAddItem => 'Aggiungi voce';

  @override
  String get expenseRemoveItem => 'Rimuovi voce';

  @override
  String get expenseItemName => 'Voce';

  @override
  String get expenseItemExtra => 'Tasse o mancia';

  @override
  String get expenseItemsPeople => 'Persone';

  @override
  String get expenseItemsEntered => 'Inserito dallo scontrino';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered di $total';
  }

  @override
  String get expenseItemList => 'Elenco voci';

  @override
  String expenseItemEach(String price) {
    return '$price cad.';
  }

  @override
  String get expenseItemPriceEach => 'Prezzo cad.';

  @override
  String get expenseItemQty => 'Q.tà';

  @override
  String get expenseNextItem => 'Voce successiva';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Voci $items + tasse o mancia $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Mancano $amount al totale dello scontrino';
  }

  @override
  String expenseItemsOver(String amount) {
    return '$amount in più del totale dello scontrino';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rimasti',
      one: '$count rimasto',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count di $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Condiviso con $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Non ancora assegnato';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Tutte le voci assegnate · $total';
  }

  @override
  String get expenseItemsExtraShort => 'In proporzione';

  @override
  String get expenseItemShared => 'Condiviso';

  @override
  String expenseItemsTotal(String total) {
    return 'Totale delle voci: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Le voci devono sommare $total.';
  }

  @override
  String get tripGuestAddAction => 'Aggiungi persona senza l\'app';

  @override
  String get tripGuestNameLabel => 'Nome';

  @override
  String get tripGuestAddHint => 'Non ha bisogno dell\'app. Inserisci tu ciò che ha pagato e segni i suoi pagamenti.';

  @override
  String get tripGuestBadge => 'Senza l\'app';

  @override
  String get tripGuestRenameAction => 'Cambia nome';

  @override
  String tripGuestAdded(String name) {
    return '$name aggiunto';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Tutti i $amount sono ripartiti';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Rimane da dividere $amount';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount oltre il totale';
  }

  @override
  String get profilePaymentSharingTitle => 'Condividi i metodi di pagamento con i miei viaggi';

  @override
  String get profilePaymentSharingDescription => 'Consenti ai partecipanti accettati dei viaggi che creo o a cui mi unisco di vedere i miei metodi di pagamento. Questa impostazione vale per i viaggi attuali e futuri. Puoi disattivarla in qualsiasi momento per impedire ulteriori accessi.';

  @override
  String get memberPaymentDetailsNotShared => 'I metodi di pagamento non vengono condivisi o sono attualmente non disponibili.';

  @override
  String get homeTripInvitations => 'Inviti al viaggio';

  @override
  String get homeNoTripInvitations => 'Nessun invito di viaggio in sospeso';

  @override
  String get homeInvitationsLoadFailed => 'Impossibile caricare gli inviti. Riprovare.';

  @override
  String get homeInvitationResponseFailed => 'Impossibile rispondere all’invito. Riprovare.';

  @override
  String get homeTripShareFailed => 'Impossibile condividere il viaggio. Riprova.';

  @override
  String get settleStillToReceive => 'Ancora da ricevere';

  @override
  String get settleStillToPay => 'Da pagare';

  @override
  String get settleStepReady => 'Pronti';

  @override
  String get settleStepTripEnds => 'Fine viaggio';

  @override
  String get settleStepPay => 'Paga';

  @override
  String get settleEstimateBadge => 'stima';

  @override
  String get settleAddedAllMyExpenses => 'Ho aggiunto tutte le mie spese';

  @override
  String get settleToYou => 'A te';

  @override
  String get settleYouPaySection => 'Paghi tu';

  @override
  String get settleBetweenOthers => 'Tra gli altri';

  @override
  String get settlePaysYou => 'ti paga';

  @override
  String get settleYouPayRow => 'paghi tu';

  @override
  String get settleRequestShort => 'Richiedi';

  @override
  String get settleRecordShort => 'Ho pagato';

  @override
  String get memberHistoryPayment => 'Pagamento';

  @override
  String get memberHistoryShare => 'quota';

  @override
  String get memberHistorySent => 'inviato';

  @override
  String get memberHistoryReceived => 'ricevuto';

  @override
  String get memberPaymentsSent => 'Inviato';

  @override
  String get memberPaymentsReceived => 'Ricevuto';

  @override
  String get expenseReceiptChip => 'Scontrino';

  @override
  String get expenseTypeRestaurant => 'Ristorante';

  @override
  String get expenseTypeCafe => 'Caffè';

  @override
  String get expenseTypeBar => 'Bar';

  @override
  String get expenseTypeFastFood => 'Fast food';

  @override
  String get expenseTypeSnacks => 'Snack';

  @override
  String get expenseTypeTaxi => 'Taxi';

  @override
  String get expenseTypeFlight => 'Volo';

  @override
  String get expenseTypeTrain => 'Treno';

  @override
  String get expenseTypeBus => 'Autobus';

  @override
  String get expenseTypeCarRental => 'Auto a noleggio';

  @override
  String get expenseTypeFerry => 'Traghetto';

  @override
  String get expenseTypePublicTransport => 'Trasporto pubblico';

  @override
  String get expenseTypeButton => 'Tipo';

  @override
  String get expenseTypeTitleFood => 'Tipo di cibo';

  @override
  String get expenseTypeTitleTransport => 'Tipo di trasporto';

  @override
  String get expenseTypeOptional => 'facoltativo';

  @override
  String get expenseTypeNoneFood => 'Solo cibo';

  @override
  String get expenseTypeNoneTransport => 'Solo trasporto';

  @override
  String get expenseTypeCustom => 'Tipo personalizzato…';

  @override
  String get expenseTypeCustomHint => 'Il tuo tipo';

  @override
  String get expenseTypeHotel => 'Hotel';

  @override
  String get expenseTypeHostel => 'Ostello';

  @override
  String get expenseTypeApartment => 'Appartamento';

  @override
  String get expenseTypeCamping => 'Campeggio';

  @override
  String get expenseTypeTitleAccommodation => 'Tipo di alloggio';

  @override
  String get expenseTypeTitleActivities => 'Tipo di attività';

  @override
  String get expenseTypeTitleShopping => 'Tipo di acquisto';

  @override
  String get expenseTypeNoneAccommodation => 'Solo alloggio';

  @override
  String get expenseTypeNoneActivities => 'Solo attività';

  @override
  String get expenseTypeNoneShopping => 'Solo acquisti';

  @override
  String memberHistoryPaid(String amount) {
    return 'pagato $amount';
  }

  @override
  String get tripBudgetEnable => 'Stabilisci un budget';

  @override
  String get tripBudgetSoloHint => 'Obiettivo di spesa facoltativo per questo viaggio.';

  @override
  String get tripBudgetGroupHint => 'Un unico budget condiviso per l’intero gruppo.';

  @override
  String get tripBudgetAmount => 'Importo del budget';

  @override
  String get tripBudgetInvalid => 'Inserisci un importo compreso tra 0,01 e 999999999,99, con un massimo di due cifre decimali.';

  @override
  String get tripBudgetTitle => 'Budget del viaggio';

  @override
  String get tripBudgetGroupTitle => 'Bilancio di gruppo';

  @override
  String get tripBudgetRemaining => 'Rimanente';

  @override
  String get tripBudgetOver => 'Superamento del budget';

  @override
  String get tripBudgetSpent => 'Speso';

  @override
  String get tripBudgetLimit => 'Budget';

  @override
  String get travelMapTitle => 'La mia mappa di viaggio';

  @override
  String get travelMapSubtitle => 'Luoghi visitati, solo per te.';

  @override
  String get travelMapHere => 'Sono stato qui';

  @override
  String get travelMapAdd => 'Aggiungi luogo';

  @override
  String get travelMapSearch => 'Cerca città e paese';

  @override
  String get travelMapSearchAction => 'Cerca';

  @override
  String get travelMapSearchHint => 'Ad esempio, Lisbona, Portogallo';

  @override
  String get travelMapEmpty => 'Il tuo prossimo ricordo inizia qui';

  @override
  String get travelMapEmptyBody => 'Aggiungi una città che hai visitato o fai il check-in nel luogo in cui ti trovi ora.';

  @override
  String get travelMapConfirm => 'Salvare questa visita?';

  @override
  String get travelMapConfirmBody => 'Verifica la città e la data prima di salvarle sulla tua mappa privata.';

  @override
  String get travelMapDate => 'Data della visita';

  @override
  String get travelMapSave => 'Salva sulla mia mappa';

  @override
  String get travelMapCancel => 'Annulla';

  @override
  String get travelMapClose => 'Chiudi';

  @override
  String get travelMapNoResults => 'Nessuna città trovata. Prova ad aggiungere il Paese alla tua ricerca.';

  @override
  String get travelMapLookupError => 'Impossibile trovare la città. Verifica la tua connessione o aggiungi un luogo manualmente.';

  @override
  String get travelMapDenied => 'L’accesso alla posizione è disattivato. È comunque possibile aggiungere manualmente una città.';

  @override
  String get travelMapDisabled => 'Attiva i servizi di localizzazione oppure aggiungi manualmente una città.';

  @override
  String get travelMapError => 'Impossibile caricare la mappa del viaggio. Riprovare.';

  @override
  String get travelMapSaveError => 'Impossibile salvare la visita. Riprovare.';

  @override
  String get travelMapUnavailable => 'La mappa di viaggio richiede un aggiornamento del server.';

  @override
  String get travelMapOffline => 'Offline · visualizzazione dei luoghi salvati';

  @override
  String get travelMapRetry => 'Riprova';

  @override
  String get travelMapDelete => 'Rimuovi visita';

  @override
  String get travelMapDeleteConfirm => 'Rimuovere questa visita dalla tua mappa privata?';

  @override
  String get travelMapFit => 'Mostra tutti i luoghi';

  @override
  String get travelMapSaved => 'Visita salvata';

  @override
  String get travelMapLimit => 'La tua mappa ha raggiunto le 1.000 visite. Elimina una visita precedente prima di aggiungerne un’altra.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries paesi',
      one: '$countries paese',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities città',
      one: '$cities città',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visite',
      one: '$count visita',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Destinazioni (facoltativo)';

  @override
  String get travelAddDestination => 'Aggiungi destinazione';

  @override
  String get travelRemoveDestination => 'Rimuovi la destinazione';

  @override
  String get travelFromTrip => 'Da un viaggio';

  @override
  String get travelChooseTrip => 'Scegli un viaggio';

  @override
  String get travelNoTrips => 'Non ci sono ancora viaggi disponibili. Puoi aggiungere manualmente una località.';

  @override
  String get travelAddToMap => 'Aggiungi alla mia mappa';

  @override
  String get travelTripConfirm => 'Salva solo i luoghi che hai effettivamente visitato. Questo aggiunge un ricordo personale alla tua mappa.';

  @override
  String get travelVisitTitle => 'Titolo (facoltativo)';

  @override
  String get travelAddPhoto => 'Aggiungi una foto';

  @override
  String get travelChangePhoto => 'Cambia foto';

  @override
  String get travelRemovePhoto => 'Rimuovi foto';

  @override
  String get travelPhotoError => 'Impossibile elaborare questa foto. Sceglietene un’altra.';

  @override
  String get travelEditVisit => 'Modifica visita';

  @override
  String get travelOpenTrip => 'Viaggio aperto';

  @override
  String get travelPreviousVisit => 'Visita precedente';

  @override
  String get travelNextVisit => 'Prossima visita';

  @override
  String get travelDuplicate => 'Questa visita è già presente sulla tua mappa.';

  @override
  String get liveMapTitle => 'Mappa in tempo reale';

  @override
  String get liveShareTitle => 'Condividi la mia posizione';

  @override
  String get liveShareShort => 'I membri del viaggio vedono dove sei. Puoi interrompere quando vuoi.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visibile a $count membri di $trip',
      one: 'Visibile a 1 membro di $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Per quanto tempo';

  @override
  String liveSharingUntil(String time) {
    return 'Condivisione fino alle $time, poi si interrompe da sola.';
  }

  @override
  String get liveStart => 'Inizia a condividere';

  @override
  String get liveStop => 'Interrompi la condivisione';

  @override
  String get liveNotification => 'La tua posizione è in fase di condivisione con il tuo viaggio. Apri Splyto per interrompere la condivisione.';

  @override
  String get livePermissionError => 'Consenti l’accesso alla posizione nelle impostazioni del telefono per condividere la tua posizione.';

  @override
  String get liveStartError => 'Impossibile avviare la condivisione. Verifica l’accesso alla posizione, la connessione a Internet e la data e l’ora del tuo telefono.';

  @override
  String get liveStopPending => 'Aggiornamenti interrotti. In attesa di una connessione Internet per rimuovere la tua ultima posizione; questa scomparirà dalla mappa entro 2 minuti in assenza di aggiornamenti.';

  @override
  String get liveSharing => 'condivisione della posizione';

  @override
  String get liveUnavailable => 'Questa mappa in tempo reale non è disponibile. Torna al viaggio e aggiorna la pagina.';

  @override
  String get liveMapLoadError => 'Impossibile caricare la mappa. Verifica la tua connessione e riapri la mappa.';

  @override
  String get liveLoadError => 'Impossibile aggiornare le posizioni. Vengono mostrati solo gli aggiornamenti recenti.';

  @override
  String get liveFit => 'Mostra tutti sulla mappa';

  @override
  String get liveEmpty => 'Nessuno sta ancora condividendo la propria posizione recente.';

  @override
  String get liveRecent => 'Appena aggiornato';

  @override
  String get liveLastKnown => 'Ultimo aggiornamento';

  @override
  String get liveAccuracy => 'Accuratezza';

  @override
  String get liveUntil => 'Condivisione fino a';

  @override
  String get liveOtherSession => 'Avviato in un’altra sessione. Puoi interromperlo qui.';

  @override
  String get liveUpdatesPaused => 'Aggiornamenti sospesi. Verificare l’accesso alla posizione e la connessione a Internet.';

  @override
  String get livePrivateUntilShared => 'La tua posizione rimane privata finché non decidi di condividerla.';

  @override
  String get activityEventExpenseCreated => 'ha aggiunto una spesa';

  @override
  String get activityEventExpenseUpdated => 'ha aggiornato una spesa';

  @override
  String get activityEventExpenseDeleted => 'ha eliminato una spesa';

  @override
  String get activityEventExpenseCommentAdded => 'ha commentato una spesa';

  @override
  String get activityEventTripCreated => 'ha creato il viaggio';

  @override
  String get activityEventTripUpdated => 'ha aggiornato i dettagli del viaggio';

  @override
  String get activityEventTripRenamed => 'ha rinominato il viaggio';

  @override
  String get activityEventTripCurrencyChanged => 'ha cambiato la valuta del viaggio';

  @override
  String get activityEventTripPhotoChanged => 'ha cambiato la foto del viaggio';

  @override
  String get activityEventTripBudgetChanged => 'ha modificato il budget del viaggio';

  @override
  String get activityEventTripDestinationsChanged => 'ha modificato le destinazioni del viaggio';

  @override
  String get activityEventTripMembersAdded => 'ha aggiunto dei membri';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'ha inviato inviti: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'si è unito/a al viaggio';

  @override
  String get activityEventTripInvitationDeclined => 'ha rifiutato l’invito al viaggio';

  @override
  String get activityEventTripInvitationRevoked => 'ha annullato un invito al viaggio';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'ha rimosso $name dal viaggio';
  }

  @override
  String get activityEventTripMemberLeft => 'ha lasciato il viaggio';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'ha modificato il ruolo di $name in $role';
  }

  @override
  String get activityEventTripMemberReady => 'ha segnato la disponibilità al saldo';

  @override
  String get activityEventTripMemberNotReady => 'ha ritirato la disponibilità al saldo';

  @override
  String get activityEventTripAllMembersReady => 'Tutti i membri sono pronti a saldare';

  @override
  String get activityEventTripFinished => 'ha terminato il viaggio';

  @override
  String get activityEventTripSettled => 'Tutti i trasferimenti sono confermati, il viaggio è saldato';

  @override
  String get activityEventSettlementMarkedSent => 'ha contrassegnato un trasferimento come inviato';

  @override
  String get activityEventSettlementConfirmed => 'ha confermato un trasferimento';

  @override
  String get activityEventSettlementSentCancelled => 'ha annullato lo stato “inviato”';

  @override
  String get activityEventSettlementNotReceived => 'ha contrassegnato un trasferimento come non ricevuto';

  @override
  String get activityEventSettlementReminderSent => 'ha inviato un promemoria di saldo';

  @override
  String get activityEventPaymentMarkedSent => 'ha registrato un pagamento';

  @override
  String get activityEventPaymentRequested => 'ha richiesto un pagamento';

  @override
  String get activityEventPaymentRequestMarkedSent => 'ha contrassegnato un pagamento richiesto come inviato';

  @override
  String get activityEventPaymentRequestCancelled => 'ha annullato una richiesta di pagamento';

  @override
  String get activityEventPaymentRequestDeclined => 'ha rifiutato una richiesta di pagamento';

  @override
  String get activityEventPaymentConfirmed => 'ha confermato un pagamento';

  @override
  String get activityEventPaymentCancelled => 'ha annullato una registrazione di pagamento';

  @override
  String get activityEventPaymentNotReceived => 'ha contrassegnato un pagamento come non ricevuto';

  @override
  String get activityEventUnknown => 'ha apportato una modifica';

  @override
  String get activityRoleAdmin => 'Amministratore';

  @override
  String get accountDeleteTitle => 'Elimina account';

  @override
  String get accountDeleteIntro => 'Conferma l’eliminazione via e-mail. Dopo la conferma, non può essere annullata.';

  @override
  String get accountDeleteReasonsHint => 'Motivo (facoltativo)';

  @override
  String get accountDeleteReasonNotUsing => 'Non ho più bisogno di Splyto per i miei viaggi';

  @override
  String get accountDeleteReasonAnotherWay => 'Gestisco le spese condivise in un altro modo';

  @override
  String get accountDeleteReasonComplicated => 'Ci vuole troppo impegno per portare a termine le cose';

  @override
  String get accountDeleteReasonTechnical => 'Ho riscontrato bug o problemi tecnici';

  @override
  String get accountDeleteReasonPrivacy => 'Preferirei rimuovere i dati del mio account';

  @override
  String get accountDeleteReasonOther => 'Me ne vado per un motivo diverso';

  @override
  String get accountDeletePasswordHint => 'Inserisci la tua attuale password di Splyto per richiedere l’e-mail di conferma. Il tuo account è ancora attivo.';

  @override
  String get accountDeleteInboxTitle => 'Un ultimo passaggio nella tua casella di posta';

  @override
  String accountDeleteSentBody(String email) {
    return 'Link di conferma inviato a $email.';
  }

  @override
  String get accountDeleteSentHint => 'Il tuo account resta attivo finché non confermi l’eliminazione.';

  @override
  String get accountDeleteSending => 'Invio dell’e-mail di conferma';

  @override
  String get tripReportTitle => 'Resoconto del viaggio';

  @override
  String get tripReportDetailedTitle => 'Resoconto dettagliato del viaggio';

  @override
  String get tripReportDates => 'Date';

  @override
  String get tripReportDestinations => 'Destinazioni';

  @override
  String get tripReportTotalSpent => 'Totale speso';

  @override
  String get tripReportExpenses => 'Spese';

  @override
  String get tripReportYouPaid => 'Hai pagato';

  @override
  String get tripReportYourShare => 'La tua quota';

  @override
  String get tripReportYourBalance => 'Il tuo saldo';

  @override
  String get tripReportYourSettlements => 'I tuoi pagamenti di saldo';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Paghi $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 ti paga';
  }

  @override
  String get tripReportStatus => 'Stato';

  @override
  String get tripReportStatusPending => 'In sospeso';

  @override
  String get tripReportStatusSent => 'Inviato';

  @override
  String get tripReportStatusConfirmed => 'Confermato';

  @override
  String get tripReportNoSettlements => 'Non hai nulla da saldare.';

  @override
  String get tripReportByCategory => 'Spese per categoria';

  @override
  String get tripReportCategory => 'Categoria';

  @override
  String get tripReportAmount => 'Importo';

  @override
  String get tripReportMembers => 'Membri';

  @override
  String get tripReportMember => 'Membro';

  @override
  String get tripReportPaid => 'Pagato';

  @override
  String get tripReportShare => 'Quota';

  @override
  String get tripReportBalance => 'Saldo';

  @override
  String get tripReportAllExpenses => 'Tutte le spese';

  @override
  String get tripReportDate => 'Data';

  @override
  String get tripReportDescription => 'Descrizione';

  @override
  String get tripReportPaidBy => 'Pagato da';

  @override
  String get tripReportOriginalAmount => 'Importo originale';

  @override
  String get tripReportCurrency => 'Valuta';

  @override
  String get tripReportRate => 'Tasso';

  @override
  String get tripReportPayments => 'Pagamenti';

  @override
  String get tripReportFrom => 'Da';

  @override
  String get tripReportTo => 'A';

  @override
  String get tripReportFooter => 'Creato con Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Il tuo resoconto del viaggio: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Il tuo resoconto del viaggio è pronto';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Ciao $arg1,';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return '$arg1 è terminato. Il tuo resoconto è allegato in PDF.';
  }

  @override
  String get tripReportEmailOptOut => 'Puoi disattivare queste email in Profilo, sotto Notifiche.';

  @override
  String get tripReportEmailSetting => 'Resoconto del viaggio via email';

  @override
  String get tripReportEmailSettingSubtitle => 'Ricevi un riepilogo in PDF al termine di un viaggio.';

  @override
  String get tripExportAction => 'Esporta i dettagli del viaggio';

  @override
  String get tripExportPdf => 'PDF dettagliato';

  @override
  String get tripExportCsv => 'Foglio di calcolo (CSV)';

  @override
  String get tripExportFailed => 'Impossibile creare l\'esportazione. Riprova.';

  @override
  String get yearSummaryTitle => 'Il tuo anno in viaggio';

  @override
  String get yearSummarySubtitle => 'I tuoi viaggi, luoghi e spese dell\'anno.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'Nessun viaggio terminato nel $arg1.';
  }

  @override
  String get yearSummaryLoadFailed => 'Impossibile caricare il tuo anno in viaggio.';

  @override
  String get yearSummarySpending => 'Le tue spese';

  @override
  String get yearSummaryBiggestTrip => 'Viaggio più grande';

  @override
  String get yearSummaryTopCategory => 'Categoria principale';

  @override
  String get yearSummaryTopCompanion => 'Più viaggi con';

  @override
  String get yearSummaryPartial => 'Mancano alcuni importi perché il tasso di cambio non era disponibile.';

  @override
  String get yearSummaryShareFailed => 'Impossibile condividere l\'immagine.';

  @override
  String get yearSummaryRetry => 'Riprova';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Il tuo $year in viaggio';
  }

  @override
  String get yearSummaryBannerHide => 'Nascondi';

  @override
  String get yearSummaryBannerHidden => 'Nascosto. Puoi ancora aprirlo dal Profilo.';

  @override
  String get yearSummaryExpensesAdded => 'Spese aggiunte';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'viaggi',
      one: 'viaggio',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'paesi',
      one: 'paese',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'città',
      one: 'città',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Buon $year';
  }

  @override
  String get yearSummaryShareAction => 'Condividi il mio anno';

  @override
  String get notificationCommentAddedTitle => 'Nuovo commento sulla tua spesa';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name ha commentato \"$note\".';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name ha commentato la tua spesa.';
  }

  @override
  String get profilePushCommentsTitle => 'Commenti e menzioni';

  @override
  String get profilePushCommentsSubtitle => 'Nuovi commenti sulle tue spese e menzioni che ti riguardano';

  @override
  String get profilePushTripInvitesTitle => 'Inviti e membri del viaggio';

  @override
  String get profilePushTripInvitesSubtitle => 'Inviti e persone che si uniscono o lasciano un viaggio';

  @override
  String get profilePushTripStatusTitle => 'Stato del viaggio';

  @override
  String get profilePushTripStatusSubtitle => 'Viaggio concluso e pronto per il saldo';

  @override
  String get profilePushPaymentRequestsTitle => 'Richieste di pagamento';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Richieste ricevute, rifiutate o annullate';

  @override
  String get profilePushPaymentsTitle => 'Pagamenti';

  @override
  String get profilePushPaymentsSubtitle => 'Pagamenti segnati come inviati, confermati o non ricevuti';

  @override
  String get profilePushRemindersTitle => 'Promemoria';

  @override
  String get profilePushRemindersSubtitle => 'Promemoria per pagamenti in sospeso';

  @override
  String get notificationLiveLocationTitle => 'Posizione in tempo reale condivisa';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name ha iniziato a condividere la posizione in tempo reale in \"$trip\".';
  }

  @override
  String get profilePushLocationTitle => 'Posizione in tempo reale';

  @override
  String get profilePushLocationSubtitle => 'Quando qualcuno del viaggio inizia a condividere la posizione';

  @override
  String get expenseSplitMethodTitle => 'Metodo di divisione';

  @override
  String get expenseSplitExactHint => 'Inserisci quanto paga ciascuno';

  @override
  String get expenseSplitPercentHint => 'Ciascuno paga una percentuale';

  @override
  String get expenseSplitSharesHint => 'Dividi in quote, es. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'In parti uguali, con un più o meno a persona';

  @override
  String get expenseSplitItemsHint => 'Ciascuno paga le proprie voci';

  @override
  String get tripsSearchFriends => 'Cerca amici';

  @override
  String get expenseSplitEvenly => 'Dividi in parti uguali';

  @override
  String expensePaidByName(Object name) {
    return 'Ha pagato $name';
  }

  @override
  String get workspaceChooseCategory => 'Scegli categoria';

  @override
  String get workspaceExpenseFilters => 'Filtri delle spese';

  @override
  String get workspaceClearFilters => 'Cancella filtri';

  @override
  String get workspaceFiltersLoadedHint => 'I filtri si applicano alle spese caricate. Caricane altre per includere quelle precedenti.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Modifica o cancella i filtri per vedere tutte le spese caricate.';

  @override
  String get receiptAiFillAction => 'Compila dallo scontrino';

  @override
  String get receiptAiReading => 'Lettura dello scontrino…';

  @override
  String get receiptAiFailed => 'Impossibile leggere lo scontrino. Puoi aggiungere le voci a mano.';

  @override
  String get receiptAiNotReceipt => 'Questa foto non sembra uno scontrino.';

  @override
  String get receiptAiNoItems => 'Nessuna voce trovata sullo scontrino.';

  @override
  String get receiptAiTotalsMismatch => 'I totali non corrispondono, controlla le voci.';

  @override
  String get receiptAiCheckItems => 'Alcune righe erano difficili da leggere, controllale.';

  @override
  String get receiptAiNoticeTitle => 'Leggere lo scontrino con l’IA?';

  @override
  String get expenseItemsAddFirst => 'Aggiungi prima le voci, poi scegli chi ha preso cosa.';

  @override
  String get quickSplitFromAction => 'Da una divisione rapida';

  @override
  String get quickSplitFromTitle => 'Aggiungi una divisione rapida';

  @override
  String get quickSplitNoneLoaded => 'Impossibile caricare le tue divisioni rapide. Riprova.';

  @override
  String get quickSplitUnfitOnlyYou => 'Ci sei solo tu';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return '$name non ha un account SPLYTO';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name non è in questo viaggio';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name e altri $count non sono in questo viaggio',
      one: '$name e 1 altro non sono in questo viaggio',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'Non si può aggiungere a questo viaggio';

  @override
  String get expenseSplitAmountFirst => 'Inserisci prima l’importo o scegli “Voci”.';

  @override
  String get tripExportPdfAfterFinish => 'L’esportazione in PDF è disponibile dopo aver concluso il viaggio.';

  @override
  String get yearSummarySeasonNotice => 'Il riepilogo dell’anno precedente è disponibile dal 1º gennaio al 31 marzo.';

  @override
  String get expenseItemsClearAll => 'Elimina tutte le voci';

  @override
  String get receiptRetakePhoto => 'Scatta di nuovo';

  @override
  String get expenseSplitPersonal => 'Personale';

  @override
  String get expenseSplitPersonalHint => 'Solo per chi paga. Non conta nel totale del viaggio né nei debiti.';

  @override
  String get expenseFilterOnlyPersonal => 'Solo personali';

  @override
  String get expensePersonalLabel => 'Spesa personale';

  @override
  String get expenseLockedPersonal => 'Spesa personale';

  @override
  String get expensePersonalNoDebts => 'Non influisce sui debiti';

  @override
  String get expenseLockedExplain => 'Solo chi l\'ha aggiunta può aprirla.';

  @override
  String get expensePersonalDetailsNote => 'Personale: non conta nel totale del viaggio né nei debiti. Gli altri vedono solo l\'importo.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Personale $personal · Totale speso $total';
  }

  @override
  String get analyticsNoType => 'Senza tipo';

  @override
  String get memberStillToSettle => 'Ancora da saldare';

  @override
  String get memberSettlePaysYou => 'Ti paga';

  @override
  String memberSettlePaysName(String name) {
    return 'Paga $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Riceve da te';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Riceve da $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'ha aggiunto $name (senza app)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'ha aggiunto una persona senza app';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'ha rinominato $previous in $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'ha rinominato una persona senza app';

  @override
  String activityChangedParts(String parts) {
    return 'modificato: $parts';
  }

  @override
  String get activityChangePayer => 'pagante';

  @override
  String get activityChangeCategory => 'categoria';

  @override
  String get activityChangeNote => 'nota';

  @override
  String get activityChangeDate => 'data';

  @override
  String get activityChangeSplit => 'suddivisione';

  @override
  String get activityChangeReceipt => 'ricevuta';
}
