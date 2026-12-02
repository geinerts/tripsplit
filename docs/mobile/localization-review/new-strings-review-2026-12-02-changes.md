# Changed translations, 2 December 2026

Generated from `reviews.json` (records dated 2026-12-02 whose wording changed).
Rows marked ⚑ need a native speaker's decision.

## German (de)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `expenseItemsAddFirst` | Add items first, then pick who had what. | Füge zuerst Posten hinzu und wähle dann, wer was hatte. | Füge zuerst Positionen hinzu und wähle dann, wer was hatte. | Consistent item term "Positionen". |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Gib zuerst den Betrag ein oder wähle Nach Posten. | Gib zuerst den Betrag ein oder wähle „Positionen“. | Name the real option label (expenseItemsLabel "Positionen"); the English says "By item" but the option is labelled "Items". |
| `expenseSplitItemsHint` | Each person pays for their own items | Jede Person zahlt ihre eigenen Posten | Jede Person zahlt ihre eigenen Positionen | Receipt line items are "Positionen" in the item editor (13 strings); this flow mixed in "Posten". |
| `quickSplitFromAction` | From a quick split | Aus Quick Split | Aus einer schnellen Aufteilung | Quick split was left in English; use the term used by the other Quick split strings. |
| `quickSplitFromTitle` | Add a quick split | Quick Split hinzufügen | Schnelle Aufteilung hinzufügen | Quick split was left in English; use the term used by the other Quick split strings. |
| `quickSplitNoneLoaded` | Couldn't load your quick splits. Try again. | Deine Schnellaufteilungen konnten nicht geladen werden. Versuch es erneut. | Deine schnellen Aufteilungen konnten nicht geladen werden. Versuch es erneut. | Use the same Quick split term as the rest of the feature (was a one-off compound). |
| `quickSplitUnfitNotInTrip` | {name} isn't in this trip | {name} ist nicht in dieser Reise | {name} ist nicht Teil dieser Reise | "in dieser Reise" is unidiomatic; "Teil dieser Reise" matches the meaning (not a trip member). |
| `quickSplitUnfitNotInTripMore` | {count, plural, =1{{name} and 1 more aren't in this trip} other{{name} and {count} more aren't in this trip}} | {count, plural, =1{{name} und 1 weitere Person sind nicht in dieser Reise} other{{name} und {count} weitere sind nicht in dieser Reise}} | {count, plural, =1{{name} und 1 weitere Person sind nicht Teil dieser Reise} other{{name} und {count} weitere sind nicht Teil dieser Reise}} | Same wording as quickSplitUnfitNotInTrip. |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Der Beleg konnte nicht gelesen werden. Du kannst die Posten selbst eingeben. | Der Beleg konnte nicht gelesen werden. Du kannst die Positionen selbst eingeben. | Consistent item term "Positionen". |
| `receiptAiNoItems` | No items found on the receipt. | Keine Posten auf dem Beleg gefunden. | Keine Positionen auf dem Beleg gefunden. | Consistent item term "Positionen". |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | Das Belegfoto wird an OpenAI gesendet, um die Posten zu lesen. Gesendet wird nur das Foto, nicht dein Name, deine E-Mail oder deine Reise. Du prüfst alles vor dem Speichern. Mehr in der Datenschutzerklärung. | Das Belegfoto wird an OpenAI gesendet, um die Positionen zu lesen. Gesendet wird nur das Foto, nicht dein Name, deine E-Mail oder deine Reise. Du prüfst alles vor dem Speichern. Mehr in der Datenschutzerklärung. | Consistent item term "Positionen"; consent scope unchanged. |
| `receiptAiTotalsMismatch` | Totals don't match, check the items. | Die Summen stimmen nicht, prüfe die Posten. | Die Summen stimmen nicht, prüfe die Positionen. | Consistent item term "Positionen". |

## Spanish (es)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `expenseItemsEntered` | Entered from the receipt | Introducido del ticket | Introducido desde el recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseItemsMissing` | {amount} is missing from the receipt total | Faltan {amount} para el total del ticket | Faltan {amount} para el total del recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseItemsOver` | {amount} more than the receipt total | {amount} más que el total del ticket | {amount} más que el total del recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseReceiptChip` | Receipt | Ticket | Recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Introduce primero el importe o elige Por artículos. | Introduce primero el importe o elige «Artículos». | names the visible option label (expenseItemsLabel) |
| `quickSplitFromAction` | From a quick split | Desde un Quick split | Desde una división rápida | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Añadir un Quick split | Añadir una división rápida | glossary: Quick split was left in English |
| `yourShare` | Your share | tu parte | Tu parte | label started with a lowercase letter |

