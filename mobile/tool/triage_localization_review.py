#!/usr/bin/env python3
"""Split review rows into engine agreement and an AI review queue. No edits.

Reads cached DeepL forward candidates (deepl/<forward>.json) and back-translations
of the current wording (full-audit/<back>.json), plus structural and glossary
warnings. A row is `agree` and kept unchanged when there is no warning and
either the DeepL candidate equals the current text (ignoring case, spacing and
punctuation) or the back-translation is close to the English source. Every
other row, and every ICU plural/select message, goes to the review queue.
"""
import argparse
import json
import re
from difflib import SequenceMatcher
from pathlib import Path

from check_localization_structure import check

ROOT = Path(__file__).resolve().parents[2]
OUTPUT = ROOT / 'output/localization-review'
CATALOGS = ROOT / 'mobile/lib/l10n'
SIMILARITY = 0.72


def normal(text):
    return re.sub(r'[\W_]+', ' ', text.lower()).strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--forward', nargs='+', required=True)
    parser.add_argument('--back', nargs='+', required=True)
    parser.add_argument('--keys-file', type=Path, required=True)
    parser.add_argument('--locales', nargs='+', required=True)
    parser.add_argument('--name', required=True)
    args = parser.parse_args()
    keys = json.loads(args.keys_file.read_text())
    english = json.loads((CATALOGS / 'app_en.arb').read_text())
    forward, back = {}, {}
    for name in args.forward:
        for row in json.loads((OUTPUT / f'deepl/{name}.json').read_text()):
            forward[(row['locale'], row['key'])] = row
    for name in args.back:
        for row in json.loads((OUTPUT / f'full-audit/{name}.json').read_text()):
            back[(row['locale'], row['key'])] = row
    _, warnings = check(args.locales, keys)
    warned = {}
    for locale, rows in warnings.items():
        for row in rows:
            warned.setdefault((locale, row['key']), []).append(row['flag'])
    result = []
    for locale in args.locales:
        catalog = json.loads((CATALOGS / f'app_{locale}.arb').read_text())
        for key in keys:
            current = catalog[key]
            f = forward.get((locale, key), {})
            b = back.get((locale, key), {})
            candidate = f.get('candidate', '')
            backtranslation = b.get('backtranslation', '') if b.get('translation') == current else ''
            similarity = round(SequenceMatcher(None, english[key].lower(),
                                               backtranslation.lower()).ratio(), 3)
            flags = warned.get((locale, key), [])
            icu = ', plural,' in english[key] or ', select,' in english[key]
            same = bool(candidate) and normal(candidate) == normal(current)
            if icu:
                verdict, why = 'review', 'ICU message'
            elif flags:
                verdict, why = 'review', ', '.join(flags)
            elif same:
                verdict, why = 'agree', 'DeepL candidate equals current'
            elif backtranslation and similarity >= SIMILARITY:
                verdict, why = 'agree', f'back-translation similarity {similarity}'
            elif not candidate or not backtranslation:
                verdict, why = 'review', 'missing engine output'
            else:
                verdict, why = 'review', f'engines disagree (back {similarity})'
            result.append({'locale': locale, 'key': key, 'source': english[key],
                           'current': current, 'candidate': candidate,
                           'backtranslation': backtranslation, 'similarity': similarity,
                           'flags': flags, 'verdict': verdict, 'why': why})
    (OUTPUT / f'triage-{args.name}.json').write_text(
        json.dumps(result, ensure_ascii=False, indent=2) + '\n')
    summary = {}
    for row in result:
        summary.setdefault(row['locale'], {'agree': 0, 'review': 0})[row['verdict']] += 1
    print(json.dumps(summary))


if __name__ == '__main__':
    main()
