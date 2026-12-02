#!/usr/bin/env python3
"""Structural checks for the ARB catalogs. No service calls, no catalog edits.

Errors (exit status 1):
  MISSING / EXTRA      message keys differ from app_en.arb
  ARGUMENTS            placeholder names differ from English
  ICU_SYNTAX           unbalanced braces or an unparsable plural/select
  PLURAL_FORMS         a plural lacks a category the language needs
                       (zero for lv; few and many for pl, cs, uk, ru)
  PLURAL_OTHER         a plural or select lacks its required `other` branch

Warnings (reported, never fail the run):
  SAME_AS_ENGLISH      identical to English and not on the allowlist below
  LONG_LABEL           a short label/button (<= 30 chars English, no sentence
                       punctuation) whose translation is over 1.6x as long
  GLOSSARY:<term>      English uses a fixed term but the translation contains
                       none of the accepted forms in glossary.json

Usage:
  python3 mobile/tool/check_localization_structure.py [--keys-file FILE]
      [--locales lv ru ...] [--json OUT] [--markdown OUT]
"""
import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CATALOGS = ROOT / 'mobile/lib/l10n'
GLOSSARY = ROOT / 'docs/mobile/localization-review/glossary.json'
LOCALES = ['de', 'es', 'fr', 'it', 'pt', 'pl', 'nl', 'sv', 'da', 'nb', 'fi',
           'cs', 'uk', 'lv', 'ru']
# CLDR cardinal categories the catalog must spell out for integer counts.
# `other` is always required. Czech `many` covers fractions only, but Flutter
# selects it only for non-integers; integer counts never reach it.
REQUIRED_PLURALS = {'lv': {'zero', 'one'}, 'pl': {'one', 'few', 'many'},
                    'cs': {'one', 'few'}, 'uk': {'one', 'few', 'many'},
                    'ru': {'one', 'few', 'many'}}
DEFAULT_PLURALS = {'one'}
LABEL_MAX = 30
LENGTH_RATIO = 1.6
# Values that are correctly identical to English in some languages.
SAME_AS_ENGLISH_OK = re.compile(
    r'^(?:\{\w+\}|[\W\d_]*|Splyto|Splyto Premium|Google|Apple|Mapbox|Revolut|'
    r'PayPal|IBAN|SWIFT|BIC|PDF|CSV|QR|OK|AI|Email|E-mail|Premium|Solo|Status|'
    r'Info|Online|Offline|Hotel|Taxi|Bar|Camping|Parking|Ski|Spa|Sport|Golf|'
    r'Tennis|Casino|Festival|Museum|Zoo|Pizza|Snacks|Fitness|Wellness|Shopping|'
    r'Burger|Sushi|Kebab|Tapas|Bowling|Karaoke|Minigolf|Paintball|Club|'
    r'Lounge|Bistro|Café|Pub|Motel|Hostel|Resort|Airbnb|Uber|Bolt|Lyft|Visa|'
    r'Mastercard|Wise|Monzo|N26|Twint|Swish|Vipps|MobilePay|BLIK|Bizum|MB WAY|'
    r'Satispay|Tikkie|iDEAL|Lydia|Paylib|Venmo|Zelle|Cash App)$')


def arguments(text):
    # A placeholder is {name}; plural branches like =1{trip} hold plain text.
    return set(re.findall(r'(?<![=\w])\{(\w+)(?:\}|,)', text))


def parse_icu(text):
    """Return [(argument, kind, branch-selectors)] for plural/select blocks."""
    blocks = []

    def parse(start, depth):
        i = start
        while i < len(text):
            char = text[i]
            if char == '{':
                match = re.match(r'\{\s*(\w+)\s*,\s*(plural|select)\s*,', text[i:])
                if match:
                    i = parse_branches(i + match.end(), match[1], match[2], depth + 1)
                    continue
                close = text.find('}', i)
                if close < 0 or not re.fullmatch(r'\{\w+\}', text[i:close + 1]):
                    raise ValueError(f'unexpected brace at {i}')
                i = close + 1
                continue
            if char == '}':
                if depth == 0:
                    raise ValueError(f'unbalanced closing brace at {i}')
                return i
            i += 1
        if depth:
            raise ValueError('unterminated block')
        return i

    def parse_branches(i, name, kind, depth):
        selectors = []
        while True:
            match = re.match(r'\s*(?:offset:\d+\s*)?(=\d+|\w+)\s*\{', text[i:])
            if not match:
                end = re.match(r'\s*\}', text[i:])
                if not end:
                    raise ValueError(f'bad {kind} branch for {name}')
                blocks.append((name, kind, selectors))
                return i + end.end()
            selectors.append(match[1])
            i = parse(i + match.end(), depth) + 1

    parse(0, 0)
    return blocks


def load(locale):
    return json.loads((CATALOGS / f'app_{locale}.arb').read_text())


def glossary_flags(locale, source, translation, glossary):
    found = []
    # `{trip}` is a trip name, not the word; ignore placeholders on both sides.
    source = re.sub(r'\{\w+\}', '', source)
    translation = re.sub(r'\{\w+\}', '', translation)
    for term in glossary.get('terms', []):
        if not re.search(term['english'], source, re.I):
            continue
        forms = term['accepted'].get(locale)
        if forms and not re.search(forms, translation, re.I):
            found.append('GLOSSARY:' + term['id'])
    return found