## French (fr)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteIntro` | Confirm deletion by email. Once confirmed, it cannot be undone. | Confirme la suppression par e-mail. Une fois confirmée, elle est irréversible. | Confirmez la suppression par e-mail. Une fois confirmée, elle est irréversible. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `accountDeleteSentHint` | Your account stays active until you confirm deletion. | Ton compte reste actif jusqu’à confirmation de la suppression. | Votre compte reste actif jusqu’à confirmation de la suppression. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `expenseItemsAddFirst` | Add items first, then pick who had what. | Ajoute d’abord des articles, puis choisis qui a pris quoi. | Ajoutez d’abord des articles, puis choisissez qui a pris quoi. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `expenseItemsEntered` | Entered from the receipt | Saisi depuis le ticket | Saisi depuis le reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `expenseItemsMissing` | {amount} is missing from the receipt total | Il manque {amount} par rapport au total du ticket | Il manque {amount} par rapport au total du reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `expenseItemsOver` | {amount} more than the receipt total | {amount} de plus que le total du ticket | {amount} de plus que le total du reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `expenseReceiptChip` | Receipt | Ticket | Reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Saisis d’abord le montant ou choisis Par article. | Saisissez d’abord le montant ou choisissez « Articles ». | address form: the catalog uses "vous" (134 vs 2 strings); names the visible option label (expenseItemsLabel) |
| `expenseSplitExactHint` | Enter what each person pays | Indique ce que paie chaque personne | Indiquez ce que paie chaque personne | address form: the catalog uses "vous" (134 vs 2 strings) |
| ⚑ `expenseTypeNoneFood` | Just food | Repas simple | (kept) | kept; "simple" may read as "a simple meal" instead of "no specific type" |
| `homeShareByCurrencyTitle` | Your share by currency | Ta part par devise | Votre part par devise | address form: the catalog uses "vous" (134 vs 2 strings) |
| `homeYourQuickSplits` | Your quick splits | Tes partages rapides | Vos partages rapides | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationCommentAddedBodyGeneric` | {name} commented on your expense. | {name} a commenté ta dépense. | {name} a commenté votre dépense. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationCommentAddedTitle` | New comment on your expense | Nouveau commentaire sur ta dépense | Nouveau commentaire sur votre dépense | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationHeadlineFriendAccepted` | {name} is now your friend | {name} est maintenant ton ami | {name} est maintenant votre ami | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationHeadlineFriendRequest` | {name} wants to be friends | {name} veut être ton ami | {name} veut être votre ami | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationHeadlineMentioned` | {name} mentioned you | {name} t'a mentionné | {name} vous a mentionné | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationHeadlineSentYou` | {name} sent you {amount} | {name} t'a envoyé {amount} | {name} vous a envoyé {amount} | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationQuickSplitAddedBodyGeneric` | You were added to a quick split. | Tu as été ajouté à un partage rapide. | Vous avez été ajouté à un partage rapide. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationQuickSplitAddedBodyWithAmount` | {name} added you to a quick split of {amount} | {name} t'a ajouté à un partage rapide de {amount} | {name} vous a ajouté à un partage rapide de {amount} | address form: the catalog uses "vous" (134 vs 2 strings) |
| `notificationQuickSplitAddedBodyWithNote` | {name} added you to a quick split: {note} | {name} t'a ajouté à un partage rapide : {note} | {name} vous a ajouté à un partage rapide : {note} | address form: the catalog uses "vous" (134 vs 2 strings) |
| `profilePushCommentsSubtitle` | New comments on your expenses and mentions of you | Nouveaux commentaires sur tes dépenses et mentions de toi | Nouveaux commentaires sur vos dépenses et mentions de votre nom | address form: the catalog uses "vous" (134 vs 2 strings) |
| `profilePushLocationSubtitle` | When someone in your trip starts sharing their location | Quand quelqu’un de ton voyage partage sa position | Quand quelqu’un de votre voyage partage sa position | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitFriendsFailed` | Couldn't load friends. You can still add a name. | Impossible de charger les amis. Tu peux quand même ajouter un nom. | Impossible de charger les amis. Vous pouvez quand même ajouter un nom. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitFromAction` | From a quick split | Depuis un Quick split | Depuis un partage rapide | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Ajouter un Quick split | Ajouter un partage rapide | glossary: Quick split was left in English |
| `quickSplitNeedTwoPeople` | Add at least one more person. | Ajoute au moins une autre personne. | Ajoutez au moins une autre personne. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitNoActiveTrip` | You have no active trip. | Tu n'as aucun voyage actif. | Vous n'avez aucun voyage actif. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitNoneLoaded` | Couldn't load your quick splits. Try again. | Impossible de charger tes partages rapides. Réessaie. | Impossible de charger vos partages rapides. Réessayez. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitShareIncludeReceipt` | Include the receipt photo | Inclure la photo du ticket | Inclure la photo du reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `quickSplitUnfitOnlyYou` | Only you are in it | Il n’y a que toi | Il n’y a que vous | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitYourPart` | your part {amount} | ta part {amount} | votre part {amount} | address form: the catalog uses "vous" (134 vs 2 strings) |
| `quickSplitsEmpty` | Quick splits you're in show up here. | Les partages rapides dont tu fais partie s'affichent ici. | Les partages rapides dont vous faites partie s'affichent ici. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `receiptAiCheckItems` | Some lines were hard to read, check them. | Certaines lignes étaient difficiles à lire, vérifie-les. | Certaines lignes étaient difficiles à lire, vérifiez-les. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Impossible de lire le reçu. Tu peux ajouter les articles à la main. | Impossible de lire le reçu. Vous pouvez ajouter les articles à la main. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | La photo du reçu est envoyée à OpenAI pour lire les articles. Seule la photo est envoyée, pas ton nom, ton e-mail ni ton voyage. Tu vérifies tout avant d’enregistrer. Plus de détails dans la Politique de confidentialité. | La photo du reçu est envoyée à OpenAI pour lire les articles. Seule la photo est envoyée, pas votre nom, votre e-mail ni votre voyage. Vous vérifiez tout avant d’enregistrer. Plus de détails dans la Politique de confidentialité. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `receiptAiTotalsMismatch` | Totals don't match, check the items. | Les totaux ne correspondent pas, vérifie les articles. | Les totaux ne correspondent pas, vérifiez les articles. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `receiptButtonTooltip` | Scan or pick a receipt | Scanner ou choisir un ticket | Scanner ou choisir un reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `scanReceiptAction` | Scan receipt | Scanner le ticket | Scanner le reçu | glossary: receipt is "reçu" in the rest of the catalog |
| `workspaceFiltersLoadedHint` | Filters cover loaded expenses. Load more to include older expenses. | Les filtres concernent les dépenses chargées. Charge davantage de dépenses pour inclure les plus anciennes. | Les filtres concernent les dépenses chargées. Chargez davantage de dépenses pour inclure les plus anciennes. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `workspaceFiltersNoMatchesHint` | Change the filters or clear them to see all loaded expenses. | Modifie ou efface les filtres pour voir toutes les dépenses chargées. | Modifiez ou effacez les filtres pour voir toutes les dépenses chargées. | address form: the catalog uses "vous" (134 vs 2 strings) |
| `yearSummaryBannerBody` | See your year and share it | Découvre ton année et partage-la | Découvrez votre année et partagez-la | address form: the catalog uses "vous" (134 vs 2 strings) |
| `yearSummaryBannerTitle` | Your {year} in travel | Ton année {year} en voyage | Votre année {year} en voyage | address form: the catalog uses "vous" (134 vs 2 strings) |

## Italian (it)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `expenseItemList` | Item list | Elenco articoli | Elenco voci | consistency: the items screen calls a line "voce" (label Voci), not "articolo" |
| `expenseItemsAllAssigned` | All items assigned · {total} | Tutti gli articoli assegnati · {total} | Tutte le voci assegnate · {total} | consistency: the items screen calls a line "voce" (label Voci), not "articolo" |
| `expenseItemsCheck` | Items {items} + tax or tip {extra} = {total} | Articoli {items} + tasse o mancia {extra} = {total} | Voci {items} + tasse o mancia {extra} = {total} | consistency: the items screen calls a line "voce" (label Voci), not "articolo" |
| `expenseNextItem` | Next item | Articolo successivo | Voce successiva | consistency: the items screen calls a line "voce" (label Voci), not "articolo" |
| ⚑ `expenseReceiptChip` | Receipt | Scontrino | (kept) | kept; the catalog uses both "scontrino" and "ricevuta" for receipt |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Inserisci prima l’importo o scegli Per voce. | Inserisci prima l’importo o scegli “Voci”. | names the visible option label (expenseItemsLabel) |
| `profilePushCommentsSubtitle` | New comments on your expenses and mentions of you | Nuovi commenti sulle tue spese e menzioni di te | Nuovi commenti sulle tue spese e menzioni che ti riguardano | "menzioni di te" is unidiomatic |
| `quickSplitFromAction` | From a quick split | Da un Quick split | Da una divisione rapida | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Aggiungi un Quick split | Aggiungi una divisione rapida | glossary: Quick split was left in English |
| ⚑ `tripReportYourSettlements` | Your settlements | I tuoi saldi | (kept) | kept; "saldi" also means balances, "pagamenti da saldare" may be clearer |

