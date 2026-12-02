#!/usr/bin/env python3
"""Back-translate each ICU plural form, rendered with a sample number per category.

Neither back-translation tool can send ICU messages, so this renders every
plural form of the chosen keys with a sample number for its CLDR category
(lv zero=10; one=1; few=3; many=5; other=2, or 1.5 where integers never reach
"other") and back-translates the rendered text with Google Cloud Translation.
Read the .txt output for meaning and number agreement. Default is an estimate;
--translate sends the requests. Output: output/localization-review/full-audit/<name>.*
"""
import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import google_translate_client as google  # noqa: E402

CATALOGS = ROOT / 'mobile/lib/l10n'
OUTPUT = ROOT / 'output/localization-review/full-audit'

SAMPLE = {'zero': 10, 'one': 1, '=1': 1, 'two': 2, 'few': 3, 'many': 5, 'other': None}
# Integer sample for "other" per locale (ru/uk/pl integers never reach "other").
OTHER = {'ru': '1.5', 'uk': '1.5', 'pl': '1.5', 'lv': 2, 'cs': '1.5'}
CS_OTHER = 5  # cs: 5+ are "other"


def blocks(text):
    """Yield (start, end, var, {selector: body}) for top-level plural blocks."""
    i = 0
    while True:
        m = re.compile(r'\{(\w+),\s*plural,').search(text, i)
        if not m:
            return
        depth, j = 0, m.start()
        while True:
            if text[j] == '{':
                depth += 1
            elif text[j] == '}':
                depth -= 1
                if depth == 0:
                    break
            j += 1
        inner = text[m.end():j]
        forms, k = {}, 0
        while k < len(inner):
            sm = re.compile(r'\s*(=?\w+)\s*\{').match(inner, k)
            if not sm:
                break
            d, p = 1, sm.end()
            while d:
                if inner[p] == '{':
                    d += 1
                elif inner[p] == '}':
                    d -= 1
                p += 1
            forms[sm.group(1)] = inner[sm.end():p - 1]
            k = p
        yield m.start(), j + 1, m.group(1), forms
        i = j + 1


def sample(locale, sel):
    if sel == 'other':
        if locale == 'cs':
            return CS_OTHER
        return OTHER.get(locale, 2)
    return SAMPLE.get(sel, sel.lstrip('='))


def render(locale, text):
    found = list(blocks(text))
    out = []
    for idx, (s, e, var, forms) in enumerate(found):
        for sel, body in forms.items():
            n = sample(locale, sel)
            rendered = text
            # Replace later blocks first so offsets stay valid.
            for jdx in reversed(range(len(found))):
                bs, be, bvar, bforms = found[jdx]
                if jdx == idx:
                    piece = body.replace('{' + bvar + '}', str(n)).replace('#', str(n))
                else:
                    piece = bforms.get('other', '').replace('{' + bvar + '}', '2')
                rendered = rendered[:bs] + piece + rendered[be:]
            out.append((var, sel, n, rendered))
    return out


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--translate', action='store_true')
    parser.add_argument('--keys-file', type=Path, help='JSON list of keys (default: all plural keys).')
    parser.add_argument('--locales', nargs='+')
    parser.add_argument('--name', default='plural-backtranslation')
    args = parser.parse_args()
    en = json.loads((CATALOGS / 'app_en.arb').read_text())
    wanted = set(json.loads(args.keys_file.read_text())) if args.keys_file else None
    keys = [k for k in en if not k.startswith('@') and ', plural,' in en[k]
            and (wanted is None or k in wanted)]
    locales = args.locales or sorted(p.stem[4:] for p in CATALOGS.glob('app_*.arb') if p.stem != 'app_en')
    rows = []
    for locale in locales:
        catalog = json.loads((CATALOGS / f'app_{locale}.arb').read_text())
        for key in keys:
            if key not in catalog:
                continue
            en_forms = {(v, sel): r for v, sel, n, r in render('en', en[key])}
            for var, sel, n, text in render(locale, catalog[key]):
                label = key.startswith('yearSummary') and key.endswith('Label')
                eng = (en_forms.get((var, sel)) or en_forms.get((var, '=1' if sel == 'one' else 'other'))
                       or en_forms.get((var, 'other')))
                rows.append({'locale': locale, 'key': key, 'sel': sel, 'n': n,
                             'text': f'{n} {text}' if label else text,
                             'en': f'{n} {eng}' if label else eng})
    print(json.dumps({'forms': len(rows), 'source_characters': sum(len(r['text']) for r in rows)}))
    if not args.translate:
        return
    client = google.GoogleClient(ROOT)
    for locale in locales:
        items = [r for r in rows if r['locale'] == locale]
        for i in range(0, len(items), 50):
            batch = items[i:i + 50]
            result = client.translate([google.html_source(r['text']) for r in batch], locale)
            for row, translated in zip(batch, result):
                row['back'], row['rejected'] = google.candidate_or_rejection(translated, row['text'])
    OUTPUT.mkdir(parents=True, exist_ok=True)
    (OUTPUT / f'{args.name}.json').write_text(json.dumps(rows, ensure_ascii=False, indent=1))
    with open(OUTPUT / f'{args.name}.txt', 'w') as out:
        for r in rows:
            out.write(f"{r['locale']} {r['key']} [{r['sel']}={r['n']}] {r['text']}  ||  "
                      f"{r.get('back', '')}  ||  EN: {r['en']}\n")


if __name__ == '__main__':
    try:
        main()
    except (ValueError, RuntimeError, OSError) as error:
        raise SystemExit(str(error)) from None