def check(locales, keys=None):
    english = load('en')
    english_keys = [k for k in english if not k.startswith('@')]
    scoped = set(keys) if keys else set(english_keys)
    glossary = json.loads(GLOSSARY.read_text()) if GLOSSARY.exists() else {}
    errors, warnings = defaultdict(list), defaultdict(list)
    for key in english_keys:
        try:
            parse_icu(english[key])
        except ValueError as error:
            errors['en'].append({'key': key, 'flag': 'ICU_SYNTAX', 'detail': str(error)})
    for locale in locales:
        catalog = load(locale)
        catalog_keys = {k for k in catalog if not k.startswith('@')}
        for key in sorted(set(english_keys) - catalog_keys):
            errors[locale].append({'key': key, 'flag': 'MISSING'})
        for key in sorted(catalog_keys - set(english_keys)):
            errors[locale].append({'key': key, 'flag': 'EXTRA'})
        for key in english_keys:
            if key not in catalog:
                continue
            source, text = english[key], catalog[key]
            if arguments(source) != arguments(text):
                errors[locale].append({'key': key, 'flag': 'ARGUMENTS',
                                       'detail': f'{sorted(arguments(source))} vs {sorted(arguments(text))}'})
            try:
                blocks = parse_icu(text)
            except ValueError as error:
                errors[locale].append({'key': key, 'flag': 'ICU_SYNTAX', 'detail': str(error)})
                blocks = []
            for name, kind, selectors in blocks:
                if 'other' not in selectors:
                    errors[locale].append({'key': key, 'flag': 'PLURAL_OTHER', 'detail': name})
                if kind == 'plural':
                    needed = REQUIRED_PLURALS.get(locale, DEFAULT_PLURALS)
                    # `=1` stands in for `one` only where one means exactly 1.
                    present = set(selectors)
                    if '=1' in present and locale not in ('lv', 'pl', 'cs', 'uk', 'ru'):
                        present.add('one')
                    if '=0' in present and locale == 'lv':
                        present.add('zero')
                    missing = needed - present
                    if missing:
                        errors[locale].append({'key': key, 'flag': 'PLURAL_FORMS',
                                               'detail': f'{name}: missing {sorted(missing)}'})
            if key not in scoped:
                continue
            if text == source and not SAME_AS_ENGLISH_OK.match(source.strip()):
                warnings[locale].append({'key': key, 'flag': 'SAME_AS_ENGLISH', 'detail': source})
            label = (len(source) <= LABEL_MAX and '{' not in source
                     and not re.search(r'[.!?:]\s*$', source))
            if label and len(text) > len(source) * LENGTH_RATIO and len(text) - len(source) > 4:
                warnings[locale].append({'key': key, 'flag': 'LONG_LABEL',
                                         'detail': f'{len(source)} -> {len(text)}: {text}'})
            for flag in glossary_flags(locale, source, text, glossary):
                warnings[locale].append({'key': key, 'flag': flag, 'detail': text})
    return errors, warnings


def markdown(errors, warnings, locales):
    lines = ['# Localization structural check', '',
             'Errors fail the check. Warnings are prompts to inspect, not confirmed defects.', '',
             '| Locale | Errors | Same as English | Long labels | Glossary |',
             '| --- | ---: | ---: | ---: | ---: |']
    for locale in locales:
        rows = warnings.get(locale, [])
        count = lambda prefix: sum(r['flag'].startswith(prefix) for r in rows)
        lines.append(f"| {locale} | {len(errors.get(locale, []))} | {count('SAME_AS_ENGLISH')} | "
                     f"{count('LONG_LABEL')} | {count('GLOSSARY')} |")
    for title, data in (('Errors', errors), ('Warnings', warnings)):
        lines += ['', f'## {title}', '']
        for locale in ['en'] + locales:
            for row in data.get(locale, []):
                detail = str(row.get('detail', '')).replace('|', '\\|').replace('\n', ' ')
                lines.append(f"- `{locale}:{row['key']}` {row['flag']} {detail}")
    return '\n'.join(lines) + '\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--locales', nargs='+', choices=LOCALES, default=LOCALES)
    parser.add_argument('--keys-file', type=Path,
                        help='JSON list of keys that get warnings; errors always cover every key.')
    parser.add_argument('--json', type=Path)
    parser.add_argument('--markdown', type=Path)
    args = parser.parse_args()
    keys = json.loads(args.keys_file.read_text()) if args.keys_file else None
    errors, warnings = check(args.locales, keys)
    if args.json:
        args.json.write_text(json.dumps({'errors': errors, 'warnings': warnings},
                                        ensure_ascii=False, indent=2) + '\n')
    if args.markdown:
        args.markdown.write_text(markdown(errors, warnings, args.locales))
    summary = {'errors': sum(map(len, errors.values())),
               'warnings': sum(map(len, warnings.values()))}
    for locale in ['en'] + args.locales:
        for row in errors.get(locale, []):
            print(f"ERROR {locale}:{row['key']} {row['flag']} {row.get('detail', '')}")
    print(json.dumps(summary))
    return 1 if summary['errors'] else 0


if __name__ == '__main__':
    sys.exit(main())