## Portuguese (Portugal) (pt)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteSending` | Sending confirmation email | Envio de e-mail de confirmação | A enviar o e-mail de confirmação | progress message, was a noun phrase |
| `expenseItemsAddFirst` | Add items first, then pick who had what. | Adiciona primeiro os itens e depois escolhe quem ficou com o quê. | Adiciona primeiro os artigos e depois escolhe quem ficou com o quê. | consistency: the items screen uses "artigo" (label Artigos), not "item" |
| `expenseItemsEntered` | Entered from the receipt | Introduzido do talão | Introduzido a partir do recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseItemsMissing` | {amount} is missing from the receipt total | Faltam {amount} para o total do talão | Faltam {amount} para o total do recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseItemsOver` | {amount} more than the receipt total | {amount} acima do total do talão | {amount} acima do total do recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseReceiptChip` | Receipt | Talão | Recibo | glossary: receipt is "recibo" in the rest of the catalog |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Introduz primeiro o valor ou escolhe Por item. | Introduz primeiro o valor ou escolhe «Artigos». | names the visible option label (expenseItemsLabel) |
| `expenseSplitItemsHint` | Each person pays for their own items | Cada pessoa paga os seus próprios itens | Cada pessoa paga os seus próprios artigos | consistency: the items screen uses "artigo" (label Artigos), not "item" |
| `liveSharingUntil` | Sharing until {time}, then it stops on its own. | A partilhar até às {time}; depois para sozinho. | A partilhar até às {time}; depois para automaticamente. | "para sozinho" had the wrong gender for "partilha" |
| `profilePushCommentsSubtitle` | New comments on your expenses and mentions of you | Novos comentários nas suas despesas e menções a você | Novos comentários nas suas despesas e menções ao seu nome | "menções a você" is unnatural in European Portuguese |
| `quickSplitFromAction` | From a quick split | De um Quick split | De uma divisão rápida | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Adicionar um Quick split | Adicionar uma divisão rápida | glossary: Quick split was left in English |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Não foi possível ler o recibo. Podes adicionar os itens à mão. | Não foi possível ler o recibo. Podes adicionar os artigos à mão. | consistency: the items screen uses "artigo" (label Artigos), not "item" |
| `receiptAiNoItems` | No items found on the receipt. | Nenhum item encontrado no recibo. | Nenhum artigo encontrado no recibo. | consistency: the items screen uses "artigo" (label Artigos), not "item" |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | A foto do recibo é enviada à OpenAI para ler os itens. Só é enviada a foto, não o teu nome, email ou viagem. Verificas tudo antes de guardar. Mais na Política de Privacidade. | A foto do recibo é enviada à OpenAI para ler os artigos. Só é enviada a foto, não o teu nome, email ou viagem. Verificas tudo antes de guardar. Mais na Política de Privacidade. | consistency: the items screen uses "artigo" (label Artigos), not "item" |
| `receiptAiTotalsMismatch` | Totals don't match, check the items. | Os totais não coincidem, verifica os itens. | Os totais não coincidem, verifica os artigos. | consistency: the items screen uses "artigo" (label Artigos), not "item" |

## Polish (pl)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteReasonPrivacy` | I’d prefer to remove my account details | Wolałbym usunąć dane mojego konta | Wolę usunąć dane mojego konta | first person was masculine only; neutral wording works for everyone |
| `accountDeleteReasonTechnical` | I’ve run into bugs or technical problems | Napotkałem błędy lub problemy techniczne | Pojawiają się błędy lub problemy techniczne | first person was masculine only; neutral wording works for everyone |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Najpierw wpisz kwotę albo wybierz Według pozycji. | Najpierw wpisz kwotę albo wybierz „Pozycje”. | names the visible option label (expenseItemsLabel) |
| `liveVisibleTo` | {count, plural, one{Visible to 1 member of {trip}} other{Visible to {count} members of {trip}}} | {count, plural, one{Widoczne dla 1 uczestnika {trip}} few{Widoczne dla {count} uczestników {trip}} many{Widoczne dla {count} uczestników {trip}} other{Widoczne dla {count} uczestników {trip}}} | {count, plural, one{Widoczne dla 1 uczestnika podróży {trip}} few{Widoczne dla {count} uczestników podróży {trip}} many{Widoczne dla {count} uczestników podróży {trip}} other{Widoczne dla {count} uczestników podróży {trip}}} | a trip name cannot be declined; an appositive noun ("podróży") carries the case |
| `notificationHeadlineInvited` | Invitation to {trip} | Zaproszenie do {trip} | Zaproszenie do podróży {trip} | a trip name cannot be declined; an appositive noun ("podróży") carries the case |
| `quickSplitFromAction` | From a quick split | Z Quick split | Z szybkiego podziału | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Dodaj Quick split | Dodaj szybki podział | glossary: Quick split was left in English |
| ⚑ `tripReportYouPaid` | You paid | Zapłacono przez Ciebie | (kept) | kept; passive voice reads stiff in a report column |

## Dutch (nl)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteReasonOther` | I’m leaving for a different reason | Ik vertrek om een andere reden | Ik stop om een andere reden | "vertrek" reads as physically leaving |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Vul eerst het bedrag in of kies Per item. | Vul eerst het bedrag in of kies ‘Items’. | names the visible option label (expenseItemsLabel) |
| `expenseTypeNoneActivities` | Just activity | Gewoon activiteit | Gewoon een activiteit | "Gewoon activiteit" was ungrammatical |
| `profilePushTripInvitesSubtitle` | Invitations and people joining or leaving a trip | Uitnodigingen en mensen die een reis joinen of verlaten | Uitnodigingen en mensen die zich bij een reis aansluiten of die verlaten | "joinen" is an anglicism |
| `quickSplitFromAction` | From a quick split | Uit een Quick split | Uit een snelle verdeling | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Quick split toevoegen | Snelle verdeling toevoegen | glossary: Quick split was left in English |

