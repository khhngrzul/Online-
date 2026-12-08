import re
from html.parser import HTMLParser
from urllib.error import HTTPError, URLError
from urllib.parse import urljoin, urlsplit
from urllib.request import Request, urlopen

from django.core.cache import cache


_SITE_ROOT = 'https://mandakh.edu.mn'
_USER_AGENT = 'CampusHub/1.0 (+https://mandakh.edu.mn)'
_BLOCK_TAGS = {
    'b',
    'br',
    'dd',
    'dt',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'li',
    'p',
    'strong',
    'td',
    'th',
    'tr',
}
_IGNORED_TAGS = {'button', 'footer', 'header', 'nav', 'noscript', 'script', 'style', 'svg'}
_TOKEN_PATTERN = re.compile(r'[0-9a-zа-яөүё]+', re.IGNORECASE)
_SUFFIXES = (
    'ийн',
    'ний',
    'тай',
    'тэй',
    'той',
    'аас',
    'ээс',
    'оос',
    'өөс',
    'аар',
    'ээр',
    'оор',
    'өөр',
    'ыг',
    'ийг',
    'ны',
    'ний',
    'ын',
    'ийн',
    'д',
    'т',
)
_STOP_WORDS = {
    'байна',
    'байдаг',
    'бэ',
    'бол',
    'вэ',
    'гэж',
    'дээр',
    'дэх',
    'манай',
    'миний',
    'нь',
    'руу',
    'сургуулийн',
    'тухай',
    'хэн',
    'юу',
}

_SOURCES = {
    'faq': ('/usuult-hariult', 'Элсэгчдэд зориулсан асуулт, хариулт'),
    'contact': ('/holboo-barih', 'Холбоо барих'),
    'about': ('/zahirliin-mendchilgee', 'Ректорын мэндчилгээ'),
    'news': ('/news', 'Мэдээ, мэдээлэл'),
    'it': ('/school-of-information-technology', 'Мэдээлэл, технологийн сургууль'),
}


