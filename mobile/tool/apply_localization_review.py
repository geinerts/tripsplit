#!/usr/bin/env python3
"""Apply a reviewed decision file to the ARB catalogs and record it in the ledger.

The plan file (JSON) has:
  "date", "scope_keys": {locale: [keys]},
  "decisions": {"<locale>:<key>": {"translation": str, "reason": str,
                                   "native_check": bool (optional)}},
  "kept": {"status": str, "method": str, "note": str}
      record for scope rows without a decision,
  "base_checks": [str]
      checks every scope row received,
  "extra_checks": {"<locale>:<key>": [str]}
      per-row extra checks, e.g. a DeepL comparison that actually ran,
  "descriptions": {key: "@key description for app_en.arb"}

Every scope row gets a ledger record for its final wording:
  decision     -> ai_reviewed (contextual_ai_revision if the text changed,
                  contextual_ai_review if kept)
  no decision  -> the "kept" record
Records list only the checks the plan names, so the ledger never claims an
engine check that did not run. A previous record for the same entry is kept
under previous_reviews. Only the value string of a changed key is rewritten,
so the file layout is kept. Default is a dry run; --write edits the catalogs
and the ledger.
"""
import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CATALOGS = ROOT / 'mobile/lib/l10n'
LEDGER = ROOT / 'docs/mobile/localization-review/reviews.json'


def replace_value(text, key, value):
    pattern = re.compile(r'^(\s*"' + re.escape(key) + r'"\s*:\s*)"(?:[^"\\]|\\.)*"', re.M)
    encoded = json.dumps(value, ensure_ascii=False)
    result, count = pattern.subn(lambda m: m[1] + encoded, text)
    if count != 1:
        raise ValueError(f'{key}: expected one value line, found {count}')
    return result


def insert_description(text, key, description):
    """Add or replace "@key": {"description": ...} right after the message."""
    meta = '@' + key
    data = json.loads(text)
    if meta in data:
        data[meta]['description'] = description
        block = json.dumps(data[meta], ensure_ascii=False, indent=2).replace('\n', '\n  ')
        pattern = re.compile(r'^(  "' + re.escape(meta) + r'"\s*:\s*)\{.*?^  \}', re.M | re.S)
        result, count = pattern.subn(lambda m: m[1] + block, text)
        if count != 1:
            raise ValueError(f'{meta}: could not rewrite metadata block')
        return result
    line = re.compile(r'^(  "' + re.escape(key) + r'"\s*:\s*"(?:[^"\\]|\\.)*")(,?)$', re.M)
    entry = (f'\n  "{meta}": {{\n    "description": '
             f'{json.dumps(description, ensure_ascii=False)}\n  }}')
    result, count = line.subn(lambda m: m[1] + ',' + entry + m[2], text)
    if count != 1:
        raise ValueError(f'{key}: could not add description')
    return result


def build_record(plan, locale, key, source, before, final, decision):
    checks = plan['base_checks'] + plan.get('extra_checks', {}).get(f'{locale}:{key}', [])
    record = {'locale': locale, 'key': key, 'source': source, 'before': before,
              'translation': final, 'date': plan['date'], 'checks': checks}
    if decision:
        record['status'] = 'ai_reviewed'
        record['method'] = ('contextual_ai_revision' if final != before
                            else 'contextual_ai_review')
        record['note'] = decision['reason']
        if decision.get('native_check'):
            record['native_check'] = True
    else:
        kept = plan['kept']
        record['status'] = kept['status']
        record['method'] = kept['method']
        record['note'] = kept['note']
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('plan', type=Path)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text())
    english = json.loads((CATALOGS / 'app_en.arb').read_text())
    ledger = json.loads(LEDGER.read_text())
    scope = {locale: set(keys) for locale, keys in plan['scope_keys'].items()}
    unknown = [entry for entry in plan['decisions']
               if entry.split(':', 1)[1] not in scope.get(entry.split(':', 1)[0], set())]
    if unknown:
        raise ValueError(f'decisions outside scope_keys: {unknown}')
    changed = {}
    texts = {}
    records = {}
    for locale, keys in plan['scope_keys'].items():
        path = CATALOGS / f'app_{locale}.arb'
        texts[locale] = path.read_text()
        catalog = json.loads(texts[locale])
        for key in keys:
            decision = plan['decisions'].get(f'{locale}:{key}')
            before = catalog[key]
            final = decision['translation'] if decision else before
            if final != before:
                texts[locale] = replace_value(texts[locale], key, final)
                changed[f'{locale}:{key}'] = (before, final)
            record = build_record(plan, locale, key, english[key], before, final, decision)
            previous = ledger.get(f'{locale}:{key}')
            if previous:
                history = previous.pop('previous_reviews', [])
                record['previous_reviews'] = history + [previous]
            records[f'{locale}:{key}'] = record
    english_text = (CATALOGS / 'app_en.arb').read_text()
    for key, description in plan.get('descriptions', {}).items():
        english_text = insert_description(english_text, key, description)
    for locale, text in texts.items():
        json.loads(text)  # Refuse to write invalid JSON.
    json.loads(english_text)
    print(json.dumps({'records': len(records), 'changed': len(changed),
                      'descriptions': len(plan.get('descriptions', {}))}))
    if not args.write:
        return
    for locale, text in texts.items():
        (CATALOGS / f'app_{locale}.arb').write_text(text)
    (CATALOGS / 'app_en.arb').write_text(english_text)
    ledger.update(records)
    LEDGER.write_text(json.dumps(ledger, ensure_ascii=False, indent=2) + '\n')


if __name__ == '__main__':
    main()