## Swedish (sv)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteSending` | Sending confirmation email | Skicka bekräftelsemejl | Skickar bekräftelsemejl | progress message was an imperative |
| `activityEventTripSettled` | All transfers are confirmed, the trip is settled | Alla överföringar är bekräftade, resan är reglerad | Alla överföringar är bekräftade, resan är uppgjord | "reglerad" means regulated; the app says "göra upp" for settling |
| `expenseItemsAddFirst` | Add items first, then pick who had what. | Lägg först till rader och välj sedan vem som hade vad. | Lägg först till artiklar och välj sedan vem som hade vad. | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `expenseItemsClearAll` | Clear all items | Ta bort alla poster | Ta bort alla artiklar | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Ange beloppet först eller välj Per rad. | Ange beloppet först eller välj ”Artiklar”. | names the visible option label (expenseItemsLabel) |
| `expenseSplitItemsHint` | Each person pays for their own items | Var och en betalar sina egna poster | Var och en betalar sina egna artiklar | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `quickSplitFromAction` | From a quick split | Från en Quick split | Från en snabbdelning | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Lägg till en Quick split | Lägg till en snabbdelning | glossary: Quick split was left in English |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Kvittot kunde inte läsas. Du kan lägga till raderna själv. | Kvittot kunde inte läsas. Du kan lägga till artiklarna själv. | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `receiptAiNoItems` | No items found on the receipt. | Inga rader hittades på kvittot. | Inga artiklar hittades på kvittot. | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | Fotot av kvittot skickas till OpenAI för att läsa raderna. Bara fotot skickas, inte ditt namn, din e-post eller din resa. Du kontrollerar allt innan du sparar. Mer i integritetspolicyn. | Fotot av kvittot skickas till OpenAI för att läsa artiklarna. Bara fotot skickas, inte ditt namn, din e-post eller din resa. Du kontrollerar allt innan du sparar. Mer i integritetspolicyn. | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |
| `receiptAiTotalsMismatch` | Totals don't match, check the items. | Summorna stämmer inte, kontrollera raderna. | Summorna stämmer inte, kontrollera artiklarna. | consistency: the items screen uses "artikel" (label Artiklar); "rad/post" was mixed in |

## Danish (da)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteSending` | Sending confirmation email | Afsendelse af bekræftelses-e-mail | Sender bekræftelses-e-mail | progress message was a noun phrase |
| `expenseItemsClearAll` | Clear all items | Slet alle poster | Slet alle varer | consistency: the items screen uses "vare" (label Varer), not "post" |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Indtast først beløbet, eller vælg Efter vare. | Indtast først beløbet, eller vælg »Varer«. | names the visible option label (expenseItemsLabel) |
| `expenseSplitItemsHint` | Each person pays for their own items | Hver person betaler for sine egne poster | Hver person betaler for sine egne varer | consistency: the items screen uses "vare" (label Varer), not "post" |
| `quickSplitFromAction` | From a quick split | Fra et Quick split | Fra en hurtig deling | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Tilføj et Quick split | Tilføj en hurtig deling | glossary: Quick split was left in English |
| `quickSplitNoneLoaded` | Couldn't load your quick splits. Try again. | Dine hurtige deleinger kunne ikke indlæses. Prøv igen. | Dine hurtige delinger kunne ikke indlæses. Prøv igen. | typo "deleinger" |
| `quickSplitUnfitOnlyYou` | Only you are in it | Kun dig er med | Kun du er med | grammar: subject form "du" |

## Norwegian Bokmål (nb)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteSending` | Sending confirmation email | Sende bekreftelses-e-post | Sender bekreftelses-e-post | progress message was an infinitive |
| `expenseItemsCheck` | Items {items} + tax or tip {extra} = {total} | Varer {items} + avgift eller tips {extra} = {total} | Varer {items} + skatt eller tips {extra} = {total} | consistency with expenseItemExtra ("Skatt eller tips") |
| `expenseItemsClearAll` | Clear all items | Slett alle poster | Slett alle varer | consistency: the items screen uses "vare" (label Varer), not "post" |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Skriv inn beløpet først, eller velg Per vare. | Skriv inn beløpet først, eller velg «Varer». | names the visible option label (expenseItemsLabel) |
| `expenseSplitItemsHint` | Each person pays for their own items | Hver person betaler for sine egne poster | Hver person betaler for sine egne varer | consistency: the items screen uses "vare" (label Varer), not "post" |
| `quickSplitFromAction` | From a quick split | Fra et Quick split | Fra en hurtigdeling | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Legg til et Quick split | Legg til en hurtigdeling | glossary: Quick split was left in English |

## Finnish (fi)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteSending` | Sending confirmation email | Vahvistussähköpostin lähettäminen | Lähetetään vahvistussähköpostia | progress message was a noun phrase |
| `activityEventTripSettled` | All transfers are confirmed, the trip is settled | Kaikki siirrot on vahvistettu, matka on maksettu | Kaikki siirrot on vahvistettu, matkan maksut on selvitetty | "matka on maksettu" said the trip itself was paid for |
| `expenseItemsAddFirst` | Add items first, then pick who had what. | Lisää ensin rivit ja valitse sitten, kuka otti mitäkin. | Lisää ensin tuotteet ja valitse sitten, kuka otti mitäkin. | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| `expenseItemsCheck` | Items {items} + tax or tip {extra} = {total} | Tuotteet {items} + verot tai tippi {extra} = {total} | Tuotteet {items} + vero tai juomaraha {extra} = {total} | consistency with expenseItemExtra ("Vero tai juomaraha") |
| `expenseItemsClearAll` | Clear all items | Poista kaikki rivit | Poista kaikki tuotteet | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Syötä ensin summa tai valitse Riveittäin. | Syötä ensin summa tai valitse ”Tuotteet”. | names the visible option label (expenseItemsLabel) |
| `notificationCommentMentionBody` | {name} mentioned you in a comment on "{note}". | {name} mainitsi sinut kommentissa kohteeseen ”{note}”. | {name} mainitsi sinut kommentissa kuluun ”{note}”. | "kohteeseen" (to the target) is unclear; the note is an expense |
| `quickSplitFromAction` | From a quick split | Quick splitistä | Pikajaosta | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Lisää Quick split | Lisää pikajako | glossary: Quick split was left in English |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Kuittia ei voitu lukea. Voit lisätä rivit itse. | Kuittia ei voitu lukea. Voit lisätä tuotteet itse. | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| `receiptAiNoItems` | No items found on the receipt. | Kuitista ei löytynyt rivejä. | Kuitista ei löytynyt tuotteita. | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | Kuitin kuva lähetetään OpenAI:lle rivien lukemista varten. Vain kuva lähetetään, ei nimeäsi, sähköpostiasi tai matkaasi. Tarkistat kaiken ennen tallentamista. Lisää tietosuojakäytännössä. | Kuitin kuva lähetetään OpenAI:lle tuotteiden lukemista varten. Vain kuva lähetetään, ei nimeäsi, sähköpostiasi tai matkaasi. Tarkistat kaiken ennen tallentamista. Lisää tietosuojakäytännössä. | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| `receiptAiTotalsMismatch` | Totals don't match, check the items. | Summat eivät täsmää, tarkista rivit. | Summat eivät täsmää, tarkista tuotteet. | consistency: the items screen uses "tuote" (label Tuotteet), not "rivi" |
| ⚑ `tripReportYourSettlements` | Your settlements | Sinun tilityksesi | (kept) | kept; "tilitys" is accepted but "maksujen selvitys" may read better |
| `workspaceExpenseFilters` | Expense filters | Menojen suodattimet | Kulujen suodattimet | glossary: expense is "kulu" in the rest of the catalog, not "meno" |
| `workspaceFiltersLoadedHint` | Filters cover loaded expenses. Load more to include older expenses. | Suodattimet koskevat ladattuja menoja. Lataa lisää, jotta myös vanhemmat menot tulevat mukaan. | Suodattimet koskevat ladattuja kuluja. Lataa lisää, jotta myös vanhemmat kulut tulevat mukaan. | glossary: expense is "kulu" in the rest of the catalog, not "meno" |
| `workspaceFiltersNoMatchesHint` | Change the filters or clear them to see all loaded expenses. | Muuta tai tyhjennä suodattimet nähdäksesi kaikki ladatut menot. | Muuta tai tyhjennä suodattimet nähdäksesi kaikki ladatut kulut. | glossary: expense is "kulu" in the rest of the catalog, not "meno" |
| `yearSummaryTopCompanion` | Most trips with | Eniten matkoja kanssa | Eniten yhteisiä matkoja | "kanssa" needs a noun before it; the name is shown separately |

