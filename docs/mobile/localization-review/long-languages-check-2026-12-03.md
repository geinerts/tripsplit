# Long-language screen check, 3 December 2026

German, Finnish, Dutch and Polish have the longest words among the app languages.
This check looked for text that is cut off, overflows or breaks inside a word.

## What was checked

- The main tabs (Home, Statistics, Friends, Profile, including the scrolled parts of
  Statistics and Profile) rendered with test data at 375 pt width, text size 100% and
  130%, in English and the four languages. The screenshots were looked at by eye.
- The existing screen tests that loop over languages (trip workspace, expense forms,
  settling, Quick Start, notifications, trips, budget, payment details, travel map,
  trip reports, premium) were run once with de, fi, nl and pl instead of lv and es,
  most at 320 pt width and 200% text size. Not committed; the tests keep their
  usual languages.

This is a widget-test render with the bundled Inter font, not a device check. iOS and
Android system fonts and the real keyboard were not part of it.

## Found and fixed

| Where | Problem | Fix |
| --- | --- | --- |
| Bottom bar | Labels broke inside a word: "Statistieke / n" (nl, even at 100%), "Startseit / e", "Ausgabe / n", "Statysty / ki" at 130% | Each word gets its own line and a word wider than the tab shrinks to fit (`_NavLabel` in `app_bottom_nav_bar.dart`); regression test in `app_bottom_nav_bar_test.dart` |
| Quick Start | German at 320 pt / 200%: logo and "Überspringen" overflowed by 24 pt | The logo shrinks instead of pushing Skip off the screen |
| Friends, empty state (all 16 languages) | "Find a friend by name or email, or use a QR code" – user search was removed on 19 November 2026 | New English source "Add friends with a QR code or by sharing your friend link." and translations; ledger records added |
| Spanish Home tab | "Hogar" means household; the catalog already calls this tab "Inicio" elsewhere | "Inicio" |

## Looked at and left as is

- "Mein QR- / Code", "Skannaa QR- / koodi": the line breaks at the hyphen, which is
  correct in those languages.
- The Polish empty Friends button sits partly under the QR panel at 130%; the page
  scrolls, and the panel offers the same actions.
- German "Zahlungsaufforderung" appears twice in the secondary menu (label and
  title); the swapped test failed only because its text finder expects one match.
