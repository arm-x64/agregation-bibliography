"""Generate year and edition decisions from previously corroborated exact ISBN manifestations."""
import csv,hashlib,json,sys
from pathlib import Path
from collections import Counter
SHA='2cefadfee95d01d88e6e3fec47e58a13658bdde8a46aa8da1865df608cdac348'
FIELDS=['book_id','title','subtitle','authors','publisher','publication_year','edition_label','volume','isbn','subject','proposed_isbn','proposed_publication_year','proposed_edition_label','evidence']
# Publication of the identified bibliographic manifestation, not individual copy date.
YEARS={188:2014,189:2008,200:1995,207:2003,209:1991,212:2004,216:1994,228:1989,253:2002,262:2008,268:2014,272:2010,281:2017,327:2015,338:2004,369:2021,394:2020,400:2022,426:2019,433:2024,444:2016,702:1994,708:2016,713:1985,740:1997,742:1994,766:1982,853:2010,870:1973,1158:2002,1162:2009,1165:1991,1188:2000,1214:2000,1215:2009,1219:2008,1222:1997,1227:2001,1239:2001,1249:2002,1251:2004,1253:2003,1287:1995,1300:2006,1306:2009,1307:2001,1379:2001,1381:2021,1385:2020,1407:2018,1426:2000,1565:2002,1570:2000,1708:2025,1822:2007,1826:2016,1841:1987,1866:2011,1870:2019,1872:2005,1883:2013,1887:2002,1892:1993,2257:1994,2268:2004,2279:1999,2282:2009,2309:2004,2518:1987,2566:1996,2588:2000,2642:2001,2648:2000,2679:2006,2697:2001,2698:2001,2732:2000,2735:1995,2753:1976,2847:2001,2870:1995,2878:2000,2889:1995,2890:1996,2901:1996,2934:2007,2948:2005,2983:2011,3182:1978,3187:1984}
# Only explicitly documented edition designations, no inference from absence of another edition.
EDITIONS={188:'2e édition',400:'Nouvelle édition',522:'3rd edition',594:'1st edition',702:'2nd edition',740:'3rd edition',741:'2nd edition',870:'2nd edition',1162:'2e édition entièrement révisée',1379:'1re édition',1407:'1re édition',1625:'3e édition revue',1680:'3e édition',1700:'4e édition',1706:'2e édition',1708:'2e édition',1822:'2e édition',1872:'1re édition',1883:'2e édition',1891:'Nouvelle édition',1946:'1re édition',2199:'3e édition',2203:'2e édition revue et augmentée',2413:'2e édition',2568:'3rd edition'}
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()==SHA
data=json.loads(raw)
books={b['book_id']:b for b in data['books']}
assert len(books)==2320 and len(data['sources'])==3221
assert [sum(b[k] is not None for b in books.values()) for k in ('isbn','publication_year','edition_label')]==[795,992,360]
history={}
for p in sorted(Path('data/review').glob('editions-*.csv')):
    if p.stem.split('-')[-1].isdigit() and 338<=int(p.stem.split('-')[-1])<=384:
        for r in csv.DictReader(p.open()):
            i=int(r['book_id'])
            if r.get('proposed_isbn')==books[i]['isbn'] and r.get('isbn')!=r.get('proposed_isbn'):
                history[i]=(p.name,r['evidence'])
rows=[]
for i in sorted(YEARS.keys()|EDITIONS.keys()):
    b=books[i]; p,ev=history[i]
    assert b['isbn'] and (i not in YEARS or b['publication_year'] is None) and (i not in EDITIONS or b['edition_label'] is None), (i,b)
    rows.append(dict({k:b[k] for k in FIELDS[:10]},proposed_isbn=b['isbn'],proposed_publication_year=YEARS.get(i,b['publication_year']),proposed_edition_label=EDITIONS.get(i,b['edition_label']),evidence='Réexamen explicite de la manifestation déjà identifiée (année bibliographique, pas tirage individuel); preuve conservée dans '+p+' : '+ev))
def write(path,fields,rows):
    with Path(path).open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=fields,lineterminator='\n'); writer.writeheader(); writer.writerows(rows)
write('data/review/editions-386.csv',FIELDS,rows)
canonical='\n'.join('\t'.join('' if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
print(len(rows),hashlib.sha256(canonical).hexdigest(),len(YEARS),len(EDITIONS))
queue=[]
holds={int(r['book_id']):r for r in csv.DictReader(Path('data/review/isbn-queue-384.csv').open())}
reserves={133:'Deux dates 2000 et 2001',482:'Fac-similé ambiguïté édition originale et réimpression',802:'1996 éditeur vs 1997 catalogue',810:'Dates 2001 et 2002',906:'Date de manifestation à revérifier',1149:'1977 et 1997 même ISBN',1151:'Date éditeur non établie dans preuve précédente',1200:'1981 et 1997 même ISBN',1210:'DL1991 vs POD1997',1420:'Communiqué 2014 vs catalogue 2015',1891:'Copyright2015 vs catalogue2016',2179:'2001 et 2002',2568:'1999 et 2000 même ISBN',2655:'1999 et 2000 même ISBN',2666:'2000/2001 tirages',2794:'1998 et 2001 même ISBN',2805:'1980 et 1987',2815:'2002 et 2003',3167:'1996 et 1997 même ISBN'}
for i,b in sorted(books.items()):
    if b['publication_year'] is not None and b['edition_label'] is not None: continue
    for field, decisions in [('publication_year',YEARS),('edition_label',EDITIONS)]:
        if b[field] is not None: continue
        queue.append(dict(book_id=i,field=field,isbn=b['isbn'],title=b['title'],authors=b['authors'],publisher=b['publisher'],status='AJOUT_386' if i in decisions else 'HOLD_DATE' if field=='publication_year' and i in reserves else 'A_REVOIR',value=decisions.get(i),evidence=history.get(i,('',''))[0] if i in history else '',reason='Manifestation exacte, preuve préalablement corroborée' if i in decisions else reserves[i] if field=='publication_year' and i in reserves else 'Non retenu dans ce lot; vérifier preuve de date/édition exacte sans déduire du seul ISBN',isbn_hold_status=holds.get(i,{}).get('status',''),isbn_hold_reason=holds.get(i,{}).get('reason',''),citations='; '.join(f"{r['source_filename']}:{r['row']}" for r in data['sources'] if r['book_id']==i)))
write('data/review/date-edition-queue-386.csv',['book_id','field','isbn','title','authors','publisher','status','value','evidence','reason','isbn_hold_status','isbn_hold_reason','citations'],queue)
print('queue',len(queue),Counter(r['status'] for r in queue))