## Czech (cs)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteReasonPrivacy` | I’d prefer to remove my account details | Raději bych odstranil údaje o svém účtu | Chci raději odstranit údaje o svém účtu | first person was masculine only; neutral wording works for everyone |
| `accountDeleteReasonTechnical` | I’ve run into bugs or technical problems | Narazil jsem na chyby nebo technické problémy | Narážím na chyby nebo technické problémy | first person was masculine only; neutral wording works for everyone |
| `accountDeleteSending` | Sending confirmation email | Odeslání potvrzovacího e-mailu | Odesílání potvrzovacího e-mailu | progress message: ongoing form |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Nejdřív zadej částku, nebo zvol Podle položek. | Nejdřív zadej částku, nebo zvol „Položky“. | names the visible option label (expenseItemsLabel) |
| `notificationCommentMentionBody` | {name} mentioned you in a comment on "{note}". | {name} vás zmínil v komentáři k „{note}“. | {name} vás zmínil(a) v komentáři k „{note}“. | other notifications use the (a) form for gender; this one was masculine only |
| `notificationCommentMentionBodyGeneric` | {name} mentioned you in a comment. | {name} vás zmínil v komentáři. | {name} vás zmínil(a) v komentáři. | other notifications use the (a) form for gender; this one was masculine only |
| `notificationHeadlineFriendAccepted` | {name} is now your friend | {name} je teď tvůj přítel | {name} je teď mezi tvými přáteli | "tvůj přítel" can read as "your boyfriend" |
| `notificationHeadlineFriendRequest` | {name} wants to be friends | {name} chce být tvůj přítel | {name} si tě chce přidat mezi přátele | "chce být tvůj přítel" can read as "wants to be your boyfriend" |
| `notificationHeadlineInvited` | Invitation to {trip} | Pozvánka do {trip} | Pozvánka do výletu {trip} | a trip name cannot be declined; the appositive noun "výletu" carries the case |
| `notificationLiveLocationBody` | {name} started sharing their live location in "{trip}". | {name} začal(a) sdílet polohu v reálném čase ve výletu „{trip}“. | {name} začal(a) sdílet polohu v reálném čase na výletě „{trip}“. | preposition: one is "na výletě", not "v výletu" |
| `quickSplitFromAction` | From a quick split | Z Quick split | Z rychlého rozdělení | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Přidat Quick split | Přidat rychlé rozdělení | glossary: Quick split was left in English |
| `quickSplitUnfitNotInTrip` | {name} isn't in this trip | {name} není v tomto výletu | {name} není na tomto výletě | preposition: one is "na výletě", not "v výletu" |
| `quickSplitUnfitNotInTripMore` | {count, plural, =1{{name} and 1 more aren't in this trip} other{{name} and {count} more aren't in this trip}} | {count, plural, one{{name} a {count} další nejsou v tomto výletu} few{{name} a {count} další nejsou v tomto výletu} other{{name} a {count} dalších nejsou v tomto výletu}} | {count, plural, one{{name} a {count} další nejsou na tomto výletě} few{{name} a {count} další nejsou na tomto výletě} other{{name} a {count} dalších nejsou na tomto výletě}} | preposition: one is "na výletě", not "v výletu" |
| `yourShare` | Your share | Tvůj podíl. | Tvůj podíl | label had a stray trailing period |

## Ukrainian (uk)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `accountDeleteReasonPrivacy` | I’d prefer to remove my account details | Я волів би видалити дані свого облікового запису | Хочу видалити дані свого облікового запису | first person was masculine only; neutral wording works for everyone |
| `accountDeleteReasonTechnical` | I’ve run into bugs or technical problems | Я зіткнувся з помилками або технічними проблемами | Виникають помилки або технічні проблеми | first person was masculine only; neutral wording works for everyone |
| `activityEventTripGuestAdded` | added {name} (without the app) | додав(ла) {name} (без застосунку) | додав(-ла) {name} (без застосунку) | consistency: other activity lines write "(-ла)" |
| `activityEventTripGuestAddedNoName` | added a person without the app | додав(ла) людину без застосунку | додав(-ла) людину без застосунку | consistency: other activity lines write "(-ла)" |
| `activityEventTripGuestRenamed` | renamed {previous} to {name} | перейменував(ла) {previous} на {name} | перейменував(-ла) {previous} на {name} | consistency: other activity lines write "(-ла)" |
| `activityEventTripGuestRenamedNoName` | renamed a person without the app | перейменував(ла) людину без застосунку | перейменував(-ла) людину без застосунку | consistency: other activity lines write "(-ла)" |
| `expenseAdjustmentsMustFit` | Adjustments can't exceed the total, and nobody can owe less than zero. | Коригування не можуть перевищувати загальну суму, і ніхто не може винити менше за нуль. | Коригування не можуть перевищувати загальну суму, і ніхто не може бути винен менше за нуль. | "винити" means "to blame" |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Спершу введіть суму або виберіть «За позиціями». | Спершу введіть суму або виберіть «Позиції». | names the visible option label (expenseItemsLabel) |
| `notificationCommentMentionBody` | {name} mentioned you in a comment on "{note}". | {name} згадав вас у коментарі до «{note}». | {name} згадує вас у коментарі до «{note}». | other notifications use the present tense, which avoids gendered past forms |
| `notificationCommentMentionBodyGeneric` | {name} mentioned you in a comment. | {name} згадав вас у коментарі. | {name} згадує вас у коментарі. | other notifications use the present tense, which avoids gendered past forms |
| `notificationHeadlineInvited` | Invitation to {trip} | Запрошення до {trip} | Запрошення до подорожі {trip} | a trip name cannot be declined; the appositive noun "подорожі" carries the case |
| `quickSplitFromAction` | From a quick split | З Quick split | Зі швидкого поділу | glossary: Quick split was left in English |
| `quickSplitFromTitle` | Add a quick split | Додати Quick split | Додати швидкий поділ | glossary: Quick split was left in English |
| `quickSplitNoneLoaded` | Couldn't load your quick splits. Try again. | Не вдалося завантажити ваші швидкі розподіли. Спробуйте ще раз. | Не вдалося завантажити ваші швидкі поділи. Спробуйте ще раз. | glossary: quick split is "швидкий поділ", not "розподіл" |
| `quickSplitUnfitNoAccount` | {name} has no SPLYTO account | У {name} немає облікового запису SPLYTO | У користувача {name} немає облікового запису SPLYTO | a name cannot be declined; the appositive noun carries the case |
| `quickSplitUnfitNotInTrip` | {name} isn't in this trip | {name} немає в цій поїздці | {name} не бере участі в цій поїздці | a name cannot be declined; "немає" needed the genitive, so the sentence uses the nominative instead |
| `quickSplitUnfitNotInTripMore` | {count, plural, =1{{name} and 1 more aren't in this trip} other{{name} and {count} more aren't in this trip}} | {count, plural, one{{name} і ще {count} немає в цій поїздці} few{{name} і ще {count} немає в цій поїздці} many{{name} і ще {count} немає в цій поїздці} other{{name} і ще {count} немає в цій поїздці}} | {count, plural, one{{name} і ще {count} не беруть участі в цій поїздці} few{{name} і ще {count} не беруть участі в цій поїздці} many{{name} і ще {count} не беруть участі в цій поїздці} other{{name} і ще {count} не беруть участі в цій поїздці}} | a name cannot be declined; "немає" needed the genitive, so the sentence uses the nominative instead |

