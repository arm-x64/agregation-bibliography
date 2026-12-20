#!/usr/bin/env python3
"""Read-only cross-check of author credits in the reviewed baseline.

Usage (from repository root):
    python3 scripts/python/author_cross_check.py [OUTPUT_DIR]

Inputs : data/review/authors/baseline.tsv and every reviewed batch NN.tsv
         (decisions already made are applied on top of the baseline, so only
         what is still unreviewed is reported).
Outputs: three TSV files in OUTPUT_DIR (default data/review/authors/crosscheck):
    surname_clusters.tsv  - one line per surname with its distinct spellings and
                            a flag: INITIALS_DIFFER (possibly different people),
                            FIRSTNAME_VARIANTS (same initial, different spelling),
                            FORM_ONLY (only layout differs) or SINGLE.
    coauthor_gaps.tsv     - books sharing a normalised title whose author sets
                            differ (possible missing coauthors).
    odd_strings.tsv       - credits with stray punctuation, zero-width
                            characters, trailing separators or 'al.'.
Nothing is written to the database; decisions still go through
sql/data/07_reviewed_authors.sql.
"""
import csv, glob, os, re, sys, unicodedata
from collections import defaultdict, Counter

BASE = 'data/review/authors'
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(BASE, 'crosscheck')
os.makedirs(OUT, exist_ok=True)

rows = list(csv.DictReader(open(f'{BASE}/baseline.tsv', encoding='utf-8'),
                           delimiter='\t', quotechar='\x01'))
for path in sorted(glob.glob(f'{BASE}/[0-9][0-9].tsv')):
    for line in open(path, encoding='utf-8'):
        p = line.rstrip('\n').split('\t')
        if len(p) >= 2 and p[1] != '?':
            for r in rows:
                if r['book_id'] == p[0]:
                    r['authors'] = p[1]

ZW = re.compile('[\u200b\u200c\u200d\ufeff]')


def fold(s):
    s = unicodedata.normalize('NFKD', ZW.sub('', s))
    return re.sub(r'[^a-z\- ]', ' ', s.encode('ascii', 'ignore').decode().lower())


def parts(credit):
    credit = ZW.sub('', credit)
    out = re.split(r'\s*;\s*|\s+&\s+|\s+et\s+|\s+and\s+|\s+-\s+', credit)
    res = []
    for o in out:
        res += [x.strip(' ,)(') for x in re.split(r',\s*(?=[A-ZÀ-Ý][^,]*(?:,|$))', o)
                if x.strip(' ,)(')]
    return res


def surname_and_given(part):
    toks = part.replace('.', '. ').split()
    if not toks:
        return '', ''
    upper = [t for t in toks if t.isupper() and len(t.strip('.')) > 1
             and not re.fullmatch(r'([A-Z]\.?-?)+', t)]
    if upper:                         # PERRIN D., D. PERRIN, Daniel PERRIN
        sur = ' '.join(upper)
        given = ' '.join(t for t in toks if t not in upper)
    elif len(toks) == 1:
        sur, given = toks[0], ''
    else:                             # Firstname Lastname
        sur, given = toks[-1], ' '.join(toks[:-1])
    return fold(sur).strip(), given.strip()


def initials(given):
    g = fold(given)
    return ''.join(w[0] for w in re.split(r'[\s\-]+', g) if w)


clusters = defaultdict(lambda: defaultdict(set))
for r in rows:
    for p in parts(r['authors']):
        sur, given = surname_and_given(p)
        if len(sur) > 2 and sur not in ('al',):
            clusters[sur][p].add(r['book_id'])

with open(f'{OUT}/surname_clusters.tsv', 'w', encoding='utf-8') as f:
    f.write('surname\tflag\tn_books\tspellings (book count)\n')
    for sur, sp in sorted(clusters.items()):
        ini = defaultdict(set)
        for p in sp:
            _, g = surname_and_given(p)
            if g:
                ini[initials(g)[:1]].add(fold(g).strip())
        firsts = {fold(surname_and_given(p)[1]).strip() for p in sp} - {''}
        initial_set = {x[:1] for x in firsts}
        if len(initial_set) > 1:
            flag = 'INITIALS_DIFFER'
        elif len({x for x in firsts if len(x) > 2}) > 1:
            flag = 'FIRSTNAME_VARIANTS'
        elif len(sp) > 1:
            flag = 'FORM_ONLY'
        else:
            flag = 'SINGLE'
        books = set().union(*sp.values())
        f.write(f"{sur}\t{flag}\t{len(books)}\t" +
                ' | '.join(f'{p} ({len(b)})' for p, b in sorted(sp.items())) + '\n')

norm_title = lambda t: re.sub(r'\s+', ' ', fold(t.split(' - ')[0].split(':')[0])).strip()
by_title = defaultdict(list)
for r in rows:
    key = (norm_title(r['title']), r['volume'])
    if len(key[0]) > 6:
        by_title[key].append(r)

with open(f'{OUT}/coauthor_gaps.tsv', 'w', encoding='utf-8') as f:
    f.write('title\tvolume\tbook_id\tauthors\tsurnames\tmissing_vs_union\n')
    for (t, v), rs in sorted(by_title.items()):
        sets = [frozenset(surname_and_given(p)[0] for p in parts(r['authors'])) for r in rs]
        union = frozenset().union(*sets)
        if len(rs) > 1 and len({s for s in sets}) > 1:
            for r, s in zip(rs, sets):
                f.write(f"{t}\t{v}\t{r['book_id']}\t{r['authors']}\t{','.join(sorted(s))}\t"
                        f"{','.join(sorted(union - s))}\n")

with open(f'{OUT}/odd_strings.tsv', 'w', encoding='utf-8') as f:
    f.write('book_id\tauthors\treason\n')
    for r in rows:
        a, why = r['authors'], []
        if ZW.search(a): why.append('zero-width char')
        if re.search(r'[?)(]|,\s*$|^\s*,', a): why.append('stray punctuation')
        if re.search(r'\bal\.?$', a, re.I): why.append('et al.')
        if re.fullmatch(r'[^\s,;]+', a.strip()) and a.strip().isalpha(): why.append('surname only')
        if why:
            f.write(f"{r['book_id']}\t{a}\t{'; '.join(why)}\n")

print(Counter(l.split('\t')[1] for l in open(f'{OUT}/surname_clusters.tsv').read().splitlines()[1:]))
for n in ('coauthor_gaps', 'odd_strings'):
    print(n, sum(1 for _ in open(f'{OUT}/{n}.tsv')) - 1, 'lines')
