# Review of unreviewed translations, 2 December 2026

This pass covers only translations that had never been reviewed:

- the 397 messages added to `app_en.arb` since the 2 November 2026 audit, in all
  14 earlier target languages (5,558 rows);
- all of Russian (1,759 rows), which was added on 7 November 2026 without review.

Total: 7,317 ledger records. Earlier reviewed rows were not redone.
Every changed row, with its reason, is listed in
[new-strings-review-2026-12-02-changes.md](new-strings-review-2026-12-02-changes.md).

## Risks and limits (read first)

- **DeepL quota is used up.** The DeepL Free account has a *lifetime* limit of
  1,000,000 characters, not a monthly one; the account page shows 989,683 used.
  The `/v2/usage` endpoint reported `character_count` 10,317, which is the
  remaining amount, not the amount used. After the first de/es requests, every
  request returned HTTP 456 ("quota exceeded"). The quota will not reset. As a
  result:
  - DeepL forward candidates exist only for German (388 simple messages) and
    Spanish (205), from requests that succeeded before the block;
  - every row in scope was read by a contextual AI review;
  - on 3 December the **back-translation was run with Google Cloud Translation**
    instead (7,174 simple rows, about 188,000 characters, within the free
    allowance). It found 4 more meaning errors (see Results).
  The ledger records only the checks that actually ran (`extra_checks` lists the
  593 de/es rows with a DeepL comparison; the Google check is on every
  back-translated row). The 143 ICU plural rows were checked separately: each
  plural form was rendered with a sample number and back-translated (380 forms,
  no errors found).
- **This is not native-speaker proofreading.** `ai_reviewed` means a contextual
  AI read-through against the English source and the screen usage.
- **Address form.** On 3 December the owner chose the informal "you" for
  German (*du*), Portuguese (*tu*) and Czech (*ty*); 673 rows in those three
  whole catalogs were rewritten (see "Address form" below). French stays *vous*
  and Russian *вы*; the owner then chose the formal *ви* for Ukrainian, and its
  37 informal rows were aligned. Czech past tense is gendered in
  the 2nd person singular, so a few rows now use the catalog's existing "(a)"
  style (for example "Zaplatil(a) jsi"); most were rephrased to avoid it.
