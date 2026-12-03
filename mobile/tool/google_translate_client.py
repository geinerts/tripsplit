"""Minimal Google Cloud Translation (Basic, v2) client for the review tools.

The API key is read from the ignored `.env.google-translate.local` file
(GOOGLE_TRANSLATE_API_KEY=...) in this checkout or, for a git worktree, in the
main checkout. It is sent in the X-Goog-Api-Key header, never in a URL, and is
never printed. Only public UI strings are sent.
"""
import html
import json
import re
import subprocess
import urllib.error
import urllib.request
from collections import Counter
from pathlib import Path

ENV_NAME = '.env.google-translate.local'
ENDPOINT = 'https://translation.googleapis.com/language/translate/v2'
ARGUMENT = re.compile(r'\{\w+\}')
# Google language codes where they differ from the ARB locale.
LANGUAGE = {'nb': 'no'}
KEEP = re.compile(r'<span translate="no">(.*?)</span>', re.S)


def env_file(root):
    candidates = [root / ENV_NAME]
    try:
        common = subprocess.run(['git', '-C', str(root), 'rev-parse', '--git-common-dir'],
                                capture_output=True, text=True, check=True).stdout.strip()
        candidates.append((root / common).resolve().parent / ENV_NAME)
    except (OSError, subprocess.CalledProcessError):
        pass
    for path in candidates:
        if path.exists():
            return path
    raise ValueError(f'Missing {ENV_NAME}; create it with GOOGLE_TRANSLATE_API_KEY=...')


def html_source(text):
    """Escape text and protect {placeholders} from translation."""
    escaped = html.escape(text, quote=False)
    return ARGUMENT.sub(lambda m: '<span translate="no">' + m[0] + '</span>', escaped)


def plain_text(translated, source):
    kept = KEEP.sub(lambda m: m[1], translated)
    if re.search(r'</?\w+[^>]*>', kept):
        raise ValueError('Unexpected markup in translation.')
    text = html.unescape(kept)
    if Counter(ARGUMENT.findall(source)) != Counter(ARGUMENT.findall(text)):
        raise ValueError('Translation changed placeholders.')
    return text.strip()


def candidate_or_rejection(translated, source):
    try:
        return plain_text(translated, source), None
    except ValueError as error:
        return '', str(error)


class GoogleClient:
    def __init__(self, root):
        values = {}
        for line in env_file(root).read_text().splitlines():
            if '=' in line and not line.lstrip().startswith('#'):
                name, value = line.split('=', 1)
                values[name.strip()] = value.strip().strip('"\'')
        self.key = values.get('GOOGLE_TRANSLATE_API_KEY', '')
        if not self.key or any(c.isspace() for c in self.key):
            raise ValueError('Missing or malformed GOOGLE_TRANSLATE_API_KEY; value not displayed.')

    def translate(self, texts, source, target='en'):
        payload = {'q': texts, 'source': LANGUAGE.get(source, source), 'target': target,
                   'format': 'html'}
        data = json.dumps(payload).encode()
        if len(texts) > 128 or len(data) > 100 * 1024:
            raise ValueError('Request exceeds the Google Translate batch limit.')
        request = urllib.request.Request(ENDPOINT, data=data, headers={
            'X-Goog-Api-Key': self.key, 'Content-Type': 'application/json'})
        try:
            with urllib.request.urlopen(request, timeout=60) as response:
                body = json.loads(response.read())
        except urllib.error.HTTPError as error:
            # Never print request objects or headers; the reason has no key in it.
            try:
                reason = json.loads(error.read())['error']['message'][:200]
            except (ValueError, KeyError, TypeError):
                reason = ''
            raise RuntimeError(f'Google Translate HTTP {error.code}: {reason}') from None
        except (urllib.error.URLError, TimeoutError, OSError):
            raise RuntimeError('Google Translate connection failed; request not retried.') from None
        translations = body.get('data', {}).get('translations', [])
        if len(translations) != len(texts):
            raise ValueError('Unexpected response count.')
        return [item['translatedText'] for item in translations]