## Latvian (lv)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Vispirms ievadi summu vai izvēlies "Pa pozīcijām". | Vispirms ievadi summu vai izvēlies “Pozīcijas”. | names the visible option label (expenseItemsLabel) |
| `homeShareByCurrencyTrips` | {count, plural, =1{1 trip} other{{count} trips}} | {count, plural, zero{{count} braucienu} one{{count} brauciens} other{{count} braucieni}} | {count, plural, zero{{count} ceļojumu} one{{count} ceļojums} other{{count} ceļojumi}} | glossary: trip is "ceļojums" in the rest of the catalog, not "brauciens"/"trips" |
| `liveShareShort` | Your trip members see where you are. Stop anytime. | Tripa dalībnieki redz, kur tu esi. Vari apturēt jebkurā brīdī. | Ceļojuma dalībnieki redz, kur tu esi. Vari apturēt jebkurā brīdī. | glossary: trip is "ceļojums" in the rest of the catalog, not "brauciens"/"trips" |
| `liveSharingUntil` | Sharing until {time}, then it stops on its own. | Kopīgo līdz {time}, tad apstāsies pats. | Kopīgošana līdz {time}, tad tā beigsies automātiski. | "apstāsies pats" had no clear subject and was masculine |
| `liveVisibleTo` | {count, plural, one{Visible to 1 member of {trip}} other{Visible to {count} members of {trip}}} | {count, plural, zero{Redz {count} dalībnieki tripā {trip}} one{Redz {count} dalībnieks tripā {trip}} other{Redz {count} dalībnieki tripā {trip}}} | {count, plural, zero{Redz {count} dalībnieku ceļojumā {trip}} one{Redz {count} dalībnieks ceļojumā {trip}} other{Redz {count} dalībnieki ceļojumā {trip}}} | glossary: trip is "ceļojums" in the rest of the catalog, not "brauciens"/"trips"; the zero form needs the genitive "dalībnieku" |
| ⚑ `memberSettlePaysName` | Pays {name} | Maksā {name} | Maksā dalībniekam {name} | a name cannot be declined; the appositive noun carries the case; "Maksā {name}" read as "{name} pays" |
| ⚑ `memberSettleReceivesFromName` | Receives from {name} | Saņem no {name} | Saņem no dalībnieka {name} | a name cannot be declined; the appositive noun carries the case |
| ⚑ `memberStillToSettle` | Still to settle | Vēl jānokārto | (kept) | kept; "Vēl jānorēķinās" may be clearer |
| `notificationHeadlineInvited` | Invitation to {trip} | Ielūgums uz {trip} | Ielūgums uz ceļojumu {trip} | a name cannot be declined; the appositive noun carries the case |
| `profilePushCommentsSubtitle` | New comments on your expenses and mentions of you | Jauni komentāri pie taviem tēriņiem un tavi pieminējumi | Jauni komentāri pie taviem izdevumiem un tavi pieminējumi | glossary: expense is "izdevums", not "tēriņš" |
| `pushExpenseNotFound` | This expense is no longer in the trip. | Šī izdevuma tripā vairs nav. | Šī izdevuma ceļojumā vairs nav. | glossary: trip is "ceļojums" in the rest of the catalog, not "brauciens"/"trips" |
| `quickSplitFromAction` | From a quick split | No Quick split | No ātrās dalīšanas | glossary: Quick split is "ātrā dalīšana" |
| `quickSplitFromTitle` | Add a quick split | Pievienot Quick split | Pievienot ātro dalīšanu | glossary: Quick split is "ātrā dalīšana" |
| `quickSplitNameHint` | Name (no app needed) | Vārds (app nav vajadzīga) | Vārds (lietotne nav vajadzīga) | "app" is English; the catalog says "lietotne" |
| `quickSplitNoneLoaded` | Couldn't load your quick splits. Try again. | Neizdevās ielādēt tavus quick split. Mēģini vēlreiz. | Neizdevās ielādēt tavas ātrās dalīšanas. Mēģini vēlreiz. | glossary: Quick split is "ātrā dalīšana" |
| `quickSplitUnfitNoAccount` | {name} has no SPLYTO account | {name} nav SPLYTO konta | Lietotājam {name} nav SPLYTO konta | a name cannot be declined; the appositive noun carries the case (dative) |
| `quickStartAnalyticsBody` | Set a budget for your trip or group, then see spending by category, trip and day. | Iestati budžetu sev vai grupai un redzi tēriņus pa kategorijām, ceļojumiem un dienām. | Iestati budžetu ceļojumam vai grupai un redzi tēriņus pa kategorijām, ceļojumiem un dienām. | "sev" (for yourself) did not match "your trip" |
| `quickStartExpenseTitle` | Expenses in many currencies | Tēriņi dažādās valūtās | Izdevumi dažādās valūtās | glossary: expense is "izdevums", not "tēriņš" |
| `receiptAiFailed` | Could not read the receipt. You can add the items by hand. | Neizdevās nolasīt čeku. Pozīcijas vari ievadīt pats. | Neizdevās nolasīt čeku. Pozīcijas vari ievadīt ar roku. | "pats" and "Sveiks" are masculine only |
| `receiptAiNoticeBody` | The receipt photo is sent to OpenAI to read the items. Only the photo is sent, not your name, email or trip. You check everything before saving. More in the Privacy Policy. | Čeka foto tiek nosūtīts OpenAI, lai nolasītu pozīcijas. Tiek sūtīts tikai foto, ne tavs vārds, e-pasts vai ceļojums. Pirms saglabāšanas visu pārbaudi pats. Vairāk privātuma politikā. | Čeka foto tiek nosūtīts OpenAI, lai nolasītu pozīcijas. Tiek sūtīts tikai foto, ne tavs vārds, e-pasts vai ceļojums. Pirms saglabāšanas tu visu pārbaudi. Vairāk privātuma politikā. | "pats" and "Sveiks" are masculine only |
| `tripReportEmailGreeting` | Hi {arg1}, | Sveiks, {arg1}! | Sveiki, {arg1}! | "pats" and "Sveiks" are masculine only |
| `yearSummaryTripsLabel` | {count, plural, =1{trip} other{trips}} | {count, plural, zero{braucienu} one{brauciens} other{braucieni}} | {count, plural, zero{ceļojumu} one{ceļojums} other{ceļojumi}} | glossary: trip is "ceļojums" in the rest of the catalog, not "brauciens"/"trips" |

