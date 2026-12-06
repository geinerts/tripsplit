# Splyto app languages

The app offers English (`en`), German (`de`), Spanish (`es`), French (`fr`),
Italian (`it`), Portuguese (`pt`, intended for Portugal), Polish (`pl`),
Dutch (`nl`), Swedish (`sv`), Danish (`da`), Norwegian Bokmål (`nb`),
Finnish (`fi`), Czech (`cs`), Ukrainian (`uk`), Latvian (`lv`) and Russian (`ru`).

New installations follow the primary device language. Regional variants match
the language; legacy Norwegian `no` maps to `nb`. An unsupported primary
language falls back to English. An explicit selection is saved locally and
wins over device changes until System is selected again. Appearance is an
independent preference, with the same System / manual-override behavior.

## Editing translations

`mobile/lib/l10n/app_en.arb` is the message/placeholder schema. Edit the ARB
catalogs, then run `flutter gen-l10n` from `mobile`. Do not edit the generated
`app_localizations_*.dart` implementations. Every catalog must contain every
message and preserve the interpolation arguments. Use ICU plurals for counts,
including few/many forms where the language needs them. Preserve product names,
payment identifiers and URLs.

Push catalogs are generated from those same messages. Run
`python3 mobile/tool/export_push_locales.py` from the repository root after
changing notification strings. Deploy `api/lib/helpers/push/push_localization.php`
and the complete `api/lib/helpers/push/locales/` directory together. The new
server catalogs are not deployed by generating them. The same tool also writes the trip
report phrases to `api/lib/helpers/trip_report_locales/`. The app re-registers its
push locale when language changes even if the push token stays the same.

## Translation review status

The complete UI-catalog comparison was completed on 2 November 2026: 1,312
English source messages and 18,368 translated entries across 14 target languages.
DeepL forward comparison and back-translation covered every simple message;
ICU plurals were reviewed separately. Contextual AI revisions addressed financial
terminology, payer/recipient direction, permission scope, short labels, count
forms and date-format literals. The pass changed 10,539 translated entries.

The ledger distinguishes 1,279 individually AI-reviewed entries from 17,089
entries covered by automated engine comparison and structural checks. No entries
remain untracked or stale in this pass. This is not native-speaker certification;
engine agreement and passing tests do not guarantee linguistic accuracy.
Portuguese uses DeepL's Portugal variant plus contextual terminology corrections.
No translation service or models are bundled with the app or used at runtime.

The app has no bundled privacy policy. The only privacy policy is the English
`privacy.html` on the website (splyto.eu/privacy); the old drafts in
`mobile/assets/legal/` were removed on 2026-11-25.
Map place names
are supplied by the map provider/offline map dataset independently of the app's
message catalogs. Native OS permission descriptions have separate iOS/Android
resource localization and are not generated from ARB files.

iOS permission texts (camera, photos, location, media picker) are English in
`mobile/ios/Runner/Info.plist` and translated in `mobile/ios/Runner/<lang>.lproj/InfoPlist.strings`
for the 14 app languages that are also iOS system languages. Latvian has no file on purpose
(owner decision, 2 December 2026): iOS is not offered in Latvian, so Latvian users see the
English texts. When a permission text changes in `Info.plist`, update every `InfoPlist.strings`.
New `.lproj` files must be added to the `InfoPlist.strings` variant group in the Xcode project,
or they are not copied into the app.

Russian was added on 7 November 2026 and translated by AI in one pass, with currency
names written by hand rather than generated from CLDR.

On 2 December 2026 the rows that had never been reviewed were reviewed: all of
Russian and the 397 messages added since 2 November, in every language (7,317
rows, 260 changed). Every row received a contextual AI review and structural
checks. The DeepL Free account's lifetime quota of 1,000,000 characters is used
up (HTTP 456), so on 3 December the simple rows were back-translated with Google
Cloud Translation instead, which found 4 more errors. On 3 December the owner
chose the informal "you" for German (*du*), Czech (*ty*) and Portuguese (*tu*);
673 rows were rewritten and back-translated. French, Russian and Ukrainian use
the formal form (37 informal Ukrainian rows were aligned). New strings must
follow these forms. The ledger again
has no pending or stale rows. See
[the December review](localization-review/new-strings-review-2026-12-02.md) for
the risks, the native-speaker questions and the follow-ups.

On 3 December 2026, 383 message keys that no app, API or tool code used were
removed from every catalog (1,759 → 1,376 messages per language). They were
left over from removed or redesigned screens. Their ledger records were removed
too; Git history keeps them. Before adding a message, check that the code uses
it; `check_localization_structure.py` does not detect unused keys.

On 3 December 2026 the main screens were rendered in German, Finnish, Dutch and
Polish at 100%, 130% and 200% text size (see
[the long-language check](localization-review/long-languages-check-2026-12-03.md)).
Bottom bar labels no longer break inside a word, the Quick Start logo gives way to
a long Skip label, the Spanish Home tab is "Inicio", and the empty Friends text no
longer offers search by name or email.

On 6 December 2026 the random picker was removed from the app, together with its 13
messages (`workspaceRandomPicker`, `pickMembersGenerateTurn`, `generateTurnAction`,
`recentPicksTitle`, `noPicksYet`, `createdByLine`, `membersLabel`, `selectedLabel`,
`selectAtLeastTwoMembers`, `tripClosedRandomDisabled`, `pickedUser`,
`pickedCycleCompleted`, `randomCycleDrawLeft`) in every catalog, and their ledger records.

On 6 December 2026 the sign-in screens got 13 new messages (server error texts,
password rules, the terms line and Help links, show/hide password) and a local
example for `fullNameHint` in each language. They were written by AI in the
agreed address forms and passed the structural check, but they are not in the
review ledger yet: include them in the next review of new strings.

## Traceable AI review

See [the review workflow](localization-review/README.md),
[the full audit](localization-review/full-audit-2026-11-02.md), and the generated
`output/localization-review/index.md`. The ledger records exact source/final
wording, review method and history. The report marks checks stale if either text
changes. API credentials remain in ignored local configuration. Comparison tools
cache candidates and do not edit catalogs automatically.
