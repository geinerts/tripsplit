#!/usr/bin/env python3
"""Back-translate catalogs into English for semantic comparison, without edits.

Default input is the immutable pre-audit copy in full-audit/before/. With
--current it reads the shipped catalogs in mobile/lib/l10n instead, optionally
limited by --keys-file and --locales; results go to full-audit/<name>.json.
--engine google uses Google Cloud Translation (key in the ignored
.env.google-translate.local) instead of DeepL. Default is a cost estimate;
--translate explicitly enables service requests.
"""
import argparse
import hashlib
import json
from difflib import SequenceMatcher
from pathlib import Path

from deepl_localization_review import (
    CATALOGS, Client, ROOT, TARGETS, xml_source, candidate_or_rejection, save_json,
)
import google_translate_client as google

OUTPUT = ROOT / 'output/localization-review/full-audit'
CONTEXT = (
    'These are UI messages from Splyto, a travel expense sharing app. '
    'Translate the text faithfully into English for a translation quality audit. '
    'Preserve the meaning actually expressed, including who pays or receives '
    'money, conditions, negation, permissions, sharing duration and quantities. '
    'Do not repair a meaning error by guessing the intended English original. '
    'A trip is a travel workspace; balances and settlements describe debts and '
    'payments between members, and the app does not itself transfer money.'
)


def encode(engine, text):
    return google.html_source(text) if engine == 'google' else xml_source(text)


def decode(engine, translated, original):
    if engine == 'google':
        return google.candidate_or_rejection(translated, original)
    return candidate_or_rejection(translated, original)


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--translate', action='store_true')
    parser.add_argument('--current', action='store_true',
                        help='Read mobile/lib/l10n instead of full-audit/before/.')
    parser.add_argument('--keys-file', type=Path)
    parser.add_argument('--locales', nargs='+', choices=list(TARGETS), default=list(TARGETS))
    parser.add_argument('--name', default='backtranslation')
    parser.add_argument('--engine', choices=['deepl', 'google'], default='deepl')
    parser.add_argument('--max-characters', type=int, default=250_000,
                        help='Refuse a run whose uncached source text exceeds this.')
    args = parser.parse_args()
    folder = CATALOGS if args.current else OUTPUT / 'before'
    source = json.loads((folder / 'app_en.arb').read_text())
    wanted = set(json.loads(args.keys_file.read_text())) if args.keys_file else None
    keys = [k for k in source if not k.startswith('@') and ', plural,' not in source[k]
            and ', select,' not in source[k] and (wanted is None or k in wanted)]
    cache = OUTPUT / ('back-cache' if args.engine == 'deepl' else f'back-cache-{args.engine}')
    cache.mkdir(parents=True, exist_ok=True)
    # The DeepL fingerprint stays unchanged so its existing cache keeps working.
    salt = CONTEXT if args.engine == 'deepl' else args.engine
    rows, jobs = [], []
    for locale in args.locales:
        catalog = json.loads((folder / f'app_{locale}.arb').read_text())
        pending = {}
        for key in keys:
            if key not in catalog:
                continue
            original = catalog[key]
            payload = encode(args.engine, original)
            fingerprint = hashlib.sha256(json.dumps([locale, payload, salt]).encode()).hexdigest()
            path = cache / (fingerprint + '.json')
            row = {'locale': locale, 'key': key, 'source': source[key], 'translation': original,
                   'engine': args.engine}
            rows.append(row)
            if path.exists():
                row['backtranslation'], row['rejected_reason'] = decode(
                    args.engine, json.loads(path.read_text())['xml'], original)
            else:
                pending.setdefault(fingerprint, {'path': path, 'payload': payload,
                    'original': original, 'rows': []})['rows'].append(row)
        batch = list(pending.values())
        jobs.extend((locale, batch[i:i+50]) for i in range(0, len(batch), 50))
    # Markup is excluded where the provider allows; count visible text conservatively.
    estimate = sum(len(v['original']) for _, batch in jobs for v in batch)
    print(json.dumps({'engine': args.engine, 'rows': len(rows), 'requests': len(jobs),
                      'source_characters': estimate}), flush=True)
    if not args.translate:
        return
    if estimate > args.max_characters:
        raise ValueError(f'{estimate} characters exceeds --max-characters {args.max_characters}.')
    if args.engine == 'google':
        client = google.GoogleClient(ROOT)
    else:
        client = Client()
        usage = client.request('/v2/usage')
        if estimate > usage['character_limit'] - usage['character_count']:
            raise ValueError('Insufficient DeepL quota for the back-translation audit.')
    for locale, batch in jobs:
        if args.engine == 'google':
            translations = client.translate([v['payload'] for v in batch], locale)
        else:
            result = client.request('/v2/translate', {
                'text': [v['payload'] for v in batch], 'source_lang': locale.upper(),
                'target_lang': 'EN-GB', 'context': CONTEXT,
                'tag_handling': 'xml', 'tag_handling_version': 'v2', 'ignore_tags': ['x'],
                'preserve_formatting': True,
            })
            translations = [item['text'] for item in result.get('translations', [])]
        if len(translations) != len(batch):
            raise ValueError('Unexpected response count.')
        for item, translated in zip(batch, translations):
            value, rejection = decode(args.engine, translated, item['original'])
            save_json(item['path'], {'xml': translated})
            for row in item['rows']:
                row['backtranslation'] = value
                row['rejected_reason'] = rejection
        print(f'{locale}: {len(batch)} back-translations cached.', flush=True)
    for row in rows:
        row['similarity'] = round(SequenceMatcher(
            None, row['source'].lower(), row['backtranslation'].lower()).ratio(), 3)
    save_json(OUTPUT / f'{args.name}.json', rows)
    summary = {'completed': len(rows)}
    if args.engine == 'deepl':
        summary['usage'] = client.request('/v2/usage')['character_count']
    print(json.dumps(summary), flush=True)


if __name__ == '__main__':
    try:
        main()
    except (ValueError, RuntimeError, OSError) as error:
        raise SystemExit(str(error)) from None
