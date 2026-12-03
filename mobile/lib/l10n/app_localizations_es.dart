// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get homeFirstTrip => 'Tu primer viaje';

  @override
  String get homeYourShareAllTrips => 'Tu parte en todos los viajes';

  @override
  String get homeAllTime => 'Todo el período';

  @override
  String get homeShareByCurrencyTitle => 'Tu parte por moneda';

  @override
  String homeShareByCurrencySubtitle(String currency) {
    return 'Convertido a $currency al tipo de cada gasto';
  }

  @override
  String homeShareByCurrencyTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes',
      one: '1 viaje',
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
      other: '$count personas',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String homeTripActions(String name) {
    return 'Acciones del viaje: $name';
  }

  @override
  String get homeNoActiveTrips => 'No hay viajes activos';

  @override
  String get homeNoArchivedTrips => 'No hay viajes archivados';

  @override
  String get homeLoadingTrips => 'Cargando tus viajes';

  @override
  String get homeLoadErrorTitle => 'No se pudieron cargar tus viajes';

  @override
  String get homeLoadErrorBody => 'Vuelve a intentarlo en un momento.';

  @override
  String get homeOfflineTitle => 'Sin conexión';

  @override
  String get homeOfflineNoData => 'Aún no hay viajes guardados en este dispositivo.';

  @override
  String get homeOfflineCached => 'Sin conexión. Mostrando viajes guardados.';

  @override
  String get homeRefreshError => 'No se pudo actualizar. Mostrando los viajes anteriores.';

  @override
  String paymentShareDetailsConsent(Object arg1) {
    return 'Compartir mis datos de pago guardados con $arg1';
  }

  @override
  String get paymentShareDetailsScope => 'Solo mientras esta solicitud esté pendiente de pago. Al cancelarla, finaliza el acceso.';

  @override
  String get paymentDetailsUnavailable => 'Los datos de pago no están disponibles. Comprueba la conexión y que la solicitud siga abierta.';

  @override
  String get paymentDetailsRetry => 'Reintentar';

  @override
  String get tripModeSolo => 'Solo yo';

  @override
  String get tripModeGroup => 'Con otros';

  @override
  String get premiumFree => 'Gratis';

  @override
  String get premiumStatusUnavailable => 'Estado del plan no disponible';

  @override
  String premiumGrantedUntil(String date) {
    return 'Premium concedido hasta $date';
  }

  @override
  String get premiumBillingNotActive => 'Sin suscripción activa';

  @override
  String get premiumRefreshStatus => 'Actualizar estado del plan';

  @override
  String get accountSectionTitle => 'Cuenta';

  @override
  String get activeStatus => 'Activo';

  @override
  String get activeTripPlural => 'viajes activos';

  @override
  String get activeTripSingle => 'viaje activo';

  @override
  String get activeTrips => 'Viajes activos';

  @override
  String get activitiesComingSoon => 'Próximamente sección de actividades.';

  @override
  String get addAction => 'Agregar';

  @override
  String get addExpenseTitle => 'Agregar gasto';

  @override
  String get addExpensesAction => 'Agregar gastos';

  @override
  String get addMembersAction => 'Agregar miembros';

  @override
  String get addTripMembersTitle => 'Invitar miembros al viaje';

  @override
  String addedMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones enviadas.',
      one: '$count invitación enviada.',
    );
    return '$_temp0';
  }

  @override
  String get tripInvitationDeclined => 'Invitación al viaje rechazada.';

  @override
  String get tripInviteAction => 'Invitar';

  @override
  String get tripInvitationsPending => 'Esperando respuesta';

  @override
  String get tripInvitationsRetry => 'Invitaciones no disponibles. Reintentar';

  @override
  String get tripInvitationRevoke => 'Cancelar invitación';

  @override
  String get tripInvitationRevokeFailed => 'No se pudo cancelar la invitación. Inténtalo de nuevo.';

  @override
  String get tripInvitationBody => 'Te han invitado a un viaje. Abre la invitación para responder.';

  @override
  String get allCaughtUp => 'Todo al día';

  @override
  String get allFilter => 'Todo';

  @override
  String get allMembersLabel => 'Todos los miembros';

  @override
  String get allPaymentsConfirmed => 'Todos los pagos están confirmados.';

  @override
  String get allTrips => 'Todos los viajes';

  @override
  String get amountHint => '12.50';

  @override
  String get amountLabel => 'Cantidad';

  @override
  String get amountMustBeGreaterThanZero => 'La cantidad debe ser mayor que 0.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get archivedStatus => 'Archivado';

  @override
  String get authSubtitleLogin => 'Dividir los gastos de viaje con amigos.';

  @override
  String get authSubtitleRegister => 'Crea una cuenta y comienza a dividir viajes';

  @override
  String breakdownConfirmedCount(Object count) {
    return 'confirmado: $count';
  }

  @override
  String breakdownPendingCount(Object count) {
    return 'pendiente: $count';
  }

  @override
  String breakdownSentCount(Object count) {
    return 'enviado: $count';
  }

  @override
  String breakdownSuggestedCount(Object count) {
    return 'sugerido: $count';
  }

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get changeEmailWithPasswordHelper => 'Ingrese su contraseña para cambiar el correo electrónico.';

  @override
  String get chooseReceiptFile => 'Elija el archivo de recibo';

  @override
  String get completeAccountSetupDescription => 'Configure su correo electrónico y contraseña para completar su cuenta.';

  @override
  String get completeAccountSetupTitle => 'Configuración completa de la cuenta';

  @override
  String get confirmReceivedAction => 'Confirmar recepción';

  @override
  String get confirmedAllSettlementsArchived => 'Todos los acuerdos confirmados. Viaje archivado.';

  @override
  String get confirmedAsReceived => 'Confirmado como recibido.';

  @override
  String get confirmedLabel => 'Confirmado';

  @override
  String get couldNotOpenReceiptLink => 'No se pudo abrir el enlace del recibo.';

  @override
  String get createAction => 'Crear';

  @override
  String get createFirstTripHint => 'Crea tu primer viaje para comenzar.';

  @override
  String get createNewTripTitle => 'Crear nuevo viaje';

  @override
  String get createTripAction => 'Crear viaje';

  @override
  String get createTripFirst => 'Primero crea un viaje.';

  @override
  String createdByLine(Object creator, Object date) {
    return '$date - Creado por $creator';
  }

  @override
  String get creatorMustFinishTripFirst => 'El creador del viaje debe finalizarlo para comenzar la confirmación de la liquidación.';

  @override
  String currentEmailLabel(Object email) {
    return 'Correo electrónico actual: $email';
  }

  @override
  String get currentReceiptAttached => 'Se adjunta recibo actual.';

  @override
  String get dateFormatHint => 'YYYY-MM-DD';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get dateMustMatchFormat => 'La fecha debe coincidir con YYYY-MM-DD.';

  @override
  String get dateUnknown => 'Fecha desconocida';

  @override
  String get deleteAction => 'Borrar';

  @override
  String get deleteExpenseConfirmQuestion => '¿Eliminar este gasto?';

  @override
  String get deleteExpenseTitle => 'Eliminar gasto';

  @override
  String get editExpenseConfirmTitle => '¿Guardar cambios del gasto?';

  @override
  String get editExpenseConfirmText => 'Esto actualizará los balances para todos en el viaje.';

  @override
  String directlyExplainedByExpenses(Object amount) {
    return 'Explicado directamente por gastos: $amount';
  }

  @override
  String get doneStatus => 'Hecho';

  @override
  String get editAction => 'Editar';

  @override
  String get editExpenseTitle => 'Editar gasto';

  @override
  String get emailAddressLabel => 'Dirección de correo electrónico';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailRequired => 'Se requiere correo electrónico.';

  @override
  String get enterValidExactAmounts => 'Ingrese cantidades exactas válidas para todos los participantes.';

  @override
  String get enterValidPercentages => 'Introduzca porcentajes válidos para todos los participantes.';

  @override
  String get equalSplitLabel => 'División igual';

  @override
  String exactAmountWithValue(Object value) {
    return 'Exacto: $value';
  }

  @override
  String get exactAmountsLabel => 'Cantidades exactas';

  @override
  String exactSplitMustMatchTotal(Object amount) {
    return 'La división exacta debe sumar $amount.';
  }

  @override
  String get expenseAdded => 'Gasto añadido.';

  @override
  String get expenseBreakdownSubtitle => 'Cómo este miembro se ve afectado por cada gasto.';

  @override
  String get expenseBreakdownTitle => 'Desglose de gastos';

  @override
  String get expenseDeleted => 'Gasto eliminado.';

  @override
  String expenseIdDate(Object date, Object id) {
    return 'Gasto #$id - $date';
  }

  @override
  String expenseImpactLine(Object date, Object owes, Object paid) {
    return '$date - Pagado $paid - Debe $owes';
  }

  @override
  String get expenseReactionsTitle => 'Reacciones';

  @override
  String get expenseCommentsTitle => 'Comentarios';

  @override
  String get expenseNoComments => 'Aún no hay comentarios.';

  @override
  String get expenseAddCommentHint => 'Añadir comentario...';

  @override
  String get expenseCommentSend => 'Enviar';

  @override
  String get expenseMentionNoMatches => 'Ningún miembro coincide';

  @override
  String get expenseMentionMembersLabel => 'Miembros del viaje que puedes mencionar';

  @override
  String get expenseDeleteCommentTitle => '¿Eliminar comentario?';

  @override
  String get expenseUpdated => 'Gastos actualizados.';

  @override
  String expenseWithId(Object id) {
    return 'Gasto #$id';
  }

  @override
  String expensesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gastos',
      one: '$count gasto',
    );
    return '$_temp0';
  }

  @override
  String get expensesLabel => 'Gastos';

  @override
  String get failedToCreateTrip => 'No se pudo crear el viaje.';

  @override
  String get failedToLoadUsersDirectory => 'No se pudo cargar el directorio de usuarios.';

  @override
  String get filterSettlementByMemberSubtitle => 'Filtrar liquidaciones por miembro';

  @override
  String get finishSoloTripConfirmationText => '¿Finalizar este viaje y moverlo al archivo? Podrás seguir consultando tus gastos.';

  @override
  String get soloTripArchived => 'Viaje finalizado y archivado.';

  @override
  String get finishTripSyncPending => 'Sincroniza los cambios pendientes antes de finalizar este viaje.';

  @override
  String get finishTripAction => 'Terminar viaje';

  @override
  String get finishTripConfirmationText => '¿Terminar este viaje y empezar a establecer asentamientos?';

  @override
  String get finishTripStartSettlementsAction => 'Finalizar e iniciar asentamientos.';

  @override
  String get finishTripTitle => 'Terminar viaje';

  @override
  String forParticipants(Object participants) {
    return 'Para: $participants';
  }

  @override
  String get forgotPassword => '¿Has olvidado tu contraseña?';

  @override
  String get profileSetPassword => 'Establecer contraseña';

  @override
  String get profileManagePassword => 'Establecer o cambiar contraseña';

  @override
  String get profilePasswordByEmail => 'Establecer contraseña por correo';

  @override
  String get passwordEmailBackToProfile => 'Volver al perfil';

  @override
  String get forgotPasswordSubtitle => 'Ingrese su correo electrónico y le enviaremos un enlace para restablecer su contraseña.';

  @override
  String get forgotPasswordSuccessMessage => 'Si existe una cuenta con este correo electrónico, le hemos enviado un enlace para restablecer la contraseña.';

  @override
  String get passwordResetSentTitle => 'Revisa tu bandeja de entrada';

  @override
  String get passwordResetSentHint => 'El enlace es válido durante 1 hora. Si no ves el correo, revisa la carpeta de spam.';

  @override
  String get forgotPasswordTitle => 'Restablecer contraseña';

  @override
  String get friendsProgressSubtitle => 'Cada miembro y su estado de confirmación.';

  @override
  String get friendsProgressTitle => 'Progreso de amigos';

  @override
  String get friendsSectionComingSoon => 'Próximamente sección de amigos.';

  @override
  String fromDirection(Object name) {
    return 'Desde $name';
  }

  @override
  String fromToLine(Object from, Object to) {
    return '$from a $to';
  }

  @override
  String get generateTurnAction => 'Sortear a la siguiente persona';

  @override
  String get hasAccountQuestion => '¿Ya tienes una cuenta?';

  @override
  String helloUser(Object name) {
    return 'Hola, $name!';
  }

  @override
  String get iSentAction => 'yo envié';

  @override
  String get invalidEmailFormat => 'Formato de correo electrónico no válido.';

  @override
  String get languageAction => 'Idioma';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageLatvian => 'Letón';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageSystemSubtitle => 'Usar el idioma del dispositivo';

  @override
  String get leaveEmptyKeepPasswordHelper => 'Déjelo vacío para mantener la contraseña actual.';

  @override
  String get logInButton => 'Acceso';

  @override
  String get logOutButton => 'Finalizar la sesión';

  @override
  String get logoutFromDeviceQuestion => '¿Cerrar sesión en este dispositivo?';

  @override
  String get logoutRevocationUnconfirmed => 'Se ha cerrado la sesión en este dispositivo. No se pudo confirmar la revocación de la sesión en el servidor.';

  @override
  String get markedAsSent => 'Marcado como enviado.';

  @override
  String get markSettlementSentConfirmTitle => '¿Marcar transferencia como enviada?';

  @override
  String get markSettlementSentConfirmText => 'Úsalo solo después de haber enviado realmente el pago. El receptor deberá confirmarlo.';

  @override
  String get settlementCancelSentAction => 'Marcar como no enviado';

  @override
  String get settlementCancelSentConfirmTitle => '¿Cancelar estado enviado?';

  @override
  String get settlementCancelSentConfirmText => 'La transferencia volverá a pendiente y se notificará al receptor.';

  @override
  String get settlementSentCancelled => 'Transferencia devuelta a pendiente.';

  @override
  String get settlementNotReceivedAction => 'No lo recibí';

  @override
  String get settlementNotReceivedConfirmTitle => '¿Notificar que no recibiste el pago?';

  @override
  String get settlementNotReceivedConfirmText => 'La transferencia volverá a pendiente y se notificará al pagador.';

  @override
  String get settlementMarkedNotReceived => 'Marcado como no recibido.';

  @override
  String get confirmSettlementReceivedConfirmTitle => '¿Confirmar recibido?';

  @override
  String get confirmSettlementReceivedConfirmText => 'Confirma solo cuando el dinero sea visible en tu cuenta. Esta acción puede completar la liquidación.';

  @override
  String get memberSummariesSubtitle => 'Estado de equilibrio actual para ambas partes.';

  @override
  String get memberSummariesTitle => 'Resúmenes de miembros';

  @override
  String memberToPaySummary(Object confirmed, Object total, Object waiting) {
    return 'Para pagar $total - confirmado $confirmed - esperando $waiting';
  }

  @override
  String get membersImpactSubtitle => 'Impacto estimado del pago por miembro.';

  @override
  String get membersImpactTitle => 'Impacto de los miembros';

  @override
  String get membersIncludedInExpense => 'Miembros incluidos';

  @override
  String get membersLabel => 'Miembros';

  @override
  String moreCount(Object count) {
    return '+$count más';
  }

  @override
  String get myFilter => 'Mi';

  @override
  String get myImpactTitle => 'mi impacto';

  @override
  String get firstNameHint => 'tu nombre';

  @override
  String get firstNameLabel => 'Nombre de pila';

  @override
  String get firstNameLengthValidation => 'El nombre debe tener entre 2 y 64 caracteres.';

  @override
  String get fullNameHint => 'John Smith';

  @override
  String get fullNameLabel => 'nombre completo';

  @override
  String get fullNameValidation => 'Ingrese el nombre y apellido (al menos 2 caracteres cada uno).';

  @override
  String get lastNameHint => 'tu apellido';

  @override
  String get lastNameLabel => 'Apellido';

  @override
  String get lastNameLengthValidation => 'El apellido debe tener entre 2 y 64 caracteres.';

  @override
  String get nameHint => 'Su nombre';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get nameLengthValidation => 'El nombre debe tener al menos 2 caracteres.';

  @override
  String get navActivities => 'Analítica';

  @override
  String get navAddTrip => 'Añadir viaje';

  @override
  String get navBalances => 'Saldos';

  @override
  String get navExpenses => 'Gastos';

  @override
  String get navFriends => 'Amigos';

  @override
  String get navHome => 'Hogar';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navRandom => 'Aleatorio';

  @override
  String get netLabel => 'Saldo neto';

  @override
  String get newPasswordLabel => 'Nueva contraseña';

  @override
  String get nicknameHint => 'como te veran tus amigos';

  @override
  String get nicknameLabel => 'Apodo';

  @override
  String get nicknameLengthValidation => 'El apodo debe tener al menos 2 caracteres.';

  @override
  String get noAccountQuestion => '¿Aún no tienes cuenta?';

  @override
  String get noBalancesYet => 'Aún no hay saldos.';

  @override
  String get noChangesToSave => 'No hay cambios para guardar.';

  @override
  String get noDirectExpenseLink => 'No se encontró ningún enlace directo de gasto único. Esta liquidación se calcula a partir del saldo total del viaje.';

  @override
  String get noExpenseImpactForMember => 'No hay impacto en los gastos para este miembro.';

  @override
  String noExpensesByUserYet(Object name) {
    return 'Aún no hay gastos para $name.';
  }

  @override
  String get noExpensesYet => 'Aún no hay gastos.';

  @override
  String get noExtraUsersToAdd => 'No hay usuarios adicionales para agregar.';

  @override
  String get noInternetDeleteQueued => 'Sin internet. Eliminar en cola.';

  @override
  String get noInternetExpenseQueued => 'Sin internet. Gastos en cola.';

  @override
  String get noInternetUpdateQueued => 'Sin internet. Actualización en cola.';

  @override
  String get noMatchingRows => 'No hay filas coincidentes.';

  @override
  String get noMembersFound => 'No se encontraron miembros.';

  @override
  String get noNewMembersAdded => 'Estas personas ya son miembros o tienen invitaciones pendientes.';

  @override
  String get noNotePlaceholder => 'Sin nota';

  @override
  String get notificationsToday => 'Hoy';

  @override
  String get notificationsEmptyBody => 'Aquí aparecerán novedades sobre viajes, gastos y amigos.';

  @override
  String get notificationsCached => 'Sin conexión: se muestran las notificaciones guardadas.';

  @override
  String get notificationsRefreshFailed => 'No se pudo actualizar. Se muestran las notificaciones anteriores.';

  @override
  String get notificationsJustNow => 'Ahora mismo';

  @override
  String notificationsMinutesAgo(int count) {
    return 'Hace $count min';
  }

  @override
  String notificationsHoursAgo(int count) {
    return 'Hace $count h';
  }

  @override
  String get notificationsUnread => 'Sin leer';

  @override
  String get noNotificationsYet => 'Aún no hay notificaciones.';

  @override
  String get noParticipantData => 'Sin datos de participantes.';

  @override
  String get noParticipantsSelected => 'No se seleccionó ningún participante.';

  @override
  String get noPaymentRowsInTrip => 'No hay filas de pago en este viaje.';

  @override
  String get noPaymentsNeeded => 'No se necesitan pagos.';

  @override
  String get noPicksYet => 'Aún no hay selecciones.';

  @override
  String get noSettlementActivityForMember => 'No hay actividad de liquidación para este miembro.';

  @override
  String get noSettlementRowsYet => 'Aún no hay disputas por acuerdos.';

  @override
  String get noSettlements => 'No hay liquidaciones';

  @override
  String get noTransferNeededForFilter => 'No se necesita transferencia para el filtro seleccionado.';

  @override
  String get noTransferRowsToShow => 'No hay filas de transferencia para mostrar.';

  @override
  String get noTripDataLoaded => 'No se cargaron datos de viaje.';

  @override
  String get noTripsYet => 'Aún no hay viajes.';

  @override
  String get noUsersFoundYet => 'Aún no se han encontrado usuarios.';

  @override
  String get notSetValue => 'No establecido';

  @override
  String get notYetConfirmedTitle => 'Aún no confirmado';

  @override
  String get noteHint => 'Cena, taxi, entradas...';

  @override
  String get noteLabel => 'Nota';

  @override
  String noteMustBeMaxChars(Object max) {
    return 'La nota debe tener como máximo $max caracteres.';
  }

  @override
  String get notificationFallbackTitle => 'Notificación';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String notificationHeadlineExpense(String name) {
    return '$name añadió un gasto';
  }

  @override
  String notificationHeadlineSentYou(String name, String amount) {
    return '$name te envió $amount';
  }

  @override
  String notificationHeadlineFriendRequest(String name) {
    return '$name quiere ser tu amigo';
  }

  @override
  String notificationHeadlineFriendAccepted(String name) {
    return '$name ahora es tu amigo';
  }

  @override
  String notificationHeadlineMentioned(String name) {
    return '$name te mencionó';
  }

  @override
  String notificationHeadlineCommented(String name) {
    return '$name comentó';
  }

  @override
  String notificationHeadlineInvited(String trip) {
    return 'Invitación a $trip';
  }

  @override
  String get notificationAnswerReceived => 'Recibido';

  @override
  String get notificationAnswerNotReceived => 'No recibido';

  @override
  String get notificationAnswerAccepted => 'Aceptado';

  @override
  String get notificationAnswerDeclined => 'Rechazado';

  @override
  String get notificationFriendInviteTitle => 'Solicitud de amistad';

  @override
  String notificationFriendInviteBody(Object name) {
    return '$name te envió una invitación de amistad.';
  }

  @override
  String get notificationFriendInviteBodyGeneric => 'Recibiste una invitación de amistad.';

  @override
  String get notificationFriendInviteAcceptedTitle => 'Invitación aceptada';

  @override
  String notificationFriendInviteAcceptedBody(Object name) {
    return '$name aceptó tu invitación de amistad.';
  }

  @override
  String get notificationFriendInviteAcceptedBodyGeneric => 'Tu invitación de amistad fue aceptada.';

  @override
  String get notificationFriendInviteRejectedTitle => 'Invitación rechazada';

  @override
  String notificationFriendInviteRejectedBody(Object name) {
    return '$name rechazó tu invitación de amistad.';
  }

  @override
  String get notificationFriendInviteRejectedBodyGeneric => 'Tu invitación de amistad fue rechazada.';

  @override
  String get notificationTripAddedTitle => 'Añadido al viaje';

  @override
  String notificationTripAddedBody(Object name, Object trip) {
    return '$name te añadió al viaje \"$trip\".';
  }

  @override
  String notificationTripAddedBodyNoActor(Object trip) {
    return 'Fuiste añadido al viaje \"$trip\".';
  }

  @override
  String get notificationTripAddedBodyGeneric => 'Fuiste añadido a un viaje.';

  @override
  String get notificationExpenseAddedTitle => 'Nuevo gasto añadido';

  @override
  String notificationExpenseAddedBodyWithTrip(Object amount, Object name, Object trip) {
    return '$name añadió un gasto de $amount en \"$trip\".';
  }

  @override
  String notificationExpenseAddedBodyWithNote(Object amount, Object name, Object note) {
    return '$name añadió un gasto de $amount: $note';
  }

  @override
  String get notificationExpenseAddedBodyGeneric => 'Se añadió un nuevo gasto.';

  @override
  String get notificationCommentMentionTitle => 'Te han mencionado en un comentario';

  @override
  String notificationCommentMentionBody(Object name, Object note) {
    return '$name te mencionó en un comentario sobre \"$note\".';
  }

  @override
  String notificationCommentMentionBodyGeneric(Object name) {
    return '$name te mencionó en un comentario.';
  }

  @override
  String get notificationTripFinishedTitle => 'Viaje finalizado';

  @override
  String notificationTripFinishedBodySettlementsReady(Object name, Object trip) {
    return '$name finalizó \"$trip\". Las liquidaciones están listas.';
  }

  @override
  String notificationTripFinishedBodyArchived(Object name, Object trip) {
    return '$name finalizó \"$trip\". El viaje está archivado.';
  }

  @override
  String notificationTripFinishedBodyNoActor(Object trip) {
    return '\"$trip\" fue finalizado.';
  }

  @override
  String get notificationTripFinishedBodyGeneric => 'Se actualizó el estado del viaje.';

  @override
  String get notificationMemberReadyToSettleTitle => 'Miembro marcado como listo';

  @override
  String notificationMemberReadyToSettleBody(Object name, Object trip) {
    return '$name está listo para liquidar en \"$trip\".';
  }

  @override
  String notificationMemberReadyToSettleBodyNoActor(Object trip) {
    return 'Un miembro está listo para liquidar en \"$trip\".';
  }

  @override
  String get notificationMemberReadyToSettleBodyGeneric => 'Un miembro está listo para liquidar.';

  @override
  String get notificationTripReadyToSettleTitle => 'Todos los miembros están listos';

  @override
  String notificationTripReadyToSettleBody(Object trip) {
    return 'Todos los miembros se marcaron como listos en \"$trip\". Puedes iniciar las liquidaciones.';
  }

  @override
  String get notificationTripReadyToSettleBodyGeneric => 'Todos los miembros están listos. Puedes iniciar las liquidaciones.';

  @override
  String get notificationSettlementReminderTitle => 'Recordatorio de liquidación';

  @override
  String notificationSettlementReminderBodyMarkSent(Object actor, Object amount, Object target) {
    return '$actor recordó a $target marcar $amount como enviado.';
  }

  @override
  String notificationSettlementReminderBodyConfirm(Object actor, Object amount, Object target) {
    return '$actor recordó a $target confirmar la recepción de $amount.';
  }

  @override
  String get notificationSettlementReminderBodyGeneric => 'Recibiste un recordatorio de liquidación.';

  @override
  String get notificationPaymentReminderTitle => 'Recordatorio de pago';

  @override
  String notificationPaymentReminderBody(Object amount, Object target, Object trip) {
    return 'Recordatorio: marca $amount como enviado a $target en \"$trip\".';
  }

  @override
  String get notificationPaymentReminderBodyGeneric => 'Recordatorio: marca el pago como enviado.';

  @override
  String get notificationConfirmationReminderTitle => 'Recordatorio de confirmación';

  @override
  String notificationConfirmationReminderBody(Object amount, Object payer, Object trip) {
    return 'Recordatorio: confirma la recepción de $amount de $payer en \"$trip\".';
  }

  @override
  String get notificationConfirmationReminderBodyGeneric => 'Recordatorio: confirma la recepción del pago.';

  @override
  String get notificationTripStartsTomorrowTitle => 'El viaje empieza mañana';

  @override
  String notificationTripStartsTomorrowBody(String trip) {
    return '«$trip» empieza mañana.';
  }

  @override
  String get notificationTripStartsTomorrowBodyGeneric => 'Tu viaje empieza mañana.';

  @override
  String get notificationQuickSplitAddedTitle => 'División rápida';

  @override
  String notificationQuickSplitAddedBodyWithNote(String name, String note) {
    return '$name te añadió a una división rápida: $note';
  }

  @override
  String notificationQuickSplitAddedBodyWithAmount(String name, String amount) {
    return '$name te añadió a una división rápida de $amount';
  }

  @override
  String get notificationQuickSplitAddedBodyGeneric => 'Te añadieron a una división rápida.';

  @override
  String get notificationSettlementSentTitle => 'Transferencia marcada como enviada';

  @override
  String notificationSettlementSentBody(Object amount, Object name) {
    return '$name marcó $amount como enviado para ti.';
  }

  @override
  String get notificationSettlementSentBodyGeneric => 'Se marcó una transferencia como enviada.';

  @override
  String get notificationSettlementConfirmedTitle => 'Transferencia confirmada';

  @override
  String notificationSettlementConfirmedBody(Object amount, Object name) {
    return '$name confirmó haber recibido $amount de ti.';
  }

  @override
  String get notificationSettlementConfirmedBodyGeneric => 'Se confirmó una transferencia.';

  @override
  String offlineQueuePendingChanges(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes',
      one: '$count cambio pendiente',
    );
    return 'Cola sin conexión: $_temp0';
  }

  @override
  String get syncAllSynced => 'Todo sincronizado';

  @override
  String syncChangesWaiting(Object count) {
    return '$count esperando sincronización';
  }

  @override
  String get syncFailedTapToRetry => 'Error de sincronización, toca para reintentar';

  @override
  String get offlineQueueStatus => 'Cola sin conexión';

  @override
  String get offlineStatus => 'Desconectado';

  @override
  String get onlineStatus => 'En línea';

  @override
  String get onlyCreatorCanFinishTrip => 'Sólo el creador del viaje puede finalizar el viaje.';

  @override
  String get openLabel => 'Abierto';

  @override
  String get openReceiptAction => 'Abrir recibo';

  @override
  String get openSettlements => 'Abrir liquidaciones';

  @override
  String get overviewTitle => 'Descripción general';

  @override
  String get owesLabel => 'Debe';

  @override
  String get paidByLabel => 'Pagado por';

  @override
  String get paidLabel => 'Pagado';

  @override
  String paidOwesLine(Object owes, Object paid) {
    return 'Pagado $paid - Debe $owes';
  }

  @override
  String get participantsEmptyMeansAll => 'Participantes (vacío = todos los miembros)';

  @override
  String get participantsTitle => 'Participantes';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordComplexityHelper => 'Utilice al menos 1 letra mayúscula, 1 número y 1 símbolo.';

  @override
  String get passwordComplexityValidation => 'La contraseña debe incluir 1 letra mayúscula, 1 número y 1 símbolo.';

  @override
  String get passwordMinLength => 'La contraseña debe tener al menos 8 caracteres.';

  @override
  String get passwordMinLengthShort => 'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get passwordResetComingSoon => 'La función para restablecer la contraseña estará disponible próximamente.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String payerName(Object name) {
    return '$name (pagador)';
  }

  @override
  String get pendingLabel => 'Pendiente';

  @override
  String get pendingPaymentsSubtitle => 'Los pagos aún esperan confirmación completa.';

  @override
  String get percentLabel => 'Por ciento';

  @override
  String get percentSplitMustBe100 => 'La división porcentual debe sumar exactamente 100%.';

  @override
  String percentWithValue(Object value) {
    return '$value';
  }

  @override
  String get percentagesLabel => 'Porcentajes';

  @override
  String get pickAtLeastOneParticipant => 'Elija al menos un participante.';

  @override
  String get pickMembersGenerateTurn => 'Elige participantes y sortea a la siguiente persona.';

  @override
  String pickedCycleCompleted(Object name) {
    return '$name eligió. Ciclo completado.';
  }

  @override
  String pickedUser(Object name) {
    return '$name eligió.';
  }

  @override
  String get profileRefreshCachedData => 'No se pudo actualizar el perfil. Mostrando datos almacenados en caché.';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileUpdated => 'Perfil actualizado.';

  @override
  String get uploadAvatarAction => 'Subir avatar';

  @override
  String get takePhotoAction => 'tomar una foto';

  @override
  String get chooseFromLibraryAction => 'Elija de la biblioteca';

  @override
  String get removeAvatarAction => 'Eliminar avatar';

  @override
  String get avatarUpdatedMessage => 'Avatar actualizado.';

  @override
  String get avatarRemovedMessage => 'Avatar eliminado.';

  @override
  String get avatarFileTooLarge => 'El archivo de avatar es demasiado grande (máximo 5 MB).';

  @override
  String get avatarPickFailed => 'No se pudo cargar la imagen de avatar.';

  @override
  String get queueAddExpense => 'Agregar gasto';

  @override
  String queueAddExpenseAmount(Object amount) {
    return 'En cola: agregar gasto $amount';
  }

  @override
  String get queueDeleteExpense => 'Eliminar gasto';

  @override
  String queueDeleteExpenseWithId(Object id) {
    return 'En cola: eliminar gasto #$id';
  }

  @override
  String get queuePendingStatus => 'Cola pendiente';

  @override
  String get queueUpdateExpense => 'Gasto de actualización';

  @override
  String queueUpdateExpenseWithId(Object id) {
    return 'En cola: actualizar gasto #$id';
  }

  @override
  String get queuedChange => 'cambio en cola';

  @override
  String queuedChangesTitle(Object count) {
    return 'Cambios en cola ($count)';
  }

  @override
  String queuedCountLabel(Object count) {
    return 'En cola ($count)';
  }

  @override
  String randomCycleDrawLeft(Object cycleNo, Object drawNo, Object remaining) {
    return 'Ciclo $cycleNo, dibuja $drawNo - $remaining a la izquierda';
  }

  @override
  String get receiptFallbackName => 'recibo';

  @override
  String get receiptLinkInvalid => 'El enlace del recibo no es válido.';

  @override
  String get receiptOptionalLabel => 'Recibo (opcional)';

  @override
  String get recentPicksTitle => 'Últimos sorteos';

  @override
  String get reloadProfile => 'Recargar perfil';

  @override
  String get rememberMe => 'Acuérdate de mí';

  @override
  String get removeCurrentReceipt => 'Eliminar recibo actual';

  @override
  String get repeatNewPasswordLabel => 'Repetir nueva contraseña';

  @override
  String get repeatPasswordLabel => 'Repita la contraseña';

  @override
  String get requestFailedTryAgain => 'La solicitud falló. Intentar otra vez.';

  @override
  String get retryAction => 'Rever';

  @override
  String get rowsLabel => 'Filas';

  @override
  String get backToLoginAction => 'Volver a iniciar sesión';

  @override
  String get saveAction => 'Ahorrar';

  @override
  String get saveCredentialsButton => 'Guardar credenciales';

  @override
  String get saveProfileButton => 'Guardar perfil';

  @override
  String get sendResetLinkButton => 'Enviar enlace de reinicio';

  @override
  String get searchUsersHint => 'Buscar personas por nombre o correo electrónico';

  @override
  String get selectedPeopleLabel => 'personas seleccionadas';

  @override
  String get noSearchMatches => 'No se encontraron usuarios coincidentes.';

  @override
  String get savingButton => 'Ahorro...';

  @override
  String get selectAtLeastTwoMembers => 'Seleccione al menos dos miembros.';

  @override
  String get selectMembersHint => 'Seleccionar miembros';

  @override
  String selectedFileLabel(Object name) {
    return 'Seleccionado: $name';
  }

  @override
  String get selectedLabel => 'Seleccionado';

  @override
  String get selectedUserFallback => 'Usuario seleccionado';

  @override
  String get settings => 'Ajustes';

  @override
  String get settleUpAction => 'Saldar cuentas';

  @override
  String get settledLabel => 'Saldado';

  @override
  String get settledStatus => 'Saldado';

  @override
  String get settlementActivitySubtitle => 'Transferencias vinculadas a este miembro.';

  @override
  String get settlementActivityTitle => 'Actividad de liquidación';

  @override
  String get settlementCompletedTitle => 'Liquidación completada';

  @override
  String settlementConfirmedProgress(Object confirmed, Object total) {
    return '$confirmed/$total confirmado';
  }

  @override
  String settlementCountLabel(Object count) {
    return 'Liquidaciones: $count';
  }

  @override
  String get settlementImpactTitle => 'Impacto del asentamiento';

  @override
  String settlementImpactWithFilter(Object name) {
    return 'Impacto de la liquidación: $name';
  }

  @override
  String get settlementInProgress => 'Liquidación en curso';

  @override
  String get settlementInProgressTitle => 'Liquidación en curso';

  @override
  String get settlementLabel => 'Liquidación';

  @override
  String get settlementOverviewArchivedSubtitle => 'Viaje archivado. Todos los asentamientos completados.';

  @override
  String get settlementOverviewInProgressSubtitle => 'Seguimiento de confirmaciones de liquidación.';

  @override
  String get settlementOverviewPreviewSubtitle => 'Vista previa de traslados para cuando finalice el viaje.';

  @override
  String get settlementPreview => 'Vista previa de la liquidación';

  @override
  String get settlementPreviewTitle => 'Vista previa de la liquidación';

  @override
  String get settlementProgressTripArchived => 'Viaje archivado';

  @override
  String settlementWithId(Object id) {
    return 'Acuerdo #$id';
  }

  @override
  String get settlements => 'Liquidaciones';

  @override
  String get settlementsAlreadyCompletedSubtitle => 'Liquidaciones ya completadas.';

  @override
  String get settlementsDone => 'Liquidaciones realizadas';

  @override
  String get settlingStatus => 'Asentamiento';

  @override
  String get shareUnit => 'parte';

  @override
  String get sharesLabel => 'Partes';

  @override
  String get sharesMustBePositiveIntegers => 'El número de partes debe ser un entero positivo.';

  @override
  String sharesWithValue(Object value) {
    return 'Partes: $value';
  }

  @override
  String get showActiveTrips => 'Mostrar viajes activos';

  @override
  String get signUpButton => 'Inscribirse';

  @override
  String get splitBreakdownSubtitle => 'Cómo se divide el gasto';

  @override
  String get splitBreakdownTitle => 'Desglose dividido';

  @override
  String get splitHintEqual => 'Dividir en partes iguales entre los participantes seleccionados.';

  @override
  String get splitHintExact => 'Ingrese el monto exacto para cada participante. La suma debe coincidir con el total.';

  @override
  String get splitHintPercent => 'Ingrese el porcentaje para cada participante. La suma debe ser 100%.';

  @override
  String get splitHintShares => 'Introduzca las unidades de participación (1, 2, 3...). El costo se divide proporcionalmente.';

  @override
  String get splitLabel => 'Dividir';

  @override
  String splitLabelValue(Object value) {
    return 'Dividir: $value';
  }

  @override
  String splitModeEqual(Object target) {
    return 'División igual ($target)';
  }

  @override
  String splitModeExact(Object target) {
    return 'Importes exactos ($target)';
  }

  @override
  String get splitModeLabel => 'Modo dividido';

  @override
  String splitModePercent(Object target) {
    return 'Porcentajes ($target)';
  }

  @override
  String splitModeShares(Object target) {
    return 'Partes ($target)';
  }

  @override
  String get statusConfirmed => 'Confirmado';

  @override
  String get statusPending => 'Pendiente';

  @override
  String get statusSent => 'Enviado';

  @override
  String get statusSuggested => 'sugerido';

  @override
  String statusWithValue(Object status) {
    return 'Estado: $status';
  }

  @override
  String get suggestedTransferDirections => 'Direcciones de pago sugeridas';

  @override
  String get suggestedTransferFromExpense => 'Transferencia sugerida de gasto';

  @override
  String suggestedTransferRows(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas de transferencia sugeridas',
      one: '$count fila de transferencia sugerida',
    );
    return '$_temp0';
  }

  @override
  String get suggestedTransfersSubtitle => 'Pagador esperado -> filas del receptor.';

  @override
  String get suggestedTransfersTitle => 'Transferencias sugeridas';

  @override
  String get summarySettledUp => 'Saldado';

  @override
  String get summaryYouAreOwed => 'Te deben';

  @override
  String get summaryYouOwe => 'Debes';

  @override
  String get syncAction => 'Sincronizar';

  @override
  String get syncNowAction => 'Sincronizar ahora';

  @override
  String get syncingStatus => 'Sincronización';

  @override
  String get tapToViewDetails => 'Toca para ver detalles';

  @override
  String get themeModeDark => 'Oscuro';

  @override
  String get themeModeDarkSubtitle => 'Oscuro suave (no negro puro)';

  @override
  String get themeModeLight => 'Luz';

  @override
  String get themeModeSystem => 'Sistema';

  @override
  String get themeModeSystemSubtitle => 'Usar la apariencia del dispositivo';

  @override
  String toDirection(Object name) {
    return 'A $name';
  }

  @override
  String get totalLabel => 'Total';

  @override
  String get travelerFallbackName => 'Viajero';

  @override
  String get tripAlreadyClosed => 'Viaje ya cerrado.';

  @override
  String get tripArchivedReadOnly => 'El viaje está archivado. Modo de solo lectura.';

  @override
  String get tripClosedExpenseEditingDisabled => 'El viaje está cerrado. La edición de gastos está deshabilitada.';

  @override
  String get tripClosedExpensesReadOnly => 'El viaje está cerrado. Los gastos son de solo lectura.';

  @override
  String get tripClosedRandomDisabled => 'El viaje está cerrado. El sorteo aleatorio está deshabilitado.';

  @override
  String tripCreated(Object name) {
    return 'Viaje \"$name\" creado.';
  }

  @override
  String get tripFinished => 'Viaje terminado.';

  @override
  String get tripFinishedCompleteSettlements => 'El viaje ha terminado. Completa las liquidaciones.';

  @override
  String get tripFinishedSettlementStarted => 'Viaje terminado. Se inició el asentamiento.';

  @override
  String get tripFullySettledArchived => 'Viaje totalmente liquidado y archivado.';

  @override
  String get tripNameHint => 'viaje de esquí a austria';

  @override
  String get tripNameLabel => 'Nombre del viaje';

  @override
  String get tripNameLengthValidation => 'El nombre del viaje debe tener al menos 2 caracteres.';

  @override
  String get tripSnapshotTitle => 'Instantánea del viaje';

  @override
  String get tripTitleShort => 'Viaje';

  @override
  String tripStatusWithValue(Object status) {
    return 'Estado del viaje: $status';
  }

  @override
  String tripWithId(Object id) {
    return 'Viaje #$id';
  }

  @override
  String get unexpectedErrorLoadingProfile => 'Error inesperado al cargar el perfil';

  @override
  String get unexpectedErrorLoadingTripData => 'Error inesperado al cargar los datos del viaje';

  @override
  String get unexpectedErrorLoadingTrips => 'Errores inesperados al cargar viajes';

  @override
  String get unexpectedErrorSavingChanges => 'Error inesperado al guardar cambios';

  @override
  String get unexpectedErrorSavingCredentials => 'Error inesperado al guardar credenciales';

  @override
  String get unexpectedErrorUpdatingProfile => 'Error inesperado al actualizar el perfil';

  @override
  String get unknownError => 'Error desconocido';

  @override
  String get unknownLabel => 'Desconocido';

  @override
  String get unreadLabel => 'No leído';

  @override
  String unreadUpdates(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actualizaciones sin leer',
      one: '$count actualización sin leer',
    );
    return '$_temp0';
  }

  @override
  String get missingTripRouteArgument => 'Falta el argumento de la ruta del viaje.';

  @override
  String userIdLabel(Object id) {
    return 'ID de usuario: $id';
  }

  @override
  String userPaidOwesNetLine(Object net, Object owes, Object paid) {
    return 'Pagado $paid - Debe $owes - Neto $net';
  }

  @override
  String userWithId(Object id) {
    return 'Usuario $id';
  }

  @override
  String get valueLabel => 'Valor';

  @override
  String get viewAllTrips => 'Ver todos los viajes';

  @override
  String get viewByPersonTitle => 'Ver por persona';

  @override
  String get whoOwesWhatSubtitle => 'Quién pagó y quién debe.';

  @override
  String get whoOwesWhatTitle => 'quien debe que';

  @override
  String whoOwesWhatWithFilter(Object name) {
    return 'Quién debe qué: $name';
  }

  @override
  String get whyPaymentExistsSubtitle => 'Filas de gastos que contribuyen a esta transferencia.';

  @override
  String get whyPaymentExistsTitle => '¿Por qué existe este pago?';

  @override
  String get youLabel => 'Tú';

  @override
  String get youSettledForExpense => 'Has saldado tu parte de este gasto.';

  @override
  String youShouldPay(Object amount) {
    return 'Deberías pagar $amount';
  }

  @override
  String youShouldReceive(Object amount) {
    return 'Deberías recibir $amount';
  }

  @override
  String get yourShare => 'Tu parte';

  @override
  String get yourTrips => 'Tus viajes';

  @override
  String get homeYourActiveTrips => 'Tus viajes activos';

  @override
  String get quickSplitsTitle => 'Divisiones rápidas';

  @override
  String get homeYourQuickSplits => 'Tus divisiones rápidas';

  @override
  String get quickSplitLabel => 'División rápida';

  @override
  String get quickSplitTargetHint => 'Sin viaje';

  @override
  String get expenseTargetTitle => 'Añadir a';

  @override
  String get expenseTargetChange => 'cambiar';

  @override
  String get quickSplitSplitAction => 'Dividir';

  @override
  String get quickSplitAddPerson => 'Añadir';

  @override
  String get quickSplitAddPersonTitle => 'Añadir a alguien';

  @override
  String get quickSplitNameHint => 'Nombre (sin la app)';

  @override
  String get quickSplitFriendsFailed => 'No se pudieron cargar los amigos. Puedes añadir un nombre.';

  @override
  String get quickSplitNeedTwoPeople => 'Añade al menos una persona más.';

  @override
  String get quickSplitShareResult => 'Compartir resultado';

  @override
  String quickSplitShareTotal(String amount, String name) {
    return 'Total $amount, pagó $name';
  }

  @override
  String get quickSplitShareFailed => 'No se pudo compartir.';

  @override
  String get quickSplitShareLinkTitle => 'Compartir un enlace';

  @override
  String get quickSplitShareLinkBody => 'Cualquiera con el enlace verá esta cuenta: quién pagó y la parte de cada persona. No necesita la app. El enlace dura 90 días.';

  @override
  String get quickSplitShareIncludeReceipt => 'Incluir la foto del recibo';

  @override
  String get quickSplitShareLinkAction => 'Compartir enlace';

  @override
  String quickSplitSharedUntil(String date) {
    return 'Compartido por enlace hasta el $date';
  }

  @override
  String get quickSplitStopSharing => 'Dejar de compartir';

  @override
  String get quickSplitStopSharingDone => 'El enlace ya no funciona.';

  @override
  String get quickSplitStopSharingFailed => 'No se pudo dejar de compartir.';

  @override
  String quickSplitPaidBy(String name) {
    return 'pagó $name';
  }

  @override
  String quickSplitOfTotal(String total) {
    return 'de $total';
  }

  @override
  String quickSplitYourPart(String amount) {
    return 'tu parte $amount';
  }

  @override
  String get quickSplitAddToTrip => 'Añadir a un viaje';

  @override
  String get quickSplitAddToTripHint => 'Pasa a ser un gasto del viaje';

  @override
  String get quickSplitAddToTripOnlyPayer => 'Solo quien pagó puede añadirla a un viaje.';

  @override
  String get quickSplitNoActiveTrip => 'No tienes ningún viaje activo.';

  @override
  String get quickSplitStillListed => 'Añadida al viaje, pero sigue en divisiones rápidas.';

  @override
  String get quickSplitDeleteTitle => '¿Eliminar la división rápida?';

  @override
  String get quickSplitDeleteMessage => 'Desaparece para todas las personas en ella.';

  @override
  String get quickSplitDeleted => 'División rápida eliminada';

  @override
  String get quickSplitsEmpty => 'Aquí aparecen las divisiones rápidas en las que estás.';

  @override
  String get quickSplitsLoadFailed => 'No se pudieron cargar las divisiones rápidas.';

  @override
  String get quickSplitsOffline => 'Las divisiones rápidas necesitan internet.';

  @override
  String get quickSplitsShowMore => 'Mostrar más';

  @override
  String get receiptButtonTooltip => 'Escanear o elegir un recibo';

  @override
  String get scanReceiptAction => 'Escanear recibo';

  @override
  String get homeYourArchivedTrips => 'Tus viajes archivados';

  @override
  String get authIntroSplitSmarter => 'Divida de forma más inteligente.';

  @override
  String get authIntroTravelFree => 'Viaja gratis.';

  @override
  String get authIntroTrackSharedCostsAcrossCurrenciesSettleInstantlyNo => 'Realice un seguimiento de los costos compartidos entre monedas y liquide al instante, sin pagarés incómodos.';

  @override
  String get authIntroPlanTogether => 'Planifiquen juntos.';

  @override
  String get authIntroPayClearly => 'Pague claramente.';

  @override
  String get authIntroCreateTripsSecondsAddFriendsKeepEveryExpense => 'Crea viajes en segundos, agrega amigos y mantén todos los gastos transparentes para todos.';

  @override
  String get authIntroSettleFast => 'Resolver rápido.';

  @override
  String get authIntroStayFriends => 'Sigan siendo amigos.';

  @override
  String get authIntroFromSharedDinnersFullTripsSplytoKeepsBalances => 'Desde cenas compartidas hasta viajes completos, Splyto mantiene un saldo justo y libre de estrés.';

  @override
  String get authIntroAppleSignFailedPleaseTryAgain => 'Error al iniciar sesión en Apple. Por favor inténtalo de nuevo.';

  @override
  String get authIntroGoogleSignFailedPleaseTryAgain => 'Error al iniciar sesión en Google. Por favor inténtalo de nuevo.';

  @override
  String get authIntroCreateAccount => 'Crea tu cuenta.';

  @override
  String get authIntroChooseSign => 'Elige cómo quieres registrarte.';

  @override
  String get authIntroContinueGoogle => 'Continuar con Google';

  @override
  String get authIntroContinueApple => 'Continuar con Apple';

  @override
  String get authIntroBack => 'Atrás';

  @override
  String get authIntroSplitSettled => 'División resuelta';

  @override
  String get authIntroParis3Friends => 'París · 3 amigos';

  @override
  String get authIntroGetStarted => 'empezar';

  @override
  String get authIntroAlreadyHaveAccount => '¿Ya tienes una cuenta?';

  @override
  String get authIntroSignIn => 'Iniciar sesión';

  @override
  String get authIntroSignUpWithEmail => 'Regístrese con correo electrónico';

  @override
  String get authIntroOr => 'O';

  @override
  String get authGoogleSignDidNotReturnIdToken => 'El inicio de sesión de Google no devolvió un token de identificación.';

  @override
  String get authAppleSignAvailableIosDevices => 'El inicio de sesión de Apple está disponible en dispositivos iOS.';

  @override
  String get authAppleSignNotAvailableDevice => 'El inicio de sesión de Apple no está disponible en este dispositivo.';

  @override
  String get authAppleSignDidNotReturnIdentityToken => 'El inicio de sesión de Apple no devolvió un token de identidad.';

  @override
  String get authCancel => 'Cancelar';

  @override
  String get authSendLink => 'Enviar enlace';

  @override
  String get authEmailNotVerifiedEnterEmailRequestVerificationLink => 'El correo electrónico no está verificado. Ingrese su correo electrónico para solicitar el enlace de verificación.';

  @override
  String get authEmailNotVerified => 'Correo electrónico no verificado';

  @override
  String authSendVerificationLinkEmail(Object email) {
    return '¿Enviar enlace de verificación a $email?';
  }

  @override
  String get authVerificationLinkSentCheckEmail => 'Enlace de verificación enviado. Revisa tu correo electrónico.';

  @override
  String get authCouldNotSendVerificationLinkPleaseTryAgain => 'No se pudo enviar el enlace de verificación. Por favor inténtalo de nuevo.';

  @override
  String get authVerificationEmailSentPleaseVerifyEmailBeforeLogging => 'Correo electrónico de verificación enviado. Por favor verifique su correo electrónico antes de iniciar sesión.';

  @override
  String get authVerifyEmail => 'Verifica tu correo electrónico';

  @override
  String get authEmailLabel => 'Correo electrónico:';

  @override
  String get authClose => 'Cerca';

  @override
  String get authResendLink => 'Reenviar enlace';

  @override
  String get profileAppSettingsSectionTitle => 'CONFIGURACIÓN DE LA APLICACIÓN';

  @override
  String get profileEmailVerified => 'Verificado';

  @override
  String get profileEmailNotVerified => 'Sin verificar';

  @override
  String get profileEmailSendVerification => 'Enviar enlace';

  @override
  String get profileEmailVerificationSent => 'Correo de verificación enviado. Revisa tu bandeja de entrada.';

  @override
  String get profileAccountSectionTitle => 'CUENTA';

  @override
  String get profileAccountSettings => 'Ajustes de la cuenta';

  @override
  String get profileChangePhoto => 'Cambiar foto de perfil';

  @override
  String get profileAppearance => 'Apariencia';

  @override
  String get profileThemeDisplayMode => 'Tema y modo de visualización';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get profileDisplayLanguage => 'Idioma de visualización';

  @override
  String get profileNotificationsSectionHeading => 'NOTIFICACIONES';

  @override
  String get profileAppBanners => 'Banners en la aplicación';

  @override
  String get profileShowNewNotificationBannersInsideApp => 'Mostrar nuevos banners de notificación dentro de la aplicación';

  @override
  String get profilePushNotificationsTitle => 'Notificaciones push';

  @override
  String get profilePhoneNotificationsExpensesFriendsTripsSettlements => 'Notificaciones telefónicas de gastos, amigos, viajes y liquidaciones.';

  @override
  String get profileSupportSectionHeading => 'APOYO';

  @override
  String get profileContactUs => 'Contáctenos';

  @override
  String get profileReportBugSuggestion => 'Informar error/sugerencia';

  @override
  String get profileRateSplyto => 'Califica Splyto';

  @override
  String get profileLeaveStoreRating => 'Deja una calificación de tienda';

  @override
  String get profileSecuritySectionHeading => 'SEGURIDAD';

  @override
  String get profileAccountAndSecurity => 'Cuenta y seguridad';

  @override
  String get profileHelpTitle => 'Ayuda';

  @override
  String get profileChangePassword => 'Cambiar la contraseña';

  @override
  String get profileUpdateAccountPassword => 'Actualizar contraseña de cuenta';

  @override
  String get profileDangerZoneSectionHeading => 'ZONA DE PELIGRO';

  @override
  String get profileManageAccountAccess => 'Administrar el acceso a la cuenta';

  @override
  String get profileMadeWithLabel => 'Hecho con';

  @override
  String get profileStoreRatingActionWillConnectedNextStep => 'La acción de calificación de la tienda se conectará en el siguiente paso.';

  @override
  String get profileFailedSaveNotificationSettings => 'No se pudo guardar la configuración de notificaciones.';

  @override
  String get profilePushNotificationsSectionTitle => 'NOTIFICACIONES PUSH';

  @override
  String get profileInAppBannersSectionTitle => 'BANNERS EN LA APLICACIÓN';

  @override
  String get profileInAppTripMemberAddedTitle => 'Miembro añadido al viaje';

  @override
  String get profileInAppAutoSettlementReminderTitle => 'Recordatorio automático de liquidación';

  @override
  String get profileExpenseUpdates => 'Actualizaciones de gastos';

  @override
  String get profileExpenseAddedBannersInsideApp => 'Banners dentro de la app cuando se añade un gasto';

  @override
  String get profileExpenseAddedNotificationsPhone => 'Notificaciones de gastos añadidos al teléfono';

  @override
  String get profileFriendInvites => 'Invitaciones de amigos';

  @override
  String get profileFriendInvitesBannersInsideApp => 'Banners dentro de la app sobre solicitudes y respuestas de amistad';

  @override
  String get profileFriendRequestResponseNotifications => 'Notificaciones de solicitud y respuesta de amistad.';

  @override
  String get profileTripUpdates => 'Actualizaciones de viaje';

  @override
  String get profileTripUpdatesBannersInsideApp => 'Banners dentro de la app sobre el estado del viaje y de los miembros';

  @override
  String get profileTripLifecycleMemberStatusChanges => 'Cambios en el ciclo de vida del viaje y el estado de los miembros';

  @override
  String get profileSettlementUpdates => 'Actualizaciones de liquidación';

  @override
  String get profileSettlementUpdatesBannersInsideApp => 'Banners dentro de la app sobre pagos marcados como enviados y confirmados';

  @override
  String get profileMarkedSentConfirmedPaymentUpdates => 'Actualizaciones de pago marcadas enviadas y confirmadas';

  @override
  String get profileRemoveImage => 'Quitar imagen';

  @override
  String get profileAddDetailsAttachScreenshotBeforeSending => 'Agregue detalles o adjunte captura de pantalla antes de enviar';

  @override
  String get profileCouldNotOpenWebsite => 'No se pudo abrir el sitio web.';

  @override
  String get profileOpenWebsiteQuestion => '¿Abrir sitio web?';

  @override
  String get profileOpenPortfolioAction => 'Abrir portafolio.egm.lv';

  @override
  String get profileImageFormatNotSupportedDevicePleaseChooseJpg => 'Este formato de imagen no es compatible con este dispositivo. Elija JPG o PNG.';

  @override
  String get profileEditSetValidEmailEditProfileChangingPassword => 'Se necesita un correo electrónico válido en la cuenta para cambiar la contraseña. Contacta con soporte si falta o es incorrecto.';

  @override
  String get profileEditDeletionLinkSentEmail => 'Enlace de eliminación enviado a su correo electrónico.';

  @override
  String get profileEditCouldNotSendDeletionLinkTryAgain => 'No se pudo enviar el enlace de eliminación. Por favor inténtalo de nuevo.';

  @override
  String get profileEditEnterCurrentPasswordChangeEmail => 'Ingrese la contraseña actual para cambiar el correo electrónico.';

  @override
  String get profileEditVerificationWasSentNewEmailSecurityNoticeWas => 'La verificación fue enviada al nuevo correo electrónico. El aviso de seguridad fue enviado a su correo electrónico actual.';

  @override
  String get profileEditOverviewCurrency => 'Tu moneda';

  @override
  String get profileEditPaymentMethod => 'Método de pago';

  @override
  String get profileEditBankTransferRevolutPaypalMe => 'Transferencia bancaria, Revolut, PayPal.me';

  @override
  String get profileEditEnterPasswordOptionalGoogleApple => 'Ingrese su contraseña (opcional para Google/Apple)';

  @override
  String get profileEditSendDeletionLinkEmail => 'Enviar enlace de eliminación al correo electrónico';

  @override
  String get profileEditBackProfile => 'Volver al perfil';

  @override
  String get profileEditSetValidEmailProfileChangingPassword => 'Establezca un correo electrónico válido en el perfil antes de cambiar la contraseña.';

  @override
  String get profileEditPasswordUpdated => 'Contraseña actualizada.';

  @override
  String get profileEditFailedUpdatePassword => 'No se pudo actualizar la contraseña.';

  @override
  String profileEditEmail(Object email) {
    return 'Cuenta: $email';
  }

  @override
  String get profileEditPrimary => 'Primario';

  @override
  String get profileEditSearchCurrency => 'Buscar moneda';

  @override
  String get profileEditNoCurrenciesFound => 'No se encontraron monedas';

  @override
  String get profileEditOverviewTotalsConvertedCurrency => 'Tu parte en Inicio también se suma en esta moneda, y los viajes nuevos empiezan con ella.';

  @override
  String get profileEditPaymentInfoUpdated => 'Información de pago actualizada.';

  @override
  String get profileEditCouldNotSavePaymentInfoTryAgain => 'No se pudo guardar la información de pago. Por favor inténtalo de nuevo.';

  @override
  String get profileEditCurrentPassword => 'Contraseña actual';

  @override
  String get profileEditBankTransferIbanSwift => 'Transferencia bancaria (IBAN/SWIFT)';

  @override
  String get profileEditIbanSwift => 'IBAN+SWIFT';

  @override
  String get profileEditRevtagRevolutMe => 'Revtag/revolut.me';

  @override
  String get profileEditPaypalMeLink => 'enlace paypal.me';

  @override
  String get profileEditChoosePaymentMethod => 'Elige el método de pago';

  @override
  String get profileEditTapChange => 'Toca para cambiar';

  @override
  String get profileEditUkTransfersSortCode6DigitsNumber8 => 'Para transferencias al Reino Unido, el código de clasificación debe tener 6 dígitos y el número de cuenta 8 dígitos.';

  @override
  String get profileEditPaymentInfo => 'Información de pago';

  @override
  String get profileEditSaveDetails => 'Guardar detalles';

  @override
  String get profileEditBankRegion => 'Región bancaria';

  @override
  String get profileEditEurope => 'Europa';

  @override
  String get profileEditSortCode => 'ordenar código';

  @override
  String get profileEditExample112233 => 'Ejemplo: 112233';

  @override
  String get profileEditNumber => 'Número de cuenta';

  @override
  String get profileEdit8Digits => '8 dígitos';

  @override
  String get profileEditUkDomesticTransfersSortCodeNumber => 'Para transferencias nacionales en el Reino Unido, utilice el código de clasificación + número de cuenta.';

  @override
  String get profileEditExampleLv80bank0000435195001 => 'Ejemplo: LV80BANK0000435195001';

  @override
  String get profileEdit811Chars => '8 u 11 caracteres';

  @override
  String get profileEditHolderNameTakenProfileFullName => 'El nombre del titular de la cuenta se toma del nombre completo del perfil.';

  @override
  String get profileEditRevolutMeUsername => 'revolut.me/username';

  @override
  String get profileEditRevtag => 'etiqueta rev';

  @override
  String get profileEditUsername => '@username';

  @override
  String get profileEditPaypalMeUsernameUsername => 'paypal.me/nombredeusuario o nombre de usuario';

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
  String get imageCropperAdjustAvatar => 'Ajustar avatar';

  @override
  String get imageCropperAdjustTripImage => 'Ajustar imagen del viaje';

  @override
  String get receiptCropHint => 'Arrastra los bordes para encuadrar todo el recibo.';

  @override
  String get imageCropRotate => 'Girar foto';

  @override
  String get imageCropReset => 'Restablecer recorte';

  @override
  String get imageCropEditAction => 'Editar recorte';

  @override
  String get imageCropZoomIn => 'Acercar';

  @override
  String get imageCropZoomOut => 'Alejar';

  @override
  String get imageCropZoomOnly => 'Solo se guardó la versión recortada de esta foto, así que solo puedes acercarla.';

  @override
  String get imageCropLoadFailed => 'No se pudo abrir esta foto.';

  @override
  String get imageCropSaveFailed => 'No se pudo guardar el nuevo recorte. Inténtalo de nuevo.';

  @override
  String get imageCropChanged => 'Esta foto ha cambiado entretanto. Cierra esta pantalla y vuelve a abrirla.';

  @override
  String get copyAction => 'Copiar';

  @override
  String get currencyNameEur => 'Euro';

  @override
  String get currencyNameGbp => 'Libra esterlina';

  @override
  String get currencyNameChf => 'Franco suizo';

  @override
  String get currencyNameNok => 'Corona noruega';

  @override
  String get currencyNameSek => 'Corona sueca';

  @override
  String get currencyNameDkk => 'Corona danesa';

  @override
  String get currencyNamePln => 'Zloty polaco';

  @override
  String get currencyNameCzk => 'Corona checa';

  @override
  String get currencyNameHuf => 'Forinto húngaro';

  @override
  String get currencyNameRon => 'Leu rumano';

  @override
  String get currencyNameBgn => 'Lev búlgaro';

  @override
  String get currencyNameIsk => 'Corona islandesa';

  @override
  String get currencyNameAll => 'Lek albanés';

  @override
  String get currencyNameBam => 'Marco convertible de Bosnia y Herzegovina';

  @override
  String get currencyNameByn => 'Rublo bielorruso';

  @override
  String get currencyNameMdl => 'Leu moldavo';

  @override
  String get currencyNameMkd => 'Denar macedonio';

  @override
  String get currencyNameRsd => 'Dinar serbio';

  @override
  String get currencyNameUah => 'Grivna ucraniana';

  @override
  String get currencyNameGel => 'Lari georgiano';

  @override
  String get currencyNameTry => 'Lira turca';

  @override
  String get currencyNameUsd => 'Dólar estadounidense';

  @override
  String get currencyNameJpy => 'Yen japonés';

  @override
  String get currencyNameCny => 'Yuan chino';

  @override
  String get currencyNameCad => 'Dólar canadiense';

  @override
  String get currencyNameAud => 'Dólar australiano';

  @override
  String get currencyNameRub => 'Rublo ruso';

  @override
  String get currencyNameMxn => 'Peso mexicano';

  @override
  String get currencyNameBrl => 'Real brasileño';

  @override
  String get currencyNameArs => 'Peso argentino';

  @override
  String get currencyNameClp => 'Peso chileno';

  @override
  String get currencyNameCop => 'Peso colombiano';

  @override
  String get currencyNamePen => 'Sol peruano';

  @override
  String get currencyNameUyu => 'Peso uruguayo';

  @override
  String get currencyNameBob => 'Boliviano';

  @override
  String get currencyNamePyg => 'Guaraní paraguayo';

  @override
  String get currencyNameCrc => 'Colón costarricense';

  @override
  String get currencyNameDop => 'Peso dominicano';

  @override
  String get currencyNameGtq => 'Quetzal guatemalteco';

  @override
  String get currencyNamePab => 'Balboa panameño';

  @override
  String get currencyNameHnl => 'Lempira hondureño';

  @override
  String get currencyNameNio => 'Córdoba oro';

  @override
  String get currencyNameJmd => 'Dólar jamaicano';

  @override
  String get currencyNameBbd => 'Dólar barbadense';

  @override
  String get currencyNameBsd => 'Dólar bahameño';

  @override
  String get currencyNameTtd => 'Dólar de Trinidad y Tobago';

  @override
  String get currencyNameXcd => 'Dólar del Caribe Oriental';

  @override
  String get currencyNameBzd => 'Dólar beliceño';

  @override
  String get currencyNameAwg => 'Florín arubeño';

  @override
  String get currencyNameBmd => 'Dólar bermudeño';

  @override
  String get currencyNameKyd => 'Dólar de las Islas Caimán';

  @override
  String get currencyNameKrw => 'Won surcoreano';

  @override
  String get currencyNameInr => 'Rupia india';

  @override
  String get currencyNameThb => 'Bat tailandés';

  @override
  String get currencyNameVnd => 'Dong vietnamita';

  @override
  String get currencyNameIdr => 'Rupia indonesia';

  @override
  String get currencyNameMyr => 'Ringit malasio';

  @override
  String get currencyNameSgd => 'Dólar singapurense';

  @override
  String get currencyNamePhp => 'Peso filipino';

  @override
  String get currencyNameHkd => 'Dólar hongkonés';

  @override
  String get currencyNameTwd => 'Nuevo dólar taiwanés';

  @override
  String get currencyNameLkr => 'Rupia esrilanquesa';

  @override
  String get currencyNameNpr => 'Rupia nepalí';

  @override
  String get currencyNameBdt => 'Taka bangladesí';

  @override
  String get currencyNamePkr => 'Rupia pakistaní';

  @override
  String get currencyNameKhr => 'Riel camboyano';

  @override
  String get currencyNameLak => 'Kip laosiano';

  @override
  String get currencyNameMmk => 'Kiat de Myanmar';

  @override
  String get currencyNameMnt => 'Tugrik mongol';

  @override
  String get currencyNameMop => 'Pataca macaense';

  @override
  String get currencyNameBnd => 'Dólar bruneano';

  @override
  String get currencyNameMvr => 'Rufiya maldiva';

  @override
  String get currencyNameBtn => 'Gultrum butanés';

  @override
  String get currencyNameKzt => 'Tengue kazajo';

  @override
  String get currencyNameUzs => 'Sum uzbeko';

  @override
  String get currencyNameKgs => 'Som kirguís';

  @override
  String get currencyNameTjs => 'Somoni tayiko';

  @override
  String get currencyNameAzn => 'Manat azerbaiyano';

  @override
  String get currencyNameAmd => 'Dram armenio';

  @override
  String get currencyNameAed => 'Dírham de los Emiratos Árabes Unidos';

  @override
  String get currencyNameSar => 'Rial saudí';

  @override
  String get currencyNameQar => 'Rial catarí';

  @override
  String get currencyNameOmr => 'Rial omaní';

  @override
  String get currencyNameKwd => 'Dinar kuwaití';

  @override
  String get currencyNameBhd => 'Dinar bareiní';

  @override
  String get currencyNameJod => 'Dinar jordano';

  @override
  String get currencyNameIls => 'Nuevo séquel israelí';

  @override
  String get currencyNameLbp => 'Libra libanesa';

  @override
  String get currencyNameIqd => 'Dinar iraquí';

  @override
  String get currencyNameZar => 'Rand sudafricano';

  @override
  String get currencyNameEgp => 'Libra egipcia';

  @override
  String get currencyNameMad => 'Dírham marroquí';

  @override
  String get currencyNameTnd => 'Dinar tunecino';

  @override
  String get currencyNameDzd => 'Dinar argelino';

  @override
  String get currencyNameKes => 'Chelín keniano';

  @override
  String get currencyNameTzs => 'Chelín tanzano';

  @override
  String get currencyNameUgx => 'Chelín ugandés';

  @override
  String get currencyNameRwf => 'Franco ruandés';

  @override
  String get currencyNameEtb => 'Bir etíope';

  @override
  String get currencyNameGhs => 'Cedi ghanés';

  @override
  String get currencyNameNgn => 'Naira nigeriano';

  @override
  String get currencyNameXof => 'Franco CFA de África Occidental';

  @override
  String get currencyNameXaf => 'Franco CFA de África Central';

  @override
  String get currencyNameMur => 'Rupia mauriciana';

  @override
  String get currencyNameScr => 'Rupia seychellense';

  @override
  String get currencyNameNad => 'Dólar namibio';

  @override
  String get currencyNameBwp => 'Pula botsuano';

  @override
  String get currencyNameZmw => 'Kuacha zambiano';

  @override
  String get currencyNameMzn => 'Metical mozambiqueño';

  @override
  String get currencyNameAoa => 'Kuanza angoleño';

  @override
  String get currencyNameMga => 'Ariari malgache';

  @override
  String get currencyNameCve => 'Escudo de Cabo Verde';

  @override
  String get currencyNameGmd => 'Dalasi gambiano';

  @override
  String get currencyNameNzd => 'Dólar neozelandés';

  @override
  String get currencyNameFjd => 'Dólar fiyiano';

  @override
  String get currencyNameXpf => 'Franco CFP';

  @override
  String get currencyNameWst => 'Tala samoano';

  @override
  String get currencyNameVuv => 'Vatu vanuatense';

  @override
  String get currencyNameTop => 'Paanga tongano';

  @override
  String get currencyNamePgk => 'Kina papú';

  @override
  String get expenseCategoryFood => 'Comida';

  @override
  String get expenseCategoryGroceries => 'Supermercado';

  @override
  String get expenseCategoryFuel => 'Combustible';

  @override
  String get expenseCategoryTransport => 'Transporte';

  @override
  String get expenseCategoryAccommodation => 'Alojamiento';

  @override
  String get expenseCategoryActivities => 'Actividades';

  @override
  String get expenseCategoryTickets => 'Entradas';

  @override
  String get expenseCategoryShopping => 'Compras';

  @override
  String get expenseCategoryParty => 'Fiesta';

  @override
  String get expenseCategoryParking => 'Aparcamiento';

  @override
  String get expenseCategoryOther => 'Otros';

  @override
  String get shellTripAlreadyInListOpened => 'Viaje ya en tu lista. Lo abrí para ti.';

  @override
  String get shellJoinedTripFromInviteLink => 'Viaje unido desde el enlace de invitación.';

  @override
  String get shellFailedToOpenInviteLink => 'No se pudo abrir el enlace de invitación.';

  @override
  String get shellFailedToOpenFriendLink => 'No se pudo abrir el enlace de amigo.';

  @override
  String get shellTripInviteTitle => 'invitación de viaje';

  @override
  String get shellNoAction => 'No';

  @override
  String get shellYesAction => 'Sí';

  @override
  String get shellOnlyTripCreatorCanDelete => 'Sólo el creador del viaje puede eliminar este viaje.';

  @override
  String get shellOnlyActiveTripsCanDelete => 'Sólo se pueden eliminar los viajes activos.';

  @override
  String shellDeleteTriplabelAllowedOnlyBeforeAnyExpensesAdded(Object tripLabel) {
    return '¿Eliminar \"$tripLabel\"? Esto se permite sólo antes de que se agreguen los gastos.';
  }

  @override
  String get shellTripDeleted => 'Viaje eliminado.';

  @override
  String get shellFailedToDeleteTrip => 'No se pudo eliminar el viaje.';

  @override
  String get shellFailedToLoadNotifications => 'No se pudieron cargar las notificaciones.';

  @override
  String shellNewNotificationTitle(Object title) {
    return 'Nueva notificación: $title';
  }

  @override
  String get shellFailedToUpdateNotifications => 'No se pudieron actualizar las notificaciones.';

  @override
  String get shellMarkAllAsReadAction => 'Marcar todo como leído';

  @override
  String get shellNewSection => 'Nuevo';

  @override
  String get shellEarlierSection => 'Más temprano';

  @override
  String get shellShowMoreEarlierAction => 'Mostrar más antes';

  @override
  String get shellLoadingMore => 'Cargando más...';

  @override
  String get shellLoadMoreNotificationsAction => 'Cargar más notificaciones';

  @override
  String get shellTripNoLongerAvailable => 'Este viaje ya no está disponible.';

  @override
  String get shellFailedToOpenTrip => 'No se pudo abrir el viaje.';

  @override
  String get pushExpenseNotFound => 'Este gasto ya no está en el viaje.';

  @override
  String get shellYesterday => 'Ayer';

  @override
  String shellInviteAlreadyMemberOpenTripNow(Object inviterName, Object tripName) {
    return 'Ya eres miembro de \"$tripName\". ¿Abrir este viaje ahora?\n\nInvitado por: $inviterName';
  }

  @override
  String shellInviteJoinTripQuestion(Object inviterName, Object tripName) {
    return '¿Quieres unirte al viaje \"$tripName\"?\n\nInvitado por: $inviterName';
  }

  @override
  String tripsSelectedImage(Object arg1) {
    return 'Imagen seleccionada: $arg1';
  }

  @override
  String get tripsTripImageAlreadySet => 'La imagen del viaje ya está establecida.';

  @override
  String get tripsTripCreatedButImageUploadFailed => 'Viaje creado, pero la carga de la imagen falló.';

  @override
  String tripsTripCreatedButImageUploadFailedWithReason(Object arg1) {
    return 'Viaje creado, pero la carga de la imagen falló: $arg1';
  }

  @override
  String get tripsJoinTripViaInvite => 'Unirse al viaje mediante invitación';

  @override
  String get tripsTotalTrips => 'Total de viajes';

  @override
  String get tripsTotalSpent => 'Gasto total';

  @override
  String get tripsMixedCurrencies => 'Monedas mixtas';

  @override
  String get tripsShowActive => 'Mostrar activos';

  @override
  String get tripsSeeAll => 'Ver todo';

  @override
  String get tripsGridView => 'Vista de cuadrícula';

  @override
  String get tripsListView => 'Vista de lista';

  @override
  String get tripsAddNewTrip => 'Añadir viaje';

  @override
  String get tripsLoadMore => 'Cargar más';

  @override
  String tripsDeleteThisIsAllowedOnlyBeforeAnyExpensesAreAdded(Object arg1) {
    return '¿Eliminar \"$arg1\"? Esto solo está permitido antes de añadir cualquier gasto.';
  }

  @override
  String get tripsTripDates => 'Fechas del viaje';

  @override
  String get tripsFrom => 'Desde';

  @override
  String get tripsSelectDate => 'Seleccionar fecha';

  @override
  String get tripsTo => 'Hasta';

  @override
  String get tripsMainCurrency => 'Moneda principal';

  @override
  String get tripsSelectStartDate => 'Elige cuándo empieza el viaje.';

  @override
  String get tripsEndDateOptional => 'Opcional';

  @override
  String get tripsClearEndDate => 'Quitar fecha de fin';

  @override
  String get tripsTripEndDateMustBeOnOrAfterStartDate => 'La fecha de fin del viaje debe ser igual o posterior a la fecha de inicio.';

  @override
  String get tripsTripPeriodFormatIsInvalidPleasePickDatesAgain => 'El formato del período del viaje no es válido. Selecciona las fechas de nuevo.';

  @override
  String get tripsYouAreAlreadyAMemberOfThisTrip => 'Ya eres miembro de este viaje.';

  @override
  String get tripsJoinedTripSuccessfully => 'Te uniste al viaje correctamente.';

  @override
  String get tripsFailedToJoinTripFromInvite => 'No se pudo unir al viaje desde la invitación.';

  @override
  String get tripsJoinTrip => 'Unirse al viaje';

  @override
  String get tripsPasteInviteLinkOrInviteToken => 'Pega un enlace de invitación o un token de invitación.';

  @override
  String get tripsHttpsInviteNorthSeaAbc123def4 => 'https://.../?invite=north-sea-abc123def4';

  @override
  String get tripsEnterAValidInviteLinkOrToken => 'Introduce un enlace o token de invitación válido.';

  @override
  String get tripsClipboardIsEmpty => 'El portapapeles está vacío.';

  @override
  String get tripsPaste => 'Pegar';

  @override
  String get tripsJoin => 'Unirse';

  @override
  String get workspaceTripMembers => 'Miembros del viaje';

  @override
  String get workspaceFailedToLoadFriends => 'No se pudieron cargar los amigos.';

  @override
  String get workspaceFailedToGenerateInviteLink => 'No se pudo generar el enlace de invitación.';

  @override
  String get workspaceInviteLink => 'Enlace de invitación';

  @override
  String get workspaceGeneratingInviteLink => 'Generando enlace de invitación...';

  @override
  String get workspaceInviteLinkUnavailable => 'Enlace de invitación no disponible.';

  @override
  String get workspaceCopyInviteLink => 'Copiar enlace de invitación';

  @override
  String get workspaceInviteLinkCopied => 'Enlace de invitación copiado.';

  @override
  String workspaceExpiresUtc(Object arg1) {
    return 'Caduca: $arg1 UTC';
  }

  @override
  String get workspaceNoFriendsAvailableAddFriendsFirst => 'No hay amigos disponibles. Añade amigos primero.';

  @override
  String get workspaceSettle => 'Liquidar';

  @override
  String get workspaceOwesToTheGroup => 'Debe al grupo';

  @override
  String get workspaceGetsBackFromGroup => 'Debe recibir dinero del grupo';

  @override
  String get workspaceShowingTop4ByBalanceDifference => 'Mostrando los 4 principales por diferencia de saldo.';

  @override
  String get workspaceOpenFlow => 'Detalles';

  @override
  String get workspaceFriend => 'Amigo';

  @override
  String get workspaceSettlementTransfer => 'Transferencia de liquidación';

  @override
  String get workspaceCompleted => 'Completado';

  @override
  String get workspaceWaitingForConfirmation => 'Esperando confirmación';

  @override
  String get workspaceWaitingForPayment => 'Esperando pago';

  @override
  String get workspaceActionNeeded => 'Acción necesaria';

  @override
  String workspacePaymentSToMarkAsSentToConfirmAsReceived(Object arg1, Object arg2) {
    return '$arg1 pago(s) por marcar como enviados, $arg2 por confirmar como recibidos.';
  }

  @override
  String get workspaceReadyToSettle => 'Listo para liquidar';

  @override
  String get workspaceAllMembersAreReadyYouCanStartSettlements => 'Todos los miembros están listos. Puedes iniciar las liquidaciones.';

  @override
  String get workspaceWaitingForEveryoneToMarkReady => 'Esperando a que todos se marquen como listos.';

  @override
  String get workspaceIMReady => 'Estoy listo';

  @override
  String get workspaceConfirmThatYouAddedAllYourExpenses => 'Confirma que has añadido todos tus gastos.';

  @override
  String get workspaceFinishButtonUnlocksOnceEveryoneMarksReady => 'El botón Finalizar se desbloquea cuando todos se marcan como listos.';

  @override
  String get workspaceGetsBackFromTheGroup => 'Debe recibir dinero del grupo';

  @override
  String get workspaceSettledWithTheGroup => 'Liquidado con el grupo';

  @override
  String get workspaceTotalPaid => 'Total pagado';

  @override
  String get workspaceTotalOwes => 'Deuda total';

  @override
  String get workspaceTransactionHistory => 'Historial de transacciones';

  @override
  String get workspaceNoTransactionsYetForThisMember => 'Aún no hay transacciones para este miembro.';

  @override
  String workspaceSettlements(Object arg1) {
    return 'Liquidaciones: $arg1';
  }

  @override
  String get workspaceAllMembersMustMarkReadyBeforeStartingSettlements => 'Todos los miembros deben marcarse como listos antes de iniciar las liquidaciones.';

  @override
  String get workspaceYouMarkedYourselfReadyToSettle => 'Te marcaste como listo para liquidar.';

  @override
  String get workspaceReadyToSettleMarkRemoved => 'Se eliminó la marca de listo para liquidar.';

  @override
  String get workspaceReminderSent => 'Recordatorio enviado.';

  @override
  String get workspaceInviteLinkOrAddFromFriends => 'Enlace de invitación o añadir desde amigos';

  @override
  String get workspaceOnlyTripCreatorCanEditThisTrip => 'Solo el creador del viaje puede editar este viaje.';

  @override
  String get workspaceTripUpdated => 'Viaje actualizado.';

  @override
  String get workspaceFailedToUpdateTrip => 'No se pudo actualizar el viaje.';

  @override
  String get workspaceNoMembersSelectedYet => 'Aún no hay miembros seleccionados.';

  @override
  String get workspaceNoInternetExpenseSavedWithoutReceiptImage => 'Sin conexión. El gasto se guardará sin imagen del recibo.';

  @override
  String get workspaceRandomPicker => 'Selector aleatorio';

  @override
  String get workspaceCurrency => 'Moneda';

  @override
  String get workspaceCategory => 'Categoría';

  @override
  String get workspaceCustomCategory => 'Categoría personalizada';

  @override
  String get workspaceCategoryName => 'Nombre de la categoría';

  @override
  String get workspaceApartmentRentParkingEtc => 'Alquiler del apartamento, aparcamiento, etc.';

  @override
  String get workspaceEnterACustomCategory => 'Introduce una categoría personalizada.';

  @override
  String get workspacePickAnExpenseCategory => 'Elige una categoría de gasto.';

  @override
  String get workspaceCategoryMustBeAtLeast2Characters => 'La categoría debe tener al menos 2 caracteres.';

  @override
  String get workspaceCategoryMustBeUpTo64Characters => 'La categoría puede tener hasta 64 caracteres.';

  @override
  String get workspacePercentageSplitMustTotal100 => 'El reparto porcentual debe sumar 100 %.';

  @override
  String get workspaceSharesMustBeGreaterThan0ForAllParticipants => 'El número de partes debe ser mayor que 0 para todos los participantes.';

  @override
  String get workspaceTotalAmount => 'Importe total';

  @override
  String get workspaceOriginal => 'Original';

  @override
  String get workspaceTotalCost => 'Costo total';

  @override
  String workspaceStarted(Object arg1) {
    return 'Iniciado $arg1';
  }

  @override
  String workspaceEnded(Object arg1) {
    return 'Finalizado $arg1';
  }

  @override
  String get workspaceArchivedTrip => 'Viaje archivado';

  @override
  String get workspaceActiveTrip => 'Viaje activo';

  @override
  String get workspaceMemberProfile => 'Perfil del miembro';

  @override
  String get workspaceTripOwner => 'Propietario del viaje';

  @override
  String get workspaceMember => 'Miembro';

  @override
  String get workspaceReadyForSettlement => 'Listo para la liquidación';

  @override
  String get workspaceNotReadyForSettlement => 'No listo para la liquidación';

  @override
  String get workspaceBankDetails => 'Datos bancarios';

  @override
  String get workspaceIbanAndPayoutDetailsWillBeAddedHereInA => 'El IBAN y los datos de cobro se añadirán aquí en una próxima actualización.';

  @override
  String get workspacePaymentDetails => 'Datos de pago';

  @override
  String get workspaceThisMemberHasNotAddedPayoutDetailsYet => 'Este miembro aún no ha añadido los datos de cobro.';

  @override
  String get workspaceBankTransfer => 'Transferencia bancaria';

  @override
  String get workspaceHolder => 'Titular';

  @override
  String get workspaceCouldNotOpenPaymentLink => 'No se pudo abrir el enlace de pago.';

  @override
  String get workspaceTripActivity => 'Actividad del viaje';

  @override
  String get workspacePaidExpenses => 'Gastos pagados';

  @override
  String get workspacePaidTotal => 'Total pagado';

  @override
  String get workspaceInvolvedIn => 'Participa en';

  @override
  String get workspaceCurrentTrip => 'Viaje actual';

  @override
  String get workspaceCommonTrips => 'Viajes en común';

  @override
  String get workspaceLoadingCommonTrips => 'Cargando viajes en común…';

  @override
  String get workspaceNoCommonTripsFoundYet => 'Todavía no hay viajes en común.';

  @override
  String get workspaceCouldNotLoadAllCommonTripsShowingCurrentOne => 'No se pudieron cargar todos los viajes en común. Se muestra el viaje actual.';

  @override
  String get workspaceMembers => 'miembros';

  @override
  String get workspaceExpense => 'Gasto';

  @override
  String get workspacePaid => 'pagado';

  @override
  String get workspaceLoadingMoreExpenses => 'Cargando más gastos...';

  @override
  String get workspaceScrollDownToLoadMore => 'Desplázate hacia abajo para cargar más';

  @override
  String get workspaceTripFinished => 'Viaje finalizado';

  @override
  String get workspaceSettlementsAreUnlockedForThisTrip => 'Las liquidaciones están habilitadas para este viaje.';

  @override
  String get workspaceFinishTripToStartSettlements => 'Finaliza el viaje para iniciar las liquidaciones.';

  @override
  String workspaceMarkedTransferAsSent(Object arg1) {
    return '$arg1 marcó la transferencia como enviada.';
  }

  @override
  String workspaceWaitingForToMarkAsPaid(Object arg1) {
    return 'Esperando a que $arg1 marque como pagado.';
  }

  @override
  String workspaceConfirmedReceivingThePayment(Object arg1) {
    return '$arg1 confirmó la recepción del pago.';
  }

  @override
  String workspaceWaitingForToConfirm(Object arg1) {
    return 'Esperando a que $arg1 confirme.';
  }

  @override
  String get workspaceAllTripSettlementsAreFullyCompleted => 'Todas las liquidaciones del viaje están completamente finalizadas.';

  @override
  String get workspaceFinalStateAfterAllTransfersAreConfirmed => 'Estado final después de confirmar todas las transferencias.';

  @override
  String get workspaceSettlementFlow => 'Flujo de liquidación';

  @override
  String get workspaceActions => 'Acciones';

  @override
  String get workspaceQuickPay => 'Pago rápido';

  @override
  String get workspacePayWithRevolut => 'Pagar con Revolut';

  @override
  String get workspacePayWithPaypal => 'Pagar con PayPal';

  @override
  String get workspacePayWithWise => 'Pagar con Wise';

  @override
  String get workspaceTransferIsConfirmed => 'La transferencia está confirmada.';

  @override
  String get workspaceWaitingForTheOtherMemberToCompleteTheNextStep => 'Esperando a que el otro miembro complete el siguiente paso.';

  @override
  String get workspaceSendReminder => 'Enviar recordatorio';

  @override
  String get workspaceInProgress => 'En curso';

  @override
  String get workspaceTimeUnknown => 'Hora desconocida';

  @override
  String get workspaceRemind => 'Recordar';

  @override
  String get workspaceYourPosition => 'Tu posición';

  @override
  String get workspaceRecentActivity => 'Actividad reciente';

  @override
  String get workspaceNoRecentActivityYet => 'Aún no hay actividad reciente.';

  @override
  String get workspaceAddAtLeastOneMemberToStartSplittingExpenses => 'Añade al menos un miembro para empezar a dividir gastos.';

  @override
  String get workspaceMarkYourselfReadyToSettleAfterAddingAllYourExpenses => 'Márcate como listo para liquidar después de añadir todos tus gastos.';

  @override
  String workspaceWaitingForMemberSToMarkReady(Object arg1) {
    return 'Miembros que aún no están listos: $arg1.';
  }

  @override
  String get workspaceAllMembersAreReadyYouCanFinishTheTripAnd => 'Todos los miembros están listos. Puedes finalizar el viaje e iniciar las liquidaciones.';

  @override
  String get workspaceAllMembersAreReadyWaitingForTheTripOwnerTo => 'Todos los miembros están listos. Esperando a que el propietario del viaje inicie las liquidaciones.';

  @override
  String workspaceSettlementInProgressConfirmed(Object arg1, Object arg2) {
    return 'Liquidación en curso: $arg1/$arg2 confirmadas.';
  }

  @override
  String get workspaceNoActionsPendingThisTripIsSettled => 'No hay acciones pendientes. Este viaje está liquidado.';

  @override
  String get workspaceNoActionsNeededRightNow => 'No se requieren acciones en este momento.';

  @override
  String workspaceYouShouldReceive(Object arg1) {
    return 'Debes recibir $arg1.';
  }

  @override
  String workspaceYouShouldPay(Object arg1) {
    return 'Debes pagar $arg1.';
  }

  @override
  String get workspaceYouAreCurrentlySettledInThisTrip => 'Actualmente estás liquidado en este viaje.';

  @override
  String get workspaceUnknownTime => 'Hora desconocida';

  @override
  String get workspaceJustNow => 'Ahora mismo';

  @override
  String workspaceMinAgo(Object arg1) {
    return 'Hace $arg1 min';
  }

  @override
  String workspaceHAgo(Object arg1) {
    return 'Hace $arg1 h';
  }

  @override
  String workspaceDAgo(Object arg1) {
    return 'Hace $arg1 d';
  }

  @override
  String get friendsRemoveFriend => 'Eliminar amigo';

  @override
  String get friendsRemoveThisFriend => '¿Eliminar a este amigo?';

  @override
  String friendsWillBeRemovedFromYourFriendsListYouCanAdd(Object arg1) {
    return '$arg1 será eliminado de tu lista de amigos. Puedes volver a añadirlo más tarde.';
  }

  @override
  String get friendsContinue => 'Continuar';

  @override
  String get friendsFriendRemoved => 'Amigo eliminado.';

  @override
  String get friendsCouldNotRemoveFriend => 'No se pudo eliminar al amigo.';

  @override
  String get friendsFriendProfile => 'Perfil del amigo';

  @override
  String get friendsMoreActions => 'Más acciones';

  @override
  String get friendsThisFriendHasNotAddedPayoutDetailsYet => 'Este amigo aún no ha añadido los datos de cobro.';

  @override
  String get friendsCouldNotLoadCommonTripsRightNow => 'No se pudieron cargar los viajes en común ahora.';

  @override
  String get friendsFinished => 'Finalizado';

  @override
  String friendsTrip(Object arg1) {
    return 'Viaje #$arg1';
  }

  @override
  String friendsMembers(Object arg1) {
    return 'Miembros: $arg1';
  }

  @override
  String get friendsNoDate => 'Sin fecha';

  @override
  String get friendsIncomingRequests => 'SOLICITUDES ENTRANTES';

  @override
  String get friendsSentInvites => 'INVITACIONES ENVIADAS';

  @override
  String get friendsMyFriends => 'MIS AMIGOS';

  @override
  String get friendsRequests => 'Solicitudes';

  @override
  String get friendsIncoming => 'Entrantes';

  @override
  String get friendsIncomingRequestSubtitle => 'quiere ser tu amigo';

  @override
  String get friendsOutgoingInviteSubtitle => 'Invitación enviada';

  @override
  String get friendsNoPendingActivity => 'No hay solicitudes de amistad';

  @override
  String friendsInviteSentTo(Object arg1) {
    return 'Invitación enviada a $arg1.';
  }

  @override
  String get friendsNoIncomingRequests => 'No hay solicitudes entrantes';

  @override
  String get friendsDecline => 'Rechazar';

  @override
  String get friendsAccept => 'Aceptar';

  @override
  String get friendsNoSentInvites => 'No hay invitaciones enviadas';

  @override
  String get friendsNoFriendsYet => 'Aún no tienes amigos';

  @override
  String get friendsScrollDownToLoadMoreFriends => 'Desplázate hacia abajo para cargar más amigos.';

  @override
  String get friendsUser => 'Usuario';

  @override
  String get friendsSearchUsers => 'Buscar usuarios';

  @override
  String get friendsFindByNameOrEmailAndSendInvite => 'Busca por nombre o correo y envía una invitación';

  @override
  String get friendsScanQr => 'Escanear QR';

  @override
  String get friendsScanAnotherUserToAddFriend => 'Escanea a otro usuario para añadirlo como amigo';

  @override
  String get friendsMyQr => 'Mi QR';

  @override
  String get friendsShowOrShareYourQrCode => 'Muestra o comparte tu código QR';

  @override
  String get friendsScanFriendQrTitle => 'Escanear QR de amigo';

  @override
  String get friendsPlaceFriendQrInsideFrame => 'Coloca el código QR de tu amigo dentro del marco';

  @override
  String get friendsHoldFriendQrInsideFrame => 'Mantén el QR dentro del marco';

  @override
  String friendsConfirmAddFriendTitle(Object arg1) {
    return '¿Añadir a $arg1 como amigo?';
  }

  @override
  String friendsConfirmSendFriendInviteText(Object arg1) {
    return '$arg1 recibirá tu solicitud de amistad.';
  }

  @override
  String friendsConfirmAcceptFriendRequestText(Object arg1) {
    return '¿Aceptar la solicitud de amistad de $arg1?';
  }

  @override
  String get friendsMyFriendQrTitle => 'Mi QR de amigo';

  @override
  String get friendsOpenFriendsScanQrOnAnotherPhoneAndScanThisCode => 'Escanea este QR o comparte el enlace para añadirme en Splyto.';

  @override
  String get friendsAddMeOnTripSplitFriends => 'Añádeme en Splyto.';

  @override
  String get friendsTripSplitFriendCode => 'Enlace de amigo de Splyto';

  @override
  String get shareAction => 'Compartir';

  @override
  String get friendsQrCodeIsNotAValidFriendCode => 'El código QR no es un código de amigo válido.';

  @override
  String get friendsYouCannotAddYourself => 'No puedes añadirte a ti mismo.';

  @override
  String get friendsThisUserIsAlreadyInYourFriendsList => 'Este usuario ya está en tu lista de amigos.';

  @override
  String get friendsInviteToThisUserIsAlreadySent => 'La invitación a este usuario ya fue enviada.';

  @override
  String get friendsFriendRequestProcessed => 'Solicitud de amistad procesada.';

  @override
  String get friendsFailedToProcessFriendQr => 'No se pudo procesar el QR del amigo.';

  @override
  String get friendsCouldNotLoadYourUserProfile => 'No se pudo cargar tu perfil de usuario.';

  @override
  String get friendsMyProfile => 'Mi perfil';

  @override
  String get friendsUnexpectedErrorLoadingFriends => 'Error inesperado al cargar amigos.';

  @override
  String get friendsFriendAdded => 'Amigo añadido.';

  @override
  String get friendsRequestDeclined => 'Solicitud rechazada.';

  @override
  String get friendsFailedToUpdateRequest => 'No se pudo actualizar la solicitud.';

  @override
  String get friendsCancelInvite => 'Cancelar invitación';

  @override
  String friendsCancelInviteTo(Object arg1) {
    return '¿Cancelar invitación a $arg1?';
  }

  @override
  String get friendsKeep => 'Mantener';

  @override
  String friendsInviteToCancelled(Object arg1) {
    return 'Invitación a $arg1 cancelada.';
  }

  @override
  String get friendsFailedToCancelInvite => 'No se pudo cancelar la invitación.';

  @override
  String get analyticsOther => 'Otros';

  @override
  String get analyticsSelectATripForAnalytics => 'Selecciona un viaje para ver analíticas';

  @override
  String analyticsMembers(Object arg1, Object arg2, Object arg3, Object arg4) {
    return '$arg1 • Miembros: $arg2 • $arg3 • $arg4';
  }

  @override
  String get analyticsDailySpending => 'Gasto diario';

  @override
  String get analyticsMyDaily => 'Mis gastos diarios';

  @override
  String get analyticsGroupDaily => 'Gastos diarios del grupo';

  @override
  String get analyticsByMember => 'Por miembro';

  @override
  String get analyticsShowLess => 'Mostrar menos';

  @override
  String get analyticsByCategory => 'Por categoría';

  @override
  String get analyticsQuickInsights => 'Resumen rápido';

  @override
  String analyticsBiggestExpense(Object arg1, Object arg2) {
    return 'Mayor gasto: $arg1 ($arg2)';
  }

  @override
  String analyticsTopSpender(Object arg1, Object arg2) {
    return 'Mayor gastador: $arg1 ($arg2)';
  }

  @override
  String analyticsHighestGroupDay(Object arg1, Object arg2) {
    return 'Día de mayor gasto del grupo: $arg1 ($arg2)';
  }

  @override
  String get analyticsNoDates => 'Sin fechas';

  @override
  String get friendsSearchFailedTryAgain => 'La búsqueda falló. Inténtalo de nuevo.';

  @override
  String get friendsFailedToSendInvite => 'No se pudo enviar la invitación.';

  @override
  String get friendsAddFriend => 'Añadir amigo';

  @override
  String get friendsSearchByNameOrEmail => 'Buscar por nombre o correo electrónico';

  @override
  String get friendsTypeAtLeast2CharactersToSearch => 'Escribe al menos 2 caracteres para buscar.';

  @override
  String get friendsNoUsersFound => 'No se encontraron usuarios';

  @override
  String get friendsInviteAction => 'Invitar';

  @override
  String get workspacePaidForGroup => 'Pagado para el grupo';

  @override
  String workspacePaidForGroupDate(Object arg1) {
    return 'Pagado para el grupo • $arg1';
  }

  @override
  String get workspaceShareOfExpense => 'Parte del gasto';

  @override
  String workspaceShareOfExpenseDate(Object arg1) {
    return 'Parte del gasto • $arg1';
  }

  @override
  String get paymentHolderNameCopied => 'Nombre del titular copiado.';

  @override
  String get paymentIbanCopied => 'IBAN copiado.';

  @override
  String get paymentSwiftCopied => 'SWIFT copiado.';

  @override
  String get paymentRevtagCopied => 'Revtag copiado.';

  @override
  String get paymentCouldNotCopyToClipboard => 'No se pudo copiar al portapapeles.';

  @override
  String get paymentCopied => 'Copiado.';

  @override
  String get paymentRequestAction => 'Solicitar pago';

  @override
  String get paymentRecordAction => 'Registrar pago';

  @override
  String get paymentRequestSheetTitle => 'Solicitar pago';

  @override
  String get paymentRecordSheetTitle => 'Registrar pago';

  @override
  String paymentRequestSheetBody(Object arg1) {
    return 'Pide a $arg1 que pague una cantidad que actualmente te debe.';
  }

  @override
  String paymentRecordSheetBody(Object arg1) {
    return 'Usa esto después de pagar a $arg1 fuera de Splyto. Confirmará que lo recibió.';
  }

  @override
  String paymentMaxAmount(Object arg1) {
    return 'Máximo $arg1';
  }

  @override
  String get paymentNoteHint => 'Transferencia bancaria, Revolut, efectivo...';

  @override
  String get paymentAmountPositiveError => 'El importe debe ser mayor que cero.';

  @override
  String get paymentAmountTooHighError => 'El importe no puede superar la deuda pendiente.';

  @override
  String get paymentRequestCreated => 'Solicitud de pago enviada.';

  @override
  String get paymentRecordedWaiting => 'Pago registrado. Esperando confirmación.';

  @override
  String get paymentConfirmTitle => 'Confirmar pago';

  @override
  String paymentConfirmText(Object arg1, Object arg2) {
    return 'Confirma que recibiste $arg1 de $arg2.';
  }

  @override
  String get paymentConfirmedMessage => 'Pago confirmado.';

  @override
  String get paymentCancelRecordTitle => 'Cancelar registro de pago';

  @override
  String paymentCancelRecordText(Object arg1, Object arg2) {
    return '¿Cancelar el registro de tu pago de $arg1 a $arg2?';
  }

  @override
  String get paymentRecordCancelled => 'Registro de pago cancelado.';

  @override
  String get paymentNotReceivedTitle => 'Pago no recibido';

  @override
  String paymentNotReceivedText(Object arg1, Object arg2) {
    return '¿Marcar el pago de $arg1 de $arg2 como no recibido?';
  }

  @override
  String get paymentMarkedNotReceived => 'Pago marcado como no recibido.';

  @override
  String get paymentActivityTitle => 'Actividad de pagos';

  @override
  String paymentOpenRequestsCount(Object arg1) {
    return 'Solicitudes de pago pendientes: $arg1';
  }

  @override
  String paymentAwaitingConfirmationCount(Object arg1) {
    return 'Pagos pendientes de confirmación: $arg1';
  }

  @override
  String get paymentRecordedPaymentsTitle => 'Pagos registrados';

  @override
  String paymentRequestedFrom(Object arg1, Object arg2) {
    return '$arg1 solicitó un pago a $arg2';
  }

  @override
  String paymentPaidTo(Object arg1, Object arg2) {
    return '$arg1 pagó a $arg2';
  }

  @override
  String get paymentRequestPendingStatus => 'Pago solicitado';

  @override
  String get paymentAwaitingConfirmationStatus => 'Esperando confirmación';

  @override
  String get paymentReviewRequestAction => 'Revisar solicitud';

  @override
  String get paymentViewDetailsAction => 'Datos de pago';

  @override
  String get paymentMarkPaidAction => 'Ya he pagado';

  @override
  String get paymentDeclineAction => 'Rechazar';

  @override
  String get paymentRequestReviewTitle => 'Solicitud de pago';

  @override
  String paymentRequestReviewBody(Object arg1, Object arg2) {
    return '$arg1 te solicitó $arg2. Paga fuera de Splyto y después márcalo como pagado.';
  }

  @override
  String get paymentRequestMarkPaidConfirmTitle => '¿Marcar como pagado?';

  @override
  String paymentRequestMarkPaidConfirmText(Object arg1, Object arg2) {
    return 'Confirma solo después de pagar $arg1 a $arg2 fuera de Splyto.';
  }

  @override
  String get paymentRequestMarkedPaid => 'Marcado como pagado. Esperando confirmación.';

  @override
  String get paymentRequestCancelTitle => '¿Cancelar solicitud de pago?';

  @override
  String paymentRequestCancelText(Object arg1, Object arg2) {
    return '¿Cancelar tu solicitud de $arg1 a $arg2?';
  }

  @override
  String get paymentRequestCancelled => 'Solicitud de pago cancelada.';

  @override
  String get paymentRequestDeclineTitle => '¿Rechazar solicitud de pago?';

  @override
  String paymentRequestDeclineText(Object arg1, Object arg2) {
    return '¿Rechazar la solicitud de pago de $arg1 enviada por $arg2? Se le notificará.';
  }

  @override
  String get paymentRequestDeclined => 'Solicitud de pago rechazada.';

  @override
  String get paymentPendingBeforeFinish => 'Resuelve las solicitudes de pago abiertas y los pagos sin confirmar antes de la liquidación final.';

  @override
  String get paymentFinishBlockedByPending => 'El viaje podrá finalizar cuando se resuelvan las solicitudes y los pagos sin confirmar.';

  @override
  String get notificationPaymentRequestedTitle => 'Pago solicitado';

  @override
  String notificationPaymentRequestedBody(Object arg1, Object arg2) {
    return '$arg1 te solicitó $arg2.';
  }

  @override
  String get notificationPaymentRequestedBodyGeneric => 'Has recibido una solicitud de pago.';

  @override
  String get notificationPaymentRequestSentTitle => 'Pago solicitado enviado';

  @override
  String notificationPaymentRequestSentBody(Object arg1, Object arg2) {
    return '$arg1 marcó tu solicitud de $arg2 como pagada.';
  }

  @override
  String get notificationPaymentRequestSentBodyGeneric => 'Tu solicitud de pago fue marcada como pagada.';

  @override
  String get notificationPaymentRequestCancelledTitle => 'Solicitud de pago cancelada';

  @override
  String notificationPaymentRequestCancelledBody(Object arg1, Object arg2) {
    return '$arg1 canceló la solicitud de pago de $arg2.';
  }

  @override
  String get notificationPaymentRequestCancelledBodyGeneric => 'Se canceló una solicitud de pago.';

  @override
  String get notificationPaymentRequestDeclinedTitle => 'Solicitud de pago rechazada';

  @override
  String notificationPaymentRequestDeclinedBody(Object arg1, Object arg2) {
    return '$arg1 rechazó tu solicitud de pago de $arg2.';
  }

  @override
  String get notificationPaymentRequestDeclinedBodyGeneric => 'Tu solicitud de pago fue rechazada.';

  @override
  String get notificationPaymentSentTitle => 'Pago marcado como enviado';

  @override
  String notificationPaymentSentBody(Object arg1, Object arg2) {
    return '$arg1 marcó $arg2 como pagado para ti.';
  }

  @override
  String get notificationPaymentSentBodyGeneric => 'Se marcó un pago como enviado para ti.';

  @override
  String get notificationPaymentConfirmedTitle => 'Pago confirmado';

  @override
  String notificationPaymentConfirmedBody(Object arg1, Object arg2) {
    return '$arg1 confirmó haber recibido $arg2 de ti.';
  }

  @override
  String get notificationPaymentConfirmedBodyGeneric => 'Tu pago fue confirmado.';

  @override
  String get notificationPaymentCancelledTitle => 'Pago cancelado';

  @override
  String notificationPaymentCancelledBody(Object arg1, Object arg2) {
    return '$arg1 canceló la marca de pago de $arg2.';
  }

  @override
  String get notificationPaymentCancelledBodyGeneric => 'Se canceló una marca de pago.';

  @override
  String get notificationPaymentNotReceivedTitle => 'Pago no recibido';

  @override
  String notificationPaymentNotReceivedBody(Object arg1, Object arg2) {
    return '$arg1 marcó el pago de $arg2 como no recibido.';
  }

  @override
  String get notificationPaymentNotReceivedBodyGeneric => 'Se marcó un pago como no recibido.';

  @override
  String get quickStartTitle => 'Guía rápida';

  @override
  String get quickStartCreateTitle => 'Solo o con amigos';

  @override
  String get quickStartCreateBody => 'Crea un viaje para ti o para un grupo. Añade amigos con un enlace o un código QR e invítalos.';

  @override
  String get quickStartInviteTitle => 'Viaja en grupo o por tu cuenta';

  @override
  String get quickStartInviteBody => 'Invita a tus amigos a un viaje en grupo o empieza un viaje personal por tu cuenta.';

  @override
  String get quickStartExpenseTitle => 'Gastos en muchas monedas';

  @override
  String get quickStartExpenseBody => 'Elige quién pagó y cómo dividir. Las otras monedas se convierten al tipo de la fecha de compra, aunque las añadas más tarde.';

  @override
  String get quickStartSettleTitle => 'Liquida sin complicaciones';

  @override
  String get quickStartSettleBody => 'Mira quién debe a quién, paga como prefieras y confírmalo en la app.';

  @override
  String get quickStartAnalyticsTitle => 'Presupuesto y gastos';

  @override
  String get quickStartAnalyticsBody => 'Fija un presupuesto para tu viaje o grupo y consulta los gastos por categoría, viaje y día.';

  @override
  String get quickStartMapTitle => 'Guarda tus lugares';

  @override
  String get quickStartMapBody => 'Añade las ciudades que has visitado a tu mapa de viajes privado. Solo tú puedes verlo.';

  @override
  String get quickStartLiveTitle => 'Encuentra a tu grupo';

  @override
  String get quickStartLiveBody => 'En viajes en grupo, comparte tu ubicación en directo durante el tiempo que elijas. Los miembros del viaje pueden verla y puedes detenerla cuando quieras.';

  @override
  String get quickStartNext => 'Siguiente';

  @override
  String get quickStartBack => 'Atrás';

  @override
  String get quickStartSkip => 'Omitir';

  @override
  String get quickStartCreateAction => 'Crear viaje';

  @override
  String get quickStartSignUpAction => 'Registrarse';

  @override
  String get quickStartClose => 'Cerrar la guía rápida';

  @override
  String get quickStartSubtitle => 'Descubre cómo usar los viajes y los gastos';

  @override
  String quickStartStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get workspaceTripTotal => 'Total del viaje';

  @override
  String get workspacePersonalTotal => 'Total gastado';

  @override
  String get workspaceBalanceEven => 'Tu saldo está equilibrado';

  @override
  String workspaceBalanceOwe(String amount) {
    return 'Debes $amount';
  }

  @override
  String workspaceBalanceReceive(String amount) {
    return 'Te deben $amount';
  }

  @override
  String workspaceMemberCount(int count) {
    return 'Miembros: $count';
  }

  @override
  String get workspaceSearchExpenses => 'Buscar gastos';

  @override
  String get workspaceExpensesToday => 'Hoy';

  @override
  String get workspaceClearSearch => 'Borrar búsqueda';

  @override
  String get workspaceSearchLoadedHint => 'La búsqueda incluye los gastos cargados. Carga más para buscar gastos anteriores.';

  @override
  String get workspaceNoExpenseMatches => 'No hay gastos que coincidan';

  @override
  String get workspaceNoExpenseMatchesBody => 'Prueba otra búsqueda o bórrala para ver todos los gastos cargados.';

  @override
  String get workspaceEmptyPersonalExpenses => 'Añade tu primer gasto para empezar a controlar lo que gastas.';

  @override
  String get workspaceEmptyGroupExpenses => 'Añade el primer gasto compartido para ver la parte de cada persona.';

  @override
  String get workspaceLoadMoreExpenses => 'Cargar más gastos';

  @override
  String workspaceOriginalExpenseAmount(String amount) {
    return 'Importe original: $amount';
  }

  @override
  String workspaceCommentCount(int count) {
    return 'Comentarios: $count';
  }

  @override
  String get workspaceExpenseActions => 'Acciones del gasto';

  @override
  String get workspaceLoadErrorTitle => 'No se pudo cargar el viaje';

  @override
  String get workspaceCachedWarning => 'Se muestran datos guardados. Es posible que no estén actualizados.';

  @override
  String get workspaceActivityTab => 'Actividad';

  @override
  String get workspaceLoadingTrip => 'Cargando el viaje';

  @override
  String get workspaceRefreshFailed => 'Error al actualizar';

  @override
  String get expenseDetailsTitle => 'Detalles del gasto';

  @override
  String get expenseQuickCategories => 'Categorías rápidas';

  @override
  String get expenseReceiptUploading => 'Subiendo el recibo…';

  @override
  String get expenseReceiptUploadOnSave => 'El recibo se subirá al guardar.';

  @override
  String get expenseCommentsLoadFailed => 'No se pudieron cargar los comentarios. Inténtalo de nuevo.';

  @override
  String get expenseReplyAction => 'Responder';

  @override
  String get expenseReplyHint => 'Escribe una respuesta…';

  @override
  String expenseReplyTo(String name) {
    return 'Respuesta a $name';
  }

  @override
  String get balanceEmptyBody => 'Los balances aparecerán al añadir gastos.';

  @override
  String get balanceAfterPayments => 'Los balances incluyen los pagos confirmados.';

  @override
  String get balanceExpenseShare => 'Parte de los gastos';

  @override
  String get balanceHistoryScope => 'Gastos cargados y pagos confirmados. Esta lista puede no incluir todo el historial del viaje.';

  @override
  String balancePaymentTo(String name) {
    return 'Pago a $name';
  }

  @override
  String balancePaymentFrom(String name) {
    return 'Pago de $name';
  }

  @override
  String get settlementEmptyActive => 'Todos deben marcar que están listos antes de la liquidación final.';

  @override
  String get settlementEmptyClosed => 'No hay transferencias registradas para este viaje.';

  @override
  String settlementConfirmedCount(int count, int total) {
    return '$count de $total transferencias confirmadas';
  }

  @override
  String settlementReadyCount(int count, int total) {
    return '$count de $total miembros listos';
  }

  @override
  String get settlementMemberReady => 'Listo';

  @override
  String get settlementMemberNotReady => 'Aún no está listo';

  @override
  String get settlementSuggested => 'Transferencia sugerida';

  @override
  String get activityLoadFailed => 'No se pudo actualizar la actividad. Los registros visibles pueden estar desactualizados.';

  @override
  String get activityMember => 'Miembro del viaje';

  @override
  String get friendsEmptyBody => 'Busca a un amigo por nombre o correo, o usa un código QR.';

  @override
  String get friendsDeclineAction => 'Rechazar';

  @override
  String get friendsLoading => 'Cargando amigos';

  @override
  String friendsCommonTripsCount(int count) {
    return 'Viajes compartidos: $count';
  }

  @override
  String get memberActivityScope => 'Basado en los gastos cargados; puede no abarcar todo el viaje.';

  @override
  String get sharedTripsLoadedLimit => 'Se muestran hasta 20 viajes compartidos.';

  @override
  String get memberRemoveTitle => '¿Eliminar participante?';

  @override
  String memberRemoveBody(String name) {
    return '¿Eliminar a $name de este viaje? Solo es posible si no tiene gastos, liquidaciones ni saldos.';
  }

  @override
  String get memberRemoveAction => 'Eliminar del viaje';

  @override
  String memberRemoved(String name) {
    return 'Se ha eliminado a $name del viaje.';
  }

  @override
  String get profilePaymentNotAdded => 'Aún no añadidos';

  @override
  String get friendRelationshipLabel => 'Amigo';

  @override
  String get sharedTripsEmptyBody => 'Aquí aparecerán los viajes en los que participéis ambos.';

  @override
  String get analyticsAllTrips => 'Todos los viajes';

  @override
  String get analyticsByTrip => 'Por viaje';

  @override
  String get analyticsYourSpending => 'Tus gastos';

  @override
  String get analyticsActiveArchived => 'Viajes activos y archivados';

  @override
  String get analyticsTrips => 'Viajes';

  @override
  String get analyticsAveragePerTrip => 'Promedio por viaje';

  @override
  String get analyticsPaidByMember => 'Pagado por participante';

  @override
  String get analyticsYouPaid => 'Has pagado';

  @override
  String get analyticsYouGetBack => 'Te deben';

  @override
  String get analyticsYouOwe => 'Debes';

  @override
  String get analyticsPaidForOthers => 'Pagaste por otros';

  @override
  String get analyticsOthersPaidForYou => 'Otros pagaron por ti';

  @override
  String get analyticsParticipants => 'Participantes';

  @override
  String get analyticsYourCategories => 'Tus gastos por categoría';

  @override
  String get analyticsTripTotalByCategory => 'Total del viaje por categoría';

  @override
  String get analyticsLargestShares => 'Mis mayores partes de gastos';

  @override
  String get analyticsLargestExpenses => 'Gastos más grandes';

  @override
  String get analyticsSpendingByTrip => 'Tus gastos por viaje';

  @override
  String get analyticsEmptyTitle => 'Aún no hay gastos';

  @override
  String get analyticsEmptyBody => 'Tus gastos aparecerán aquí cuando añadas gastos a un viaje.';

  @override
  String get analyticsPeriodEmptyBody => 'No hay gastos en esta vista. Elige otro viaje o período.';

  @override
  String get analyticsLoadFailed => 'No se pudo cargar el informe completo. Inténtalo de nuevo.';

  @override
  String get analyticsLastLoaded => 'Se muestra el último informe cargado correctamente.';

  @override
  String analyticsExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gastos',
      one: '$count gasto',
    );
    return '$_temp0';
  }

  @override
  String get tripOptionsTitle => 'Opciones del viaje';

  @override
  String get editTripAction => 'Editar viaje';

  @override
  String get deleteTripAction => 'Eliminar viaje';

  @override
  String get inviteTripMembersAction => 'Invitar miembros';

  @override
  String get tripCoverPhoto => 'Foto de portada';

  @override
  String get tripInviteLaterHint => 'Puedes invitar a otras personas después de crear el viaje.';

  @override
  String get inviteClipboardFailed => 'No se pudo acceder al portapapeles. Inténtalo de nuevo.';

  @override
  String get friendInviteToTrip => 'Invitar a un viaje';

  @override
  String get friendChooseTrip => 'Elige un viaje';

  @override
  String get friendNoInvitableTrips => 'No hay viajes disponibles. Puedes invitar amigos a viajes de grupo activos que administras, si aún no son miembros ni tienen una invitación pendiente.';

  @override
  String get friendTripInviteSent => 'Invitación enviada.';

  @override
  String get friendTripUnavailable => 'Esta acción ya no está disponible para este viaje. Actualiza la lista e inténtalo de nuevo.';

  @override
  String get friendTripActionFailed => 'No se pudo completar esta acción. Inténtalo de nuevo.';

  @override
  String get profileContactDescription => '¿Tienes algún problema, sugerencia o pregunta sobre Splyto? Escríbenos por correo electrónico; estaremos encantados de ayudarte.';

  @override
  String get profileContactEmailAction => 'Escribir un correo';

  @override
  String get profileContactEmailUnavailable => 'No se pudo abrir una aplicación de correo. Copia la dirección y escríbenos desde tu aplicación de correo.';

  @override
  String get profilePrivacyPolicy => 'Política de privacidad';

  @override
  String get privacyLoadFailed => 'No se pudo cargar la política de privacidad. Inténtalo de nuevo.';

  @override
  String get addReceiptAction => 'Añadir recibo';

  @override
  String get receiptPickFailed => 'No se pudo cargar el recibo. Inténtalo de nuevo.';

  @override
  String get receiptPdfUnreadable => 'No se pudo abrir este PDF. Puede estar dañado o protegido con contraseña.';

  @override
  String get receiptPdfTooLarge => 'Este PDF es demasiado grande. Elige un archivo de menos de 20 MB.';

  @override
  String receiptPdfPagesAdded(int added, int total) {
    return 'Páginas añadidas del PDF: $added de $total.';
  }

  @override
  String get appUpdateRequiredTitle => 'Actualiza Splyto';

  @override
  String get appUpdateRequiredBody => 'Esta versión de Splyto ya no es compatible. Actualiza la app para seguir usándola. Tus viajes y gastos están a salvo.';

  @override
  String get appUpdateRecommendedBody => 'Hay una nueva versión de Splyto disponible.';

  @override
  String get appUpdateRecommendedTitle => 'Actualización disponible';

  @override
  String get appUpdateAction => 'Actualizar';

  @override
  String get appUpdateLaterAction => 'Más tarde';

  @override
  String get receiptPhotoAccessDenied => 'Permite el acceso de Splyto a la cámara o a las fotos en Ajustes y vuelve a intentarlo.';

  @override
  String get receiptPhotoLabel => 'Foto del recibo';

  @override
  String get replaceReceiptAction => 'Cambiar recibo';

  @override
  String get removeReceiptAction => 'Quitar recibo';

  @override
  String get restoreReceiptAction => 'Restaurar recibo anterior';

  @override
  String get expenseSplitBetween => 'Dividir entre';

  @override
  String get expenseEditParticipants => 'Elegir participantes';

  @override
  String get expenseCustomSplit => 'Reparto personalizado';

  @override
  String get expenseAdjustmentsLabel => 'Ajustes';

  @override
  String get expenseAdjustmentFieldLabel => '+ o −';

  @override
  String get expenseAdjustmentsHint => 'Suma o resta a cada persona. El resto se reparte a partes iguales.';

  @override
  String get expenseAdjustmentsMustFit => 'Los ajustes no pueden superar el total y nadie puede deber menos de cero.';

  @override
  String get expenseItemsLabel => 'Artículos';

  @override
  String get expenseAddItem => 'Añadir artículo';

  @override
  String get expenseRemoveItem => 'Quitar artículo';

  @override
  String get expenseItemName => 'Artículo';

  @override
  String get expenseItemExtra => 'Impuestos o propina';

  @override
  String get expenseItemExtraHint => 'Se reparte en proporción a los artículos de cada persona.';

  @override
  String get expenseItemsPeople => 'Personas';

  @override
  String get expenseItemsEntered => 'Introducido desde el recibo';

  @override
  String expenseItemsEnteredOf(String entered, String total) {
    return '$entered de $total';
  }

  @override
  String get expenseItemList => 'Lista de artículos';

  @override
  String expenseItemEach(String price) {
    return '$price c/u';
  }

  @override
  String get expenseItemPriceEach => 'Precio por unidad';

  @override
  String get expenseItemQty => 'Cant.';

  @override
  String get expenseNextItem => 'Siguiente artículo';

  @override
  String expenseItemsCheck(String items, String extra, String total) {
    return 'Artículos $items + impuestos o propina $extra = $total';
  }

  @override
  String expenseItemsMissing(String amount) {
    return 'Faltan $amount para el total del recibo';
  }

  @override
  String expenseItemsOver(String amount) {
    return '$amount más que el total del recibo';
  }

  @override
  String expenseItemsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count',
      one: 'Queda $count',
    );
    return '$_temp0';
  }

  @override
  String expenseItemsOfQty(int count, int total) {
    return '$count de $total';
  }

  @override
  String expenseItemsSharedWith(String names) {
    return 'Compartido con $names';
  }

  @override
  String get expenseItemsNotAssigned => 'Sin asignar';

  @override
  String get expenseItemsNextPerson => 'Siguiente persona';

  @override
  String expenseItemsAllAssigned(String total) {
    return 'Todos los artículos asignados · $total';
  }

  @override
  String get expenseItemsExtraShort => 'Según lo consumido';

  @override
  String get expenseItemShared => 'Compartido';

  @override
  String get expenseItemsInvalid => 'Cada artículo necesita un nombre, un importe y al menos una persona.';

  @override
  String expenseItemsTotal(String total) {
    return 'Total de artículos: $total';
  }

  @override
  String expenseItemsMustMatchTotal(String total) {
    return 'Los artículos deben sumar $total.';
  }

  @override
  String get tripGuestAddAction => 'Añadir persona sin la app';

  @override
  String get tripGuestNameLabel => 'Nombre';

  @override
  String get tripGuestAddHint => 'No necesita la app. Tú introduces lo que pagó y marcas sus pagos.';

  @override
  String get tripGuestBadge => 'Sin la app';

  @override
  String get tripGuestRenameAction => 'Cambiar nombre';

  @override
  String tripGuestAdded(String name) {
    return '$name añadido';
  }

  @override
  String expenseSplitAllocated(String amount) {
    return 'Los $amount están repartidos';
  }

  @override
  String expenseSplitRemaining(String amount) {
    return 'Quedan $amount por repartir';
  }

  @override
  String expenseSplitOver(String amount) {
    return '$amount por encima del total';
  }

  @override
  String get profilePaymentSharingTitle => 'Compartir métodos de pago con mis viajes';

  @override
  String get profilePaymentSharingDescription => 'Permitir que los miembros aceptados de los viajes que creo o a los que me uno vean mis métodos de pago. Se aplica a los viajes actuales y futuros. Desactívalo en cualquier momento para impedir nuevos accesos.';

  @override
  String get memberPaymentDetailsNotShared => 'Los métodos de pago no se comparten o no están disponibles en este momento.';

  @override
  String get homeTripInvitations => 'Invitaciones a viajes';

  @override
  String get homeNoTripInvitations => 'No hay invitaciones pendientes';

  @override
  String get homeInvitationsLoadFailed => 'No se pudieron cargar las invitaciones. Inténtalo de nuevo.';

  @override
  String get homeInvitationResponseFailed => 'No se pudo responder a la invitación. Inténtalo de nuevo.';

  @override
  String get homeTripShareFailed => 'No se pudo compartir el viaje. Inténtalo de nuevo.';

  @override
  String get settleStillToReceive => 'Pendiente de recibir';

  @override
  String get settleStillToPay => 'Pendiente de pagar';

  @override
  String get settleEstimateCaption => 'Estimación según los gastos actuales. Los importes pueden cambiar hasta finalizar el viaje.';

  @override
  String get settleOutstandingCaption => 'Pendiente de pago o de confirmación.';

  @override
  String get settleWaitingForYou => 'Falta que confirmes que estás listo.';

  @override
  String get settleWhoPaysWhom => 'Quién paga a quién';

  @override
  String get settlePreviewCaption => 'Vista previa · importes definitivos al finalizar el viaje';

  @override
  String get settleOpenPaymentCaption => 'Abre un pago para ver los detalles y las acciones disponibles.';

  @override
  String get settleStepReady => 'Listos';

  @override
  String get settleStepTripEnds => 'Fin del viaje';

  @override
  String get settleStepPay => 'Pagar';

  @override
  String get settleEstimateBadge => 'estimado';

  @override
  String get settleAddedAllMyExpenses => 'He añadido todos mis gastos';

  @override
  String get settleToYou => 'Para ti';

  @override
  String get settleYouPaySection => 'Tú pagas';

  @override
  String get settleBetweenOthers => 'Entre los demás';

  @override
  String get settlePaysYou => 'te paga';

  @override
  String get settleYouPayRow => 'tú pagas';

  @override
  String get settleRequestShort => 'Solicitar';

  @override
  String get settleRecordShort => 'He pagado';

  @override
  String get memberHistoryPayment => 'Pago';

  @override
  String get memberHistoryShare => 'parte';

  @override
  String get memberHistorySent => 'enviado';

  @override
  String get memberHistoryReceived => 'recibido';

  @override
  String get memberPaymentsSent => 'Enviado';

  @override
  String get memberPaymentsReceived => 'Recibido';

  @override
  String get expenseReceiptChip => 'Recibo';

  @override
  String get expenseTypeRestaurant => 'Restaurante';

  @override
  String get expenseTypeCafe => 'Cafetería';

  @override
  String get expenseTypeBar => 'Bar';

  @override
  String get expenseTypeFastFood => 'Comida rápida';

  @override
  String get expenseTypeSnacks => 'Tentempiés';

  @override
  String get expenseTypeTaxi => 'Taxi';

  @override
  String get expenseTypeFlight => 'Vuelo';

  @override
  String get expenseTypeTrain => 'Tren';

  @override
  String get expenseTypeBus => 'Autobús';

  @override
  String get expenseTypeCarRental => 'Coche de alquiler';

  @override
  String get expenseTypeFerry => 'Ferry';

  @override
  String get expenseTypePublicTransport => 'Transporte público';

  @override
  String get expenseTypeButton => 'Tipo';

  @override
  String get expenseTypeTitleFood => 'Tipo de comida';

  @override
  String get expenseTypeTitleTransport => 'Tipo de transporte';

  @override
  String get expenseTypeOptional => 'opcional';

  @override
  String get expenseTypeNoneFood => 'Solo comida';

  @override
  String get expenseTypeNoneTransport => 'Solo transporte';

  @override
  String get expenseTypeCustom => 'Tipo propio…';

  @override
  String get expenseTypeCustomHint => 'Tu tipo';

  @override
  String get expenseTypeHotel => 'Hotel';

  @override
  String get expenseTypeHostel => 'Hostal';

  @override
  String get expenseTypeApartment => 'Apartamento';

  @override
  String get expenseTypeCamping => 'Camping';

  @override
  String get expenseTypeTitleAccommodation => 'Tipo de alojamiento';

  @override
  String get expenseTypeTitleActivities => 'Tipo de actividad';

  @override
  String get expenseTypeTitleShopping => 'Tipo de compra';

  @override
  String get expenseTypeNoneAccommodation => 'Solo alojamiento';

  @override
  String get expenseTypeNoneActivities => 'Solo actividad';

  @override
  String get expenseTypeNoneShopping => 'Solo compras';

  @override
  String memberHistoryPaid(String amount) {
    return 'pagado $amount';
  }

  @override
  String get tripBudgetEnable => 'Establecer un presupuesto';

  @override
  String get tripBudgetSoloHint => 'Objetivo de gasto opcional para este viaje.';

  @override
  String get tripBudgetGroupHint => 'Un presupuesto compartido para todo el grupo.';

  @override
  String get tripBudgetAmount => 'Importe del presupuesto';

  @override
  String get tripBudgetInvalid => 'Introduce un importe entre 0,01 y 999999999,99, con un máximo de dos decimales.';

  @override
  String get tripBudgetTitle => 'Presupuesto del viaje';

  @override
  String get tripBudgetGroupTitle => 'Presupuesto del grupo';

  @override
  String get tripBudgetRemaining => 'Restante';

  @override
  String get tripBudgetOver => 'Presupuesto superado';

  @override
  String get tripBudgetSpent => 'Gastado';

  @override
  String get tripBudgetLimit => 'Presupuesto';

  @override
  String get travelMapTitle => 'Mi mapa de viajes';

  @override
  String get travelMapSubtitle => 'Lugares visitados, solo para ti.';

  @override
  String get travelMapHere => 'He estado aquí';

  @override
  String get travelMapAdd => 'Añadir lugar';

  @override
  String get travelMapSearch => 'Buscar ciudad y país';

  @override
  String get travelMapSearchAction => 'Buscar';

  @override
  String get travelMapSearchHint => 'Por ejemplo, Lisboa, Portugal';

  @override
  String get travelMapEmpty => 'Tu próximo recuerdo empieza aquí';

  @override
  String get travelMapEmptyBody => 'Añade una ciudad visitada o registra dónde estás ahora.';

  @override
  String get travelMapConfirm => '¿Guardar esta visita?';

  @override
  String get travelMapConfirmBody => 'Comprueba la ciudad y la fecha antes de guardarlas en tu mapa privado.';

  @override
  String get travelMapDate => 'Fecha de visita';

  @override
  String get travelMapSave => 'Guardar en mi mapa';

  @override
  String get travelMapCancel => 'Cancelar';

  @override
  String get travelMapClose => 'Cerrar';

  @override
  String get travelMapNoResults => 'No se encontró la ciudad. Añade el país a la búsqueda.';

  @override
  String get travelMapLookupError => 'No se pudo encontrar la ciudad. Revisa la conexión o añade el lugar manualmente.';

  @override
  String get travelMapDenied => 'El acceso a la ubicación está desactivado. Puedes añadir una ciudad manualmente.';

  @override
  String get travelMapDisabled => 'Activa los servicios de ubicación o añade una ciudad manualmente.';

  @override
  String get travelMapError => 'No se pudo cargar tu mapa. Inténtalo de nuevo.';

  @override
  String get travelMapSaveError => 'No se pudo guardar la visita. Inténtalo de nuevo.';

  @override
  String get travelMapUnavailable => 'El mapa necesita una actualización del servidor.';

  @override
  String get travelMapOffline => 'Sin conexión · lugares guardados';

  @override
  String get travelMapRetry => 'Reintentar';

  @override
  String get travelMapDelete => 'Eliminar visita';

  @override
  String get travelMapDeleteConfirm => '¿Eliminar esta visita de tu mapa privado?';

  @override
  String get travelMapFit => 'Mostrar todos los lugares';

  @override
  String get travelMapSaved => 'Visita guardada';

  @override
  String get travelMapVisited => 'Visitado';

  @override
  String get travelMapLimit => 'Tu mapa ha alcanzado 1000 visitas. Elimina una visita antes de añadir otra.';

  @override
  String travelMapCounts(int countries, int cities) {
    String _temp0 = intl.Intl.pluralLogic(
      countries,
      locale: localeName,
      other: '$countries países',
      one: '1 país',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cities,
      locale: localeName,
      other: '$cities ciudades',
      one: '1 ciudad',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String travelMapVisits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visitas',
      one: '1 visita',
    );
    return '$_temp0';
  }

  @override
  String get travelTripDestinations => 'Destinos (opcional)';

  @override
  String get travelAddDestination => 'Añadir destino';

  @override
  String get travelRemoveDestination => 'Quitar destino';

  @override
  String get travelFromTrip => 'Desde un viaje';

  @override
  String get travelChooseTrip => 'Elige un viaje';

  @override
  String get travelNoTrips => 'Aún no hay viajes disponibles. Puedes añadir un lugar manualmente.';

  @override
  String get travelAddToMap => 'Añadir a mi mapa';

  @override
  String get travelTripConfirm => 'Guarda solo los lugares que realmente visitaste. Se añadirán a tu mapa privado.';

  @override
  String get travelVisitTitle => 'Título (opcional)';

  @override
  String get travelAddPhoto => 'Añadir foto';

  @override
  String get travelChangePhoto => 'Cambiar foto';

  @override
  String get travelRemovePhoto => 'Quitar foto';

  @override
  String get travelPhotoError => 'No se pudo preparar la foto. Elige otra.';

  @override
  String get travelEditVisit => 'Editar visita';

  @override
  String get travelOpenTrip => 'Abrir viaje';

  @override
  String get travelPreviousVisit => 'Visita anterior';

  @override
  String get travelNextVisit => 'Visita siguiente';

  @override
  String get travelDuplicate => 'Esta visita ya está en tu mapa.';

  @override
  String get liveMapTitle => 'Mapa en directo';

  @override
  String get liveShareTitle => 'Compartir mi ubicación';

  @override
  String get liveShareShort => 'Los miembros del viaje ven dónde estás. Puedes parar cuando quieras.';

  @override
  String liveVisibleTo(int count, String trip) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Visible para $count miembros de $trip',
      one: 'Visible para 1 miembro de $trip',
    );
    return '$_temp0';
  }

  @override
  String get liveForHowLong => 'Durante cuánto tiempo';

  @override
  String liveSharingUntil(String time) {
    return 'Compartiendo hasta las $time; después se detiene sola.';
  }

  @override
  String get liveStart => 'Empezar a compartir';

  @override
  String get liveStop => 'Dejar de compartir';

  @override
  String get liveNotification => 'Tu ubicación se comparte con tu viaje. Abre Splyto para dejar de compartir.';

  @override
  String get livePermissionError => 'Permite el acceso a la ubicación en los ajustes del teléfono para compartirla.';

  @override
  String get liveStartError => 'No se pudo iniciar. Comprueba los permisos de ubicación, internet y la fecha y hora del teléfono.';

  @override
  String get liveStopPending => 'Actualizaciones detenidas. Se necesita internet para eliminar la última ubicación; desaparece del mapa en 2 minutos sin actualizaciones.';

  @override
  String get liveSharing => 'compartiendo ubicación';

  @override
  String get liveUnavailable => 'Este mapa no está disponible. Vuelve al viaje y actualiza.';

  @override
  String get liveMapLoadError => 'No se pudo cargar el mapa. Revisa la conexión y vuelve a abrirlo.';

  @override
  String get liveLoadError => 'No se pudieron actualizar las ubicaciones. Solo se muestran las recientes.';

  @override
  String get liveFit => 'Mostrar a todos en el mapa';

  @override
  String get liveEmpty => 'Todavía nadie comparte una ubicación reciente.';

  @override
  String get liveRecent => 'Recién actualizada';

  @override
  String get liveLastKnown => 'Última actualización';

  @override
  String get liveAccuracy => 'Precisión';

  @override
  String get liveUntil => 'Compartiendo hasta';

  @override
  String get liveOtherSession => 'Iniciado en otra sesión. Puedes detenerlo aquí.';

  @override
  String get liveUpdatesPaused => 'Actualizaciones pausadas. Comprueba la ubicación e internet.';

  @override
  String get livePrivateUntilShared => 'Tu ubicación es privada hasta que decidas compartirla.';

  @override
  String get activityEventExpenseCreated => 'añadió un gasto';

  @override
  String get activityEventExpenseUpdated => 'actualizó un gasto';

  @override
  String get activityEventExpenseDeleted => 'eliminó un gasto';

  @override
  String get activityEventExpenseCommentAdded => 'comentó un gasto';

  @override
  String get activityEventTripCreated => 'creó el viaje';

  @override
  String get activityEventTripUpdated => 'actualizó el viaje';

  @override
  String get activityEventTripRenamed => 'cambió el nombre del viaje';

  @override
  String get activityEventTripCurrencyChanged => 'cambió la moneda del viaje';

  @override
  String get activityEventTripPhotoChanged => 'cambió la foto del viaje';

  @override
  String get activityEventTripBudgetChanged => 'cambió el presupuesto del viaje';

  @override
  String get activityEventTripDestinationsChanged => 'cambió los destinos del viaje';

  @override
  String get activityEventTripMembersAdded => 'añadió miembros';

  @override
  String activityEventTripMembersInvited(int count) {
    return 'envió invitaciones: $count';
  }

  @override
  String get activityEventTripMemberJoined => 'se unió al viaje';

  @override
  String get activityEventTripInvitationDeclined => 'rechazó la invitación al viaje';

  @override
  String get activityEventTripInvitationRevoked => 'canceló una invitación al viaje';

  @override
  String activityEventTripMemberRemoved(String name) {
    return 'quitó a $name del viaje';
  }

  @override
  String get activityEventTripMemberLeft => 'salió del viaje';

  @override
  String activityEventTripMemberRoleUpdated(String name, String role) {
    return 'cambió el rol de $name a $role';
  }

  @override
  String get activityEventTripMemberReady => 'indicó que ya puede liquidar';

  @override
  String get activityEventTripMemberNotReady => 'indicó que aún no puede liquidar';

  @override
  String get activityEventTripAllMembersReady => 'Todos los miembros están listos para liquidar';

  @override
  String get activityEventTripFinished => 'finalizó el viaje';

  @override
  String get activityEventTripSettled => 'Todas las transferencias están confirmadas y el viaje está liquidado';

  @override
  String get activityEventSettlementMarkedSent => 'marcó la transferencia como enviada';

  @override
  String get activityEventSettlementConfirmed => 'confirmó la transferencia';

  @override
  String get activityEventSettlementSentCancelled => 'canceló el estado enviado';

  @override
  String get activityEventSettlementNotReceived => 'marcó la transferencia como no recibida';

  @override
  String get activityEventSettlementReminderSent => 'envió un recordatorio';

  @override
  String get activityEventPaymentMarkedSent => 'marcó un pago como enviado';

  @override
  String get activityEventPaymentRequested => 'solicitó un pago';

  @override
  String get activityEventPaymentRequestMarkedSent => 'marcó el pago solicitado como enviado';

  @override
  String get activityEventPaymentRequestCancelled => 'canceló una solicitud de pago';

  @override
  String get activityEventPaymentRequestDeclined => 'rechazó una solicitud de pago';

  @override
  String get activityEventPaymentConfirmed => 'confirmó un pago';

  @override
  String get activityEventPaymentCancelled => 'canceló un pago';

  @override
  String get activityEventPaymentNotReceived => 'marcó un pago como no recibido';

  @override
  String get activityEventUnknown => 'hizo un cambio';

  @override
  String get privacyEnglishFallback => 'La política de privacidad está disponible actualmente en inglés.';

  @override
  String get activityRoleAdmin => 'Administrador';

  @override
  String get accountDeleteTitle => 'Eliminar cuenta';

  @override
  String get accountDeleteIntro => 'Confirma la eliminación por correo electrónico. Una vez confirmada, no se puede deshacer.';

  @override
  String get accountDeleteConsequences => 'La eliminación es definitiva. Tu perfil se anonimiza y se retira el acceso a la cuenta. Los registros compartidos de viajes y gastos se conservan para los demás miembros.';

  @override
  String get accountDeleteReasonsTitle => '¿Qué podríamos haber hecho mejor?';

  @override
  String get accountDeleteReasonsHint => 'Motivo (opcional)';

  @override
  String get accountDeleteReasonNotUsing => 'Ya no necesito Splyto para mis viajes';

  @override
  String get accountDeleteReasonAnotherWay => 'Yo gestiono los gastos compartidos de otra manera';

  @override
  String get accountDeleteReasonComplicated => 'Cuesta demasiado esfuerzo hacer las cosas';

  @override
  String get accountDeleteReasonTechnical => 'Me he encontrado con errores o problemas técnicos';

  @override
  String get accountDeleteReasonPrivacy => 'Preferiría eliminar los datos de mi cuenta';

  @override
  String get accountDeleteReasonOther => 'Me voy por otro motivo';

  @override
  String get accountDeleteEmailStep => 'El siguiente paso es la confirmación por correo electrónico.';

  @override
  String get accountDeletePasswordHint => 'Introduce tu contraseña actual de Splyto para solicitar el correo electrónico de confirmación. Tu cuenta sigue activa.';

  @override
  String get accountDeleteInboxTitle => 'Un último paso en tu bandeja de entrada';

  @override
  String accountDeleteSentBody(String email) {
    return 'Enlace de confirmación enviado a $email.';
  }

  @override
  String get accountDeleteSentHint => 'Tu cuenta seguirá activa hasta que confirmes la eliminación.';

  @override
  String get accountDeleteSending => 'Enviando correo de confirmación';

  @override
  String get friendsShowMore => 'Mostrar más';

  @override
  String get tripReportTitle => 'Informe del viaje';

  @override
  String get tripReportDetailedTitle => 'Informe detallado del viaje';

  @override
  String get tripReportDates => 'Fechas';

  @override
  String get tripReportDestinations => 'Destinos';

  @override
  String get tripReportTotalSpent => 'Total gastado';

  @override
  String get tripReportExpenses => 'Gastos';

  @override
  String get tripReportYouPaid => 'Has pagado';

  @override
  String get tripReportYourShare => 'Tu parte';

  @override
  String get tripReportYourBalance => 'Tu saldo';

  @override
  String get tripReportYourSettlements => 'Tus liquidaciones';

  @override
  String tripReportYouPay(Object arg1) {
    return 'Pagas a $arg1';
  }

  @override
  String tripReportPaysYou(Object arg1) {
    return '$arg1 te paga';
  }

  @override
  String get tripReportStatus => 'Estado';

  @override
  String get tripReportStatusPending => 'Pendiente';

  @override
  String get tripReportStatusSent => 'Enviado';

  @override
  String get tripReportStatusConfirmed => 'Confirmado';

  @override
  String get tripReportNoSettlements => 'No tienes nada que liquidar.';

  @override
  String get tripReportByCategory => 'Gastos por categoría';

  @override
  String get tripReportCategory => 'Categoría';

  @override
  String get tripReportAmount => 'Importe';

  @override
  String get tripReportMembers => 'Miembros';

  @override
  String get tripReportMember => 'Miembro';

  @override
  String get tripReportPaid => 'Pagado';

  @override
  String get tripReportShare => 'Parte';

  @override
  String get tripReportBalance => 'Saldo';

  @override
  String get tripReportAllExpenses => 'Todos los gastos';

  @override
  String get tripReportDate => 'Fecha';

  @override
  String get tripReportDescription => 'Descripción';

  @override
  String get tripReportPaidBy => 'Pagado por';

  @override
  String get tripReportOriginalAmount => 'Importe original';

  @override
  String get tripReportCurrency => 'Moneda';

  @override
  String get tripReportRate => 'Tipo de cambio';

  @override
  String get tripReportPayments => 'Pagos';

  @override
  String get tripReportFrom => 'De';

  @override
  String get tripReportTo => 'A';

  @override
  String get tripReportFooter => 'Creado con Splyto';

  @override
  String tripReportEmailSubject(Object arg1) {
    return 'Tu informe del viaje: $arg1';
  }

  @override
  String get tripReportEmailTitle => 'Tu informe del viaje está listo';

  @override
  String tripReportEmailGreeting(Object arg1) {
    return 'Hola, $arg1:';
  }

  @override
  String tripReportEmailBody(Object arg1) {
    return '$arg1 ha terminado. Tu informe va adjunto en PDF.';
  }

  @override
  String get tripReportEmailOptOut => 'Puedes desactivar estos correos en Perfil, en Notificaciones.';

  @override
  String get tripReportEmailSetting => 'Informe del viaje por correo';

  @override
  String get tripReportEmailSettingSubtitle => 'Recibe un resumen en PDF cuando termine un viaje.';

  @override
  String get tripExportAction => 'Exportar detalles del viaje';

  @override
  String get tripExportPdf => 'PDF detallado';

  @override
  String get tripExportCsv => 'Hoja de cálculo (CSV)';

  @override
  String get tripExportFailed => 'No se ha podido crear la exportación. Inténtalo de nuevo.';

  @override
  String get yearSummaryTitle => 'Tu año de viajes';

  @override
  String get yearSummarySubtitle => 'Tus viajes, lugares y gastos del año.';

  @override
  String yearSummaryEmpty(Object arg1) {
    return 'No hay viajes terminados en $arg1.';
  }

  @override
  String get yearSummaryLoadFailed => 'No se ha podido cargar tu año de viajes.';

  @override
  String get yearSummarySpending => 'Tus gastos';

  @override
  String get yearSummaryBiggestTrip => 'Viaje más grande';

  @override
  String get yearSummaryTopCategory => 'Categoría principal';

  @override
  String get yearSummaryTopCompanion => 'Más viajes con';

  @override
  String get yearSummaryPartial => 'Faltan algunos importes porque no había tipo de cambio disponible.';

  @override
  String get yearSummaryShareFailed => 'No se ha podido compartir la imagen.';

  @override
  String get yearSummaryRetry => 'Reintentar';

  @override
  String yearSummaryBannerTitle(String year) {
    return 'Tu $year de viajes';
  }

  @override
  String get yearSummaryBannerBody => 'Mira tu año y compártelo';

  @override
  String get yearSummaryBannerNew => 'NUEVO';

  @override
  String get yearSummaryExpensesAdded => 'Gastos añadidos';

  @override
  String yearSummaryTripsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'viajes',
      one: 'viaje',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryDaysLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCountriesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'países',
      one: 'país',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryCitiesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ciudades',
      one: 'ciudad',
    );
    return '$_temp0';
  }

  @override
  String yearSummaryHappyNewYear(String year) {
    return 'Feliz $year';
  }

  @override
  String get yearSummaryShareAction => 'Compartir mi año';

  @override
  String get notificationCommentAddedTitle => 'Nuevo comentario en tu gasto';

  @override
  String notificationCommentAddedBody(Object name, Object note) {
    return '$name comentó «$note».';
  }

  @override
  String notificationCommentAddedBodyGeneric(Object name) {
    return '$name comentó tu gasto.';
  }

  @override
  String get profilePushCommentsTitle => 'Comentarios y menciones';

  @override
  String get profilePushCommentsSubtitle => 'Nuevos comentarios en tus gastos y menciones a ti';

  @override
  String get profilePushTripInvitesTitle => 'Invitaciones y miembros del viaje';

  @override
  String get profilePushTripInvitesSubtitle => 'Invitaciones y personas que se unen o salen de un viaje';

  @override
  String get profilePushTripStatusTitle => 'Estado del viaje';

  @override
  String get profilePushTripStatusSubtitle => 'Viaje finalizado y listo para liquidar';

  @override
  String get profilePushPaymentRequestsTitle => 'Solicitudes de pago';

  @override
  String get profilePushPaymentRequestsSubtitle => 'Solicitudes recibidas, rechazadas o canceladas';

  @override
  String get profilePushPaymentsTitle => 'Pagos';

  @override
  String get profilePushPaymentsSubtitle => 'Pagos marcados como enviados, confirmados o no recibidos';

  @override
  String get profilePushRemindersTitle => 'Recordatorios';

  @override
  String get profilePushRemindersSubtitle => 'Recordatorios de pagos pendientes';

  @override
  String get notificationLiveLocationTitle => 'Ubicación en tiempo real compartida';

  @override
  String notificationLiveLocationBody(Object name, Object trip) {
    return '$name empezó a compartir su ubicación en tiempo real en «$trip».';
  }

  @override
  String get profilePushLocationTitle => 'Ubicación en tiempo real';

  @override
  String get profilePushLocationSubtitle => 'Cuando alguien de tu viaje empieza a compartir su ubicación';

  @override
  String get expenseSplitMethodTitle => 'Forma de dividir';

  @override
  String get expenseSplitExactHint => 'Indica lo que paga cada persona';

  @override
  String get expenseSplitPercentHint => 'Cada persona paga un porcentaje';

  @override
  String get expenseSplitSharesHint => 'Dividir en partes, p. ej. 2 : 1 : 1';

  @override
  String get expenseSplitAdjustmentHint => 'A partes iguales, con un más o menos por persona';

  @override
  String get expenseSplitItemsHint => 'Cada persona paga sus propios artículos';

  @override
  String get tripsSearchFriends => 'Buscar amigos';

  @override
  String get expenseSplitEvenly => 'Dividir a partes iguales';

  @override
  String expensePaidByName(Object name) {
    return 'Pagó $name';
  }

  @override
  String get workspaceChooseCategory => 'Elegir categoría';

  @override
  String get workspaceExpenseFilters => 'Filtros de gastos';

  @override
  String get workspaceClearFilters => 'Borrar filtros';

  @override
  String get workspaceFiltersLoadedHint => 'Los filtros se aplican a los gastos cargados. Carga más para incluir gastos anteriores.';

  @override
  String get workspaceFiltersNoMatchesHint => 'Cambia o borra los filtros para ver todos los gastos cargados.';

  @override
  String get receiptAiFillAction => 'Rellenar desde el recibo';

  @override
  String get receiptAiReading => 'Leyendo el recibo…';

  @override
  String get receiptAiFailed => 'No se pudo leer el recibo. Puedes añadir los artículos a mano.';

  @override
  String get receiptAiNotReceipt => 'Esta foto no parece un recibo.';

  @override
  String get receiptAiNoItems => 'No se encontraron artículos en el recibo.';

  @override
  String get receiptAiTotalsMismatch => 'Los totales no coinciden, revisa los artículos.';

  @override
  String get receiptAiCheckItems => 'Algunas líneas eran difíciles de leer, revísalas.';

  @override
  String get receiptAiNoticeTitle => '¿Leer el recibo con IA?';

  @override
  String get receiptAiNoticeBody => 'La foto del recibo se envía a OpenAI para leer los artículos. Solo se envía la foto, no tu nombre, correo ni viaje. Revisas todo antes de guardar. Más información en la Política de privacidad.';

  @override
  String get receiptAiNoticeContinue => 'Continuar';

  @override
  String get expenseItemsAddFirst => 'Primero añade artículos y luego elige quién tomó qué.';

  @override
  String get quickSplitFromAction => 'Desde una división rápida';

  @override
  String get quickSplitFromTitle => 'Añadir una división rápida';

  @override
  String get quickSplitNoneLoaded => 'No se pudieron cargar tus divisiones rápidas. Inténtalo de nuevo.';

  @override
  String get quickSplitUnfitOnlyYou => 'Solo estás tú';

  @override
  String quickSplitUnfitNoAccount(String name) {
    return '$name no tiene cuenta de SPLYTO';
  }

  @override
  String quickSplitUnfitNotInTrip(String name) {
    return '$name no está en este viaje';
  }

  @override
  String quickSplitUnfitNotInTripMore(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name y $count más no están en este viaje',
      one: '$name y 1 más no están en este viaje',
    );
    return '$_temp0';
  }

  @override
  String get quickSplitUnfitOther => 'No se puede añadir a este viaje';

  @override
  String get expenseSplitAmountFirst => 'Introduce primero el importe o elige «Artículos».';

  @override
  String get tripExportPdfAfterFinish => 'La exportación a PDF estará disponible cuando finalices el viaje.';

  @override
  String get yearSummarySeasonNotice => 'El resumen del año anterior está disponible del 1 de enero al 31 de marzo.';

  @override
  String get expenseItemsClearAll => 'Eliminar todos los artículos';

  @override
  String get receiptRetakePhoto => 'Repetir foto';

  @override
  String get receiptUsePhoto => 'Usar foto';

  @override
  String get expenseSplitPersonal => 'Personal';

  @override
  String get expenseSplitPersonalHint => 'Solo para quien paga. No cuenta en el total del viaje ni en las deudas.';

  @override
  String get expenseFilterOnlyPersonal => 'Solo personales';

  @override
  String get expensePersonalLabel => 'Gasto personal';

  @override
  String get expenseLockedPersonal => 'Gasto personal';

  @override
  String get expensePersonalNoDebts => 'No afecta a las deudas';

  @override
  String get expenseLockedExplain => 'Solo quien lo añadió puede abrirlo.';

  @override
  String get expensePersonalDetailsNote => 'Personal: no cuenta en el total del viaje ni en las deudas. Los demás solo ven el importe.';

  @override
  String workspacePersonalSpentLine(String personal, String total) {
    return 'Personal $personal · Total gastado $total';
  }

  @override
  String analyticsPersonalLine(String amount) {
    return 'Gastos personales $amount';
  }

  @override
  String get analyticsNoType => 'Sin tipo';

  @override
  String get memberStillToSettle => 'Pendiente de saldar';

  @override
  String get memberSettlePaysYou => 'Te paga';

  @override
  String memberSettlePaysName(String name) {
    return 'Paga a $name';
  }

  @override
  String get memberSettleReceivesFromYou => 'Recibe de ti';

  @override
  String memberSettleReceivesFromName(String name) {
    return 'Recibe de $name';
  }

  @override
  String activityEventTripGuestAdded(String name) {
    return 'añadió a $name (sin la app)';
  }

  @override
  String get activityEventTripGuestAddedNoName => 'añadió a una persona sin la app';

  @override
  String activityEventTripGuestRenamed(String previous, String name) {
    return 'cambió el nombre de $previous a $name';
  }

  @override
  String get activityEventTripGuestRenamedNoName => 'cambió el nombre de una persona sin la app';

  @override
  String activityChangedParts(String parts) {
    return 'cambios: $parts';
  }

  @override
  String get activityChangePayer => 'pagador';

  @override
  String get activityChangeCategory => 'categoría';

  @override
  String get activityChangeNote => 'nota';

  @override
  String get activityChangeDate => 'fecha';

  @override
  String get activityChangeSplit => 'reparto';

  @override
  String get activityChangeReceipt => 'recibo';
}