## Russian (ru)

| Key | English | Before | After | Reason |
| --- | --- | --- | --- | --- |
| `activityEventTripGuestAdded` | added {name} (without the app) | добавил(а) {name} (без приложения) | добавляет {name} (без приложения) | Activity lines use present tense ("добавляет расход"); these four used past tense. |
| `activityEventTripGuestAddedNoName` | added a person without the app | добавил(а) человека без приложения | добавляет человека без приложения | Present tense like the other activity lines. |
| `activityEventTripGuestRenamed` | renamed {previous} to {name} | переименовал(а) {previous} в {name} | переименовывает {previous} в {name} | Present tense like the other activity lines. |
| `activityEventTripGuestRenamedNoName` | renamed a person without the app | переименовал(а) человека без приложения | переименовывает человека без приложения | Present tense like the other activity lines. |
| `balancePaymentFrom` | Payment from {name} | Платёж от {name} | Платёж от участника {name} | Appositive noun keeps the name grammatical. |
| `balancePaymentTo` | Payment to {name} | Платёж для {name} | Платёж участнику {name} | Appositive noun keeps the name grammatical. |
| `expenseReplyTo` | Reply to {name} | Ответ для {name} | Ответ участнику {name} | Appositive noun keeps the name grammatical. |
| `expenseSplitAmountFirst` | Enter the amount first, or choose By item. | Сначала введите сумму или выберите «По позициям». | Сначала введите сумму или выберите «Позиции». | Name the real option label (expenseItemsLabel "Позиции"). |
| `friendsCancelInviteTo` | Cancel invite to {arg1}? | Отменить приглашение для {arg1}? | Отменить приглашение для пользователя {arg1}? | Appositive noun keeps the name grammatical. |
| `friendsConfirmAcceptFriendRequestText` | Accept {arg1}'s friend request? | Принять запрос в друзья от {arg1}? | Принять запрос в друзья от пользователя {arg1}? | Appositive noun keeps the name grammatical. |
| `friendsInviteToCancelled` | Invite to {arg1} cancelled. | Приглашение для {arg1} отменено. | Приглашение для пользователя {arg1} отменено. | Appositive noun keeps the name grammatical. |
| ⚑ `homeSolo` | Solo | Один | Соло | "Один" reads as "alone (masculine)"; the badge marks a solo trip. |
| `homeYourQuickSplits` | Your quick splits | Твои быстрые разделы | Ваши быстрые разделения | Quick split term and formal address. |
| `noExpensesByUserYet` | No expenses for {name} yet. | У {name} пока нет расходов. | {name}: расходов пока нет. | "У {name}" needs a genitive the placeholder cannot provide. |
| `notificationCommentAddedBody` | {name} commented on "{note}". | {name} прокомментировал(а) «{note}». | {name} комментирует «{note}». | Present tense like the other notification and activity lines (avoids gendered past forms). |
| `notificationCommentAddedBodyGeneric` | {name} commented on your expense. | {name} прокомментировал(а) ваш расход. | {name} комментирует ваш расход. | Present tense like the other notification lines. |
| `notificationConfirmationReminderBody` | Reminder: please confirm receiving {amount} from {payer} in "{trip}". | Напоминание: подтвердите получение {amount} от {payer} в «{trip}». | Напоминание: подтвердите получение {amount} от участника {payer} в «{trip}». | Appositive noun keeps the name grammatical. |
| `notificationHeadlineFriendAccepted` | {name} is now your friend | {name} теперь твой друг | {name} теперь ваш друг | Formal address, as in the rest of the catalog. |
| `notificationHeadlineMentioned` | {name} mentioned you | {name} упоминает тебя | {name} упоминает вас | Formal address, as in the rest of the catalog. |
| `notificationHeadlineSentYou` | {name} sent you {amount} | {name} отправляет тебе {amount} | {name} отправляет вам {amount} | Catalog addresses the user formally (вы); headline used ты. |
| `notificationLiveLocationBody` | {name} started sharing their live location in "{trip}". | {name} начал(а) делиться местоположением в реальном времени в «{trip}». | {name} делится геопозицией в «{trip}». | Same term as the live map; present tense like the other notifications. |
| `notificationLiveLocationTitle` | Live location shared | Местоположение в реальном времени | Геопозиция в реальном времени | Live location is "геопозиция" in every live-map string. |
| `notificationPaymentReminderBody` | Reminder: please mark {amount} as sent to {target} in "{trip}". | Напоминание: отметьте {amount} как отправленное для {target} в «{trip}». | Напоминание: отметьте {amount} как отправленное участнику {target} в «{trip}». | Appositive noun keeps the name grammatical. |
| `notificationPaymentSentBody` | {arg1} marked {arg2} as paid to you. | {arg1} отмечает {arg2} как оплаченное вам. | {arg1} отмечает, что заплатил(а) вам {arg2}. | "отмечает {arg2} как оплаченное вам" was ungrammatical. |
| `notificationPaymentSentBodyGeneric` | A payment was marked as sent to you. | Платёж вам отмечен как отправленный. | Платёж для вас отмечен как отправленный. | "Платёж вам отмечен" was ungrammatical. |
| `notificationQuickSplitAddedBodyGeneric` | You were added to a quick split. | Тебя добавили в быстрый раздел. | Вас добавили в быстрое разделение. | Quick split term and formal address. |
| `notificationQuickSplitAddedBodyWithAmount` | {name} added you to a quick split of {amount} | {name} добавляет тебя в быстрый раздел на {amount} | {name} добавляет вас в быстрое разделение на {amount} | Quick split term and formal address. |
| `notificationQuickSplitAddedBodyWithNote` | {name} added you to a quick split: {note} | {name} добавляет тебя в быстрый раздел: {note} | {name} добавляет вас в быстрое разделение: {note} | Quick split term and formal address. |
| ⚑ `notificationQuickSplitAddedTitle` | Quick split | Быстрый раздел | Быстрое разделение | "Быстрый раздел" means "quick section"; Quick split is splitting one bill. |
| `paymentCancelRecordText` | Cancel the {arg1} payment mark to {arg2}? | Отменить отметку о платеже {arg1} для {arg2}? | Отменить отметку о платеже {arg1} участнику {arg2}? | Appositive noun keeps the name grammatical. |
| `paymentConfirmText` | Confirm that you received {arg1} from {arg2}. | Подтвердите, что получили {arg1} от {arg2}. | Подтвердите, что получили {arg1} от участника {arg2}. | Appositive noun keeps the name grammatical. |
| `paymentNotReceivedText` | Mark the {arg1} payment from {arg2} as not received? | Отметить платёж {arg1} от {arg2} как не полученный? | Отметить платёж {arg1} от участника {arg2} как не полученный? | Appositive noun keeps the name grammatical. |
| `paymentRecordSheetBody` | Use this after you paid {arg1} outside Splyto. They will confirm receiving it. | Используйте это после оплаты {arg1} вне Splyto. Получатель подтвердит поступление. | Используйте это, если вы уже заплатили участнику {arg1} вне Splyto. Получатель подтвердит поступление. | {arg1} is a person; "после оплаты {arg1}" put an uninflected name after a noun. |
| `paymentRequestCancelText` | Cancel your {arg1} request to {arg2}? | Отменить ваш запрос на {arg1} к {arg2}? | Отменить ваш запрос на {arg1} к участнику {arg2}? | Appositive noun keeps the name grammatical. |
| `paymentRequestDeclineText` | Decline the {arg1} request from {arg2}? They will be notified. | Отклонить запрос на {arg1} от {arg2}? Отправитель получит уведомление. | Отклонить запрос на {arg1} от участника {arg2}? Отправитель получит уведомление. | Appositive noun keeps the name grammatical. |
| `paymentRequestMarkPaidConfirmText` | Confirm only after you have paid {arg1} to {arg2} outside Splyto. | Подтверждайте только после оплаты {arg1} для {arg2} вне Splyto. | Подтверждайте только после того, как заплатили {arg1} участнику {arg2} вне Splyto. | Appositive noun keeps the name grammatical; clearer "after you paid". |
| `paymentRequestedFrom` | {arg1} requested payment from {arg2} | {arg1} запрашивает платёж у {arg2} | {arg1} запрашивает платёж у участника {arg2} | Appositive noun keeps the name grammatical. |
| ⚑ `paymentShareDetailsConsent` | Share my saved payment details with {arg1} | Поделиться моими платёжными реквизитами с {arg1} | Поделиться моими платёжными реквизитами с участником {arg1} | Appositive noun keeps the name grammatical after "с"; consent scope unchanged. |
| `profilePushLocationSubtitle` | When someone in your trip starts sharing their location | Когда кто-то в поездке начинает делиться местоположением | Когда кто-то в поездке начинает делиться геопозицией | Same term as the live map. |
| `profilePushLocationTitle` | Live location | Местоположение в реальном времени | Геопозиция в реальном времени | Same term as the live map. |
| `profilePushPaymentRequestsTitle` | Payment requests | Запросы на оплату | Запросы на платёж | "Payment request" is "запрос на платёж" everywhere else. |
| `quickSplitDeleteMessage` | It disappears for everyone in it. | Он исчезнет у всех участников. | Оно исчезнет у всех участников. | Pronoun agrees with the neuter noun "разделение". |
| `quickSplitDeleteTitle` | Delete quick split? | Удалить быстрый раздел? | Удалить быстрое разделение? | Quick split term. |
| `quickSplitDeleted` | Quick split deleted | Быстрый раздел удалён | Быстрое разделение удалено | Quick split term. |
| `quickSplitFromAction` | From a quick split | Из Quick split | Из быстрого разделения | "Quick split" was left in English. |
| `quickSplitFromTitle` | Add a quick split | Добавить Quick split | Добавить быстрое разделение | "Quick split" was left in English. |
| ⚑ `quickSplitLabel` | Quick split | Быстрый раздел | Быстрое разделение | Quick split term ("раздел" = section). |
| `quickSplitNeedTwoPeople` | Add at least one more person. | Добавь ещё хотя бы одного человека. | Добавьте ещё хотя бы одного человека. | Formal address, as in the rest of the catalog. |
| `quickSplitNoActiveTrip` | You have no active trip. | У тебя нет активной поездки. | У вас нет активной поездки. | Formal address, as in the rest of the catalog. |
| `quickSplitStillListed` | Added to the trip, but it's still in Quick splits. | Добавлено в поездку, но всё ещё в быстрых разделах. | Добавлено в поездку, но всё ещё в быстрых разделениях. | Quick split term. |
| `quickSplitUnfitNoAccount` | {name} has no SPLYTO account | У {name} нет аккаунта SPLYTO | {name}: нет аккаунта SPLYTO | "У {name}" needs a genitive the placeholder cannot provide. |
| `quickSplitUnfitNotInTrip` | {name} isn't in this trip | {name} нет в этой поездке | {name} не участвует в этой поездке | "{name} нет" needs a genitive the placeholder cannot provide. |
| `quickSplitUnfitNotInTripMore` | {count, plural, =1{{name} and 1 more aren't in this trip} other{{name} and {count} more aren't in this trip}} | {count, plural, one{{name} и ещё {count} нет в этой поездке} few{{name} и ещё {count} нет в этой поездке} many{{name} и ещё {count} нет в этой поездке} other{{name} и ещё {count} нет в этой поездке}} | {count, plural, one{{name} и ещё {count} не участвуют в этой поездке} few{{name} и ещё {count} не участвуют в этой поездке} many{{name} и ещё {count} не участвуют в этой поездке} other{{name} и ещё {count} не участвуют в этой поездке}} | Same fix as quickSplitUnfitNotInTrip. |
| `quickSplitYourPart` | your part {amount} | твоя доля {amount} | ваша доля {amount} | Formal address, as in the rest of the catalog. |
| `quickSplitsEmpty` | Quick splits you're in show up here. | Здесь появятся быстрые разделы, в которых ты есть. | Здесь появятся быстрые разделения, в которых вы участвуете. | Quick split term and formal address. |
| `quickSplitsLoadFailed` | Couldn't load quick splits. | Не удалось загрузить быстрые разделы. | Не удалось загрузить быстрые разделения. | Quick split term. |
| `quickSplitsOffline` | Quick splits need internet. | Для быстрых разделов нужен интернет. | Для быстрых разделений нужен интернет. | Quick split term. |
| ⚑ `quickSplitsTitle` | Quick splits | Быстрые разделы | Быстрые разделения | Quick split term ("раздел" = section). |
| `splitBreakdownTitle` | Split breakdown | Разбивка доли | Разбивка расхода | "Разбивка доли" (share breakdown) drifted from "split breakdown" of an expense; subtitle is "Как делится расход". |
| `workspaceWaitingForToConfirm` | Waiting for {arg1} to confirm. | Ждём подтверждения от {arg1}. | Ждём подтверждения от участника {arg1}. | Appositive noun keeps the name grammatical. |