- **Names after prepositions.** Slavic languages and Latvian cannot decline a
  name inserted at run time. Where a name or trip name follows a preposition,
  an appositive noun now carries the case (for example lv "Maksā dalībniekam
  {name}", ru "с участником {arg1}", pl "do podróży {trip}"). Strings outside
  this pass still have the problem.
- `export_push_locales.py` would delete `your_personal` from the trip report
  catalogs, because no ARB key feeds it, yet `helper_trip_report_render.php`
  uses it. The key was kept by hand in this pass; the exporter needs a fix (see
  follow-ups).

## Method

1. **Structural checks.** `mobile/tool/check_localization_structure.py` (new)
   checks for missing keys, placeholders, ICU syntax and the plural categories
   each language needs (lv zero/one/other; pl, uk and ru one/few/many/other; cs
   one/few/other). It also warns on values identical to English, labels longer
   than 1.6× English, and glossary breaks. Result after the pass:
   **0 errors**, 2,267 warnings across the whole catalog. The warnings are
   prompts to inspect, not defects.
2. **Glossary.** `docs/mobile/localization-review/glossary.json` (new) holds the
   Splyto terms (trip, expense, settle, balance, owe, receipt, quick split, item,
   share) with the preferred and accepted form per language. The DeepL tool sends
   it as one multilingual v3 glossary, because the DeepL Free plan allows only
   one glossary per account.
3. **DeepL forward translation** for the rows it could reach (de, part of es),
   compared with the current wording.
4. **Contextual AI review** of every row in scope, reading the English source,
   the `@key` description and the code where the string is used. Strings where
   the current wording was already correct were kept: no rewrites for style alone.
5. **Google back-translation (3 December).** `backtranslate_localization_review.py
   --engine google` back-translated the current wording into English. A screen
   flagged 597 rows where negation, pay/receive/owe, delete, numbers or overall
   similarity differed from the English source; each was read in context.
   Most differences were engine wording (for example "Receipt" → "Check"), not
   errors.
6. **Plural forms (3 December).** `backtranslate_plural_forms.py` (new) renders
   every plural form of the 17 ICU keys with a sample number for its CLDR
   category (lv zero=10, one=1, few=3, many=5, other=2 or 1.5) and back-translates
   it with Google. All 380 forms were read for meaning and number agreement; none
   needed a change (it "rimasti" counts units of an item; cs "Uvidí" is shown
   before sharing starts).
7. **Address form (3 December).** The formal rows in de, cs and pt were found
   with per-language patterns (*Sie/Ihr*; *vy/váš*, verbs ending in *-te*,
   *jste/byste*; *você/seu/sua*, formal imperatives such as *Toque/Introduza*),
   rewritten by hand, back-translated with Google (673 rows, about 35,000
   characters) and screened as in step 5. After the change the same patterns
   find no 2nd-person formal rows; the remaining matches are 3rd person ("it",
   "they", "the trip is").
8. **Applying.** `mobile/tool/apply_localization_review.py` (new) applies one
   decision file. It rewrites only the changed value lines in the ARB files,
   writes one ledger record per row in scope, keeps the earlier record under
   `previous_reviews`, and adds `@key` descriptions to `app_en.arb`.

Seven ambiguous English strings got an `@key` description: `quickSplitFromAction`,
`quickSplitFromTitle`, `expenseSplitAmountFirst`, `expenseReceiptChip`,
`accountDeleteSending`, `expenseTypeNoneFood`, `yourShare`.

## Results

260 translations changed (256 on 2 December, 4 after the Google back-translation); 7,057 were read and kept. After the pass, the generated
report shows 0 pending and 0 stale rows in every language.

| Language | Changed | Main reasons |
| --- | ---: | --- |
| Russian | 61 | "Последние выборы" (= recent elections) → "Последние жеребьёвки"; "Быстрый раздел" meant "quick section" → "быстрое разделение"; *ты* → *вы*; appositive nouns after prepositions; present tense in notifications; "геопозиция"; "Соло" badge |
| French | 43 | 33 *tu* → *vous* alignments; receipt "ticket" → "reçu" (7); step "Prêts" (= loans) → "Tous prêts" |
| Latvian | 21 | brauciens → ceļojums; "tripā"/"Tripa" removed; tēriņi → izdevumi; quick split term; "lietotne"; case after prepositions ("Maksā dalībniekam {name}"); "Sveiki" |
| Finnish | 17 | "meno" → "kulu" (3); "rivi" → "tuote" (6); settled trip wording; "Eniten yhteisiä matkoja" |
| Ukrainian | 18 | chip "Запросити" (= invite) → "Запит"; quick split term "поділ"; "винити" (= blame) fixed; appositive nouns; "не бере участі"; present tense "згадує"; gender-neutral reasons; "(-ла)" consistency |
| Portuguese | 16 | receipt "talão" → "recibo" (4); "itens" → "artigos" (6); progress form for "Sending…"; gender agreement |
| Czech | 15 | trailing period removed from "Tvůj podíl"; "na tomto výletě"; "přítel" (can mean boyfriend) → "mezi přátele"; "zmínil(a)"; gender-neutral reasons |
| German | 12 | "Posten" → "Positionen" to match the item editor; quick split was left in English; "nicht Teil dieser Reise" |
| Swedish | 12 | "rad/post" → "artikel" (7); "Skickar"; "uppgjord" for a settled trip |
| Danish | 8 | typo "deleinger"; "post" → "vare"; "Sender" |
| Spanish | 9 | "Entre otros" (= among others) → "Entre los demás"; receipt "ticket" → "recibo" (4); quick split term; "Tu parte" |
| Italian | 8 | "articolo" → "voce" (4); "menzioni che ti riguardano"; quick split term |
| Norwegian | 7 | "post" → "vare"; "Sender"; "skatt eller tips" |
| Polish | 7 | "do podróży {trip}" and similar appositives; gender-neutral reasons; quick split term |
| Dutch | 6 | "joinen" anglicism; "Gewoon een activiteit"; "Ik stop om een andere reden" |

In every language, `quickSplitFromAction` and `quickSplitFromTitle` had been
left in English ("Quick split") and now use the glossary term, and
`expenseSplitAmountFirst` names the real option label (`expenseItemsLabel`).

## Address form (3 December)

| Language | Rows rewritten | Notes |
| --- | ---: | --- |
| Czech | 302 | buttons and titles use the infinitive ("Zkusit znovu", "Vybrat datum"), as the catalog's other buttons do; group strings stay plural ("Najděte se navzájem", "oba připojíte"); email greeting "Dobrý den" → "Ahoj" |
| Portuguese | 234 | pt-PT *tu* forms (*Toca*, *Introduz*, *Tenta*); buttons in the infinitive |
| German | 137 | lowercase *du/dein*; buttons in the infinitive ("Erneut versuchen") |
| Ukrainian | 37 | informal *ти* rows aligned to the formal *ви* of the rest of the catalog |

Every rewritten row is listed in
[address-form-2026-12-03-changes.md](address-form-2026-12-03-changes.md).

The trip report key `your_personal`, which no ARB key feeds, was changed by
hand in `trip_report_locales/cs.json` ("Tvoje osobní výdaje"); de and pt were
already informal there.

Meaning errors fixed in the same rows:

- de `workspaceYouAreCurrentlySettledInThisTrip` "angemeldet" (= registered),
  `friendsPlaceFriendQrInsideFrame` "einfügen" (= paste),
  `workspaceSearchLoadedHint` "hochgeladene" (= uploaded), `quickStartSubtitle`
  "Spesen" (= business expenses), `youShouldReceive` word order;
- cs `workspaceYouAreCurrentlySettledInThisTrip` "zařazeni" (= assigned),
  `travelMapSaved` "Navštivte uložené" (an order: "visit the saved ones"),
  `notificationPaymentReminderBody` "v položce" (= in the item),
  `authIntroSettleFast` / `quickStartSettleTitle` (*vyrovnat se* also reads as
  "cope"), `memberSettlePaysYou` (*platí* also means "applies"),
  `profileLeaveStoreRating` (= rating of the shop);
- uk `copyAction`: the Copy button said "Зареєструватися" (= Sign up);
  `liveUntil` "Поділитися до" read as a button; `workspaceBalanceOwe`
  "винен" was masculine only;
- pt `workspaceYouShouldPay` "pagar a {arg1}" (= pay to the amount),
  `youShouldPay` stray full stop, `workspaceYouAreCurrentlySettledInThisTrip`
  "inscrito" (= registered), `analyticsLargestShares` "As minhas" (= my),
  `shellTripAlreadyInListOpened` "Abrimos-a".

## Native-speaker questions: owner decisions (3 December)

The 14 rows that were marked `native_check` were decided by the owner on
3 December. The flag is cleared in the ledger, and the 7 changed rows were
back-translated with Google.

| Locale | Key | Before | Now |
| --- | --- | --- | --- |
| lv | `memberSettlePaysName` | Maksā dalībniekam {name} | **Jāmaksā: {name}** |
| lv | `memberSettleReceivesFromName` | Saņem no dalībnieka {name} | **Saņem no: {name}** |
| lv | `memberStillToSettle` | Vēl jānokārto | **Vēl jānorēķinās** |
| fr | `expenseTypeNoneFood` | Repas simple | **Repas sans précision** |
| it | `tripReportYourSettlements` | I tuoi saldi | **I tuoi pagamenti di saldo** |
| pl | `tripReportYouPaid` | Zapłacono przez Ciebie | **Zapłaciłeś(-aś)** |
| fi | `tripReportYourSettlements` | Sinun tilityksesi | **Maksujen selvitys** |
| fr | `settleStepReady` | Tous prêts | kept |
| it | `expenseReceiptChip` | Scontrino | kept (glossary term) |
| ru | `homeSolo` | Соло | kept |
| ru | `quickSplitLabel`, `quickSplitsTitle`, `notificationQuickSplitAddedTitle` | Быстрое разделение / Быстрые разделения | kept |
| ru | `paymentShareDetailsConsent` | … с участником {arg1} | kept |

The owner is not a native speaker of fr, it, pl, fi or ru; these decisions
follow the proposals in this report, not a native read.

## Values identical to English

Most identical values are correct: URLs, examples, brand and payment-service
names (PayPal.me, Revolut, Wise, IBAN, BIC/SWIFT), "EUR", and real cognates
(de/da/sv "Budget", "Transport", "Status", "Admin", "System"; nl "Items",
"Later"; es "Personal"; fr "Date", "Description", "Participants", "Notifications").

Real ones still in English (all outside this pass's scope, so left unchanged):

- `friendsMyFriendQrTitle` "My Friend QR": cs da de fi fr it nb nl pl pt sv uk
- `splitLabelValue` "Split: {value}": cs da de fi it nb nl sv uk
- `splitLabel` "Split": da nb sv
- sv `statusSent` "Sent", sv `tripBudgetSpent` "Spent"
- fi `tripsTo` "To", fi `workspaceHolder` "Holder", fi `fromToLine` "{from} to {to}"
- `profileEditSortCode` "Sort code": lv ru (a UK bank term; may be intentional)

The report generator also flags `yearSummary*Label` for ARGUMENTS in every
language. This is a false positive: the plural label intentionally does not show
`{count}`, the same as in English.

## Follow-ups (not done in this pass)

1. If wanted, add Google forward candidates for the 12 languages DeepL did not
   reach. The Google key is in the ignored `.env.google-translate.local`;
   the Google Cloud project is on a free trial (no upgrade).
2. iOS permission texts and emails were outside this pass and may still use
   the old address form in de, pt, cs and uk.
3. Pick one word per concept where the catalog mixes two: pl wycieczka/podróż,
   da/nb tur/rejse, cs výlet/cesta, uk поїздка/подорож, it scontrino/ricevuta,
   fi ystävä/kaveri, fr "l'app"/"l'appli"; pl capitalisation of Ty/ty.
4. Translate the real same-as-English strings listed above.
5. Fix names after prepositions in the rest of the catalog (Slavic languages,
   Latvian).
6. English `expenseSplitAmountFirst` says "By item" but the option is labelled
   "Items"; align the English source.
7. `export_push_locales.py`: add `your_personal` to `REPORT_KEYS` (with an ARB
   key) or stop the exporter from deleting keys it does not own.
8. `workspaceExpense` and fi `analyticsTrips` use a singular where a plural
   reads better in several languages.
9. Unused keys with wrong translations: `workspaceYouAreCurrentlySettledInThisTrip`
   reads as "registered for this trip" in fr, it, pl, nl, sv, da, nb, fi and uk,
   and `youShouldPay` has a stray full stop in several languages. **Done:** these
   and 381 other keys that no code uses were removed; see
   [unused-keys-removed-2026-12-03.md](unused-keys-removed-2026-12-03.md).

## Verification

- `check_localization_structure.py`: 0 errors.
- `build_localization_review.py`: 0 pending, 0 stale in all 15 tables.
- `flutter gen-l10n` (Flutter 3.50.1): regenerated.
- `export_push_locales.py`: regenerated; push catalogs changed for cs, fi, fr, ru
  and uk, trip report catalog for lv; on 3 December push catalogs for cs, de and
  pt and the trip report catalog for cs, and after the owner decisions the trip report
  catalogs for fi, it and pl, and the uk push catalog (`your_personal` restored
  by hand each time).
  **Not deployed.**
- `flutter analyze --no-pub` (3.50.1): 0 errors, 0 warnings; 153 info notices,
  all existing deprecations (for example `GlobalMaterialLocalizations` →
  `material_ui`, postponed).
- `flutter test --no-pub` (3.50.1): all 1,164 tests passed.
- No integration tests were run. No deployment, release or server change was made.