class _PageTextParser(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.blocks = []
        self._parts = []
        self._ignored = []

    def handle_starttag(self, tag, attrs):
        if self._ignored:
            if tag not in {'area', 'base', 'br', 'img', 'input', 'link', 'meta', 'source', 'wbr'}:
                self._ignored.append(tag)
            return
        if tag in _IGNORED_TAGS:
            self._flush()
            self._ignored.append(tag)
        elif tag in _BLOCK_TAGS:
            self._flush()

    def handle_endtag(self, tag):
        if self._ignored:
            if tag in self._ignored:
                index = len(self._ignored) - 1 - self._ignored[::-1].index(tag)
                del self._ignored[index:]
            return
        if tag in _BLOCK_TAGS:
            self._flush()

    def handle_data(self, data):
        if not self._ignored:
            self._parts.append(data)

    def _flush(self):
        text = ' '.join(' '.join(self._parts).split())
        self._parts.clear()
        if len(text) > 2:
            self.blocks.append(text)

    def close(self):
        super().close()
        if not self._ignored:
            self._flush()


class SchoolInfoUnavailable(Exception):
    pass


def _source_for_question(question):
    normalized = question.lower()
    if any(
        word in normalized
        for word in (
            'утас',
            'хаяг',
            'байршил',
            'холбоо барих',
            'имэйл',
            'хаана',
            'дотуур байр',
            'оюутны байр',
        )
    ):
        return 'contact'
    if any(word in normalized for word in ('мэдээ', 'шинэ мэдээлэл', 'сүүлийн мэдээлэл')):
        return 'news'
    if any(word in normalized for word in ('мэдээллийн технологи', 'програм хангамж', 'компьютер')):
        return 'it'
    if any(
        word in normalized
        for word in (
            'элс',
            'шалгалт',
            'төлбөр',
            'санхүү',
            'тэтгэлэг',
            'хөнгөлөлт',
            'мэргэжил',
            'хөтөлбөр',
            'суралцах',
            'клуб',
            'дугуйлан',
        )
    ):
        return 'faq'
    return 'about'


def _fetch_blocks(path):
    cache_key = f'mandakh-school-page:{path}'
    cached = cache.get(cache_key)
    if cached is not None:
        return cached

    url = urljoin(_SITE_ROOT, path)
    request = Request(url, headers={'User-Agent': _USER_AGENT, 'Accept': 'text/html'})
    try:
        with urlopen(request, timeout=7) as response:
            final_host = urlsplit(response.geturl()).hostname
            if final_host not in {'mandakh.edu.mn', 'www.mandakh.edu.mn'}:
                raise SchoolInfoUnavailable('The official site redirected elsewhere.')
            content_type = response.headers.get_content_type()
            if content_type != 'text/html':
                raise SchoolInfoUnavailable('The official page was not HTML.')
            body = response.read(1_500_001)
            if len(body) > 1_500_000:
                raise SchoolInfoUnavailable('The official page was too large.')
            encoding = response.headers.get_content_charset() or 'utf-8'
    except (HTTPError, URLError, TimeoutError, OSError) as error:
        raise SchoolInfoUnavailable('Could not reach the official site.') from error

    try:
        html = body.decode(encoding)
    except (LookupError, UnicodeDecodeError):
        html = body.decode('utf-8', errors='replace')

    parser = _PageTextParser()
    parser.feed(html)
    parser.close()
    blocks = parser.blocks
    if not blocks:
        raise SchoolInfoUnavailable('The official page contained no readable text.')
    cache.set(cache_key, blocks, 60 * 60)
    return blocks


def _tokens(text):
    terms = set()
    for token in _TOKEN_PATTERN.findall(text.lower()):
        if len(token) < 3 or token in _STOP_WORDS:
            continue
        for suffix in _SUFFIXES:
            if token.endswith(suffix) and len(token) - len(suffix) >= 3:
                token = token[:-len(suffix)]
                break
        terms.add(token)
    return terms


def _answer_from_blocks(question, blocks, include_context=False):
    terms = _tokens(question)
    ranked = []
    for index, block in enumerate(blocks):
        normalized = block.lower()
        score = sum(term in normalized for term in terms)
        if score:
            if '?' in block:
                score += 1
            ranked.append((score, index, block))
    if not ranked:
        return None

    ranked.sort(key=lambda result: (-result[0], result[1]))
    _, best_index, best_block = ranked[0]
    if '?' in best_block:
        answer_blocks = []
        size = 0
        for block in blocks[best_index + 1:]:
            if '?' in block:
                break
            answer_blocks.append(block)
            size += len(block)
            if len(answer_blocks) == 3 or size > 700:
                break
        if answer_blocks:
            return '\n'.join(answer_blocks)
    if include_context:
        return '\n'.join(blocks[best_index:best_index + 4])

    selected = []
    seen = set()
    for _, _, block in ranked:
        if block in seen:
            continue
        seen.add(block)
        selected.append(block)
        if len(selected) == 3 or sum(map(len, selected)) > 700:
            break
    return '\n'.join(selected)


def answer_school_question(question):
    source_key = _source_for_question(question)
    path, title = _SOURCES[source_key]
    blocks = _fetch_blocks(path)
    answer = _answer_from_blocks(
        question,
        blocks,
        include_context=source_key == 'contact',
    )
    if answer is None:
        answer = (
            'Албан ёсны сайтаас энэ асуултад тохирох мэдээлэл олдсонгүй. '
            'Дэлгэрэнгүйг сургуулийн холбоо барих хэсгээс лавлана уу.'
        )
        source_key = 'contact'
        path, title = _SOURCES[source_key]
    return {
        'answer': answer,
        'source_url': urljoin(_SITE_ROOT, path),
        'source_title': title,
    }
