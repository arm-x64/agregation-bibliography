#!/usr/bin/env python3
"""Inventory every ISBN-less book in checkpoint 341; preserve concrete holds and flag prior references.
A reference match is not a claim that the earlier report resolved ISBN identity.
"""
import csv, hashlib, json, re, sys
from collections import Counter, defaultdict
from pathlib import Path
from metadata_342 import DECISIONS, SHA

HOLD = {}
def hold(ids, why, evidence):
    for i in ids: HOLD[i]=(why,evidence)
# Concrete historical decisions checked against the exact IDs and current projection.
hold([1951,1953], 'Deux notices physiques IREMS 2018, cotes quasi identiques du tome II; ne pas choisir arbitrairement.', 'data/review/metadata/050_irems_oral_imprints.md; https://www.cepadues.com/livres/collections/pierre-meunier-series-maths/1182-agregation-interne-de-mathematiques-tome-2-lecons-de-la-seconde-epreuve-orale-9782364936201.html')
hold([1963], 'Édition Avez 1992 attestée, cote 03.56 AVE 93; ISBN de 1997 sur 2404 distinct, pas d’ISBN original vérifié.', 'data/review/metadata/034_historical_isbn.md; https://www.e-periodica.ch/cntmng?pid=ens-001%3A1992%3A38%3A%3A183#page=18')
hold([1955], 'IREMS 2016 mais cote 19, édition papier 2016/2019 en concurrence; ISBN 2016 sur 737.', 'data/review/metadata/050_irems_oral_imprints.md')
hold([1928,1930,1932,1943,1945,1958,1959,1960], 'ISBN équivalent déjà attribué à une autre notice ou volume; aucun transfert ni fusion.', 'data/review/metadata/049_dated_imprints_and_rosters.md; data/review/metadata/050_irems_oral_imprints.md')
hold([1094,1095,1990,1996,1999,1989,2001,341,1728,2387,2998,1283,3044,2447,1264,1772,2544,131,2656,1840], 'Notice distincte potentiellement proche d’une manifestation papier attribuée dans 342; ne pas dupliquer l’ISBN, sans preuve spécifique de support/édition distincts.', 'docs/342_metadata.md; data/review/editions-342.csv')
hold([1207,1671,1981], 'Sources mixtes CY papier/numérique : exact support de cette notice non déterminé.', 'docs/342_cyu_isbn_audit.md')
hold([1700], 'Couverture CY OCR 4e édition contredit ISBN 3e 9782100811304; preuve numérique indépendante manquante.', 'docs/342_cyu_isbn_audit.md')
hold([1708], 'Couverture sans ordinal; docid 88968318, eISBN exact non vérifié.', 'docs/342_cyu_isbn_audit.md')
hold([1719], 'CY ebook De Boeck 2021 2e, ISBN 9782807332904; notice normalisée Vuibert incompatible, correction d’éditeur hors migration ISBN seule.', 'docs/342_cyu_isbn_audit.md')
hold([1718], 'Couverture papier visible dans source CY ebook; eISBN non vérifié.', 'docs/342_cyu_isbn_audit.md')
hold([1176,1238,2603], 'Reliures ou variantes géographiques originales concurrentes; aucun choix de manifestation.', 'docs/340_metadata.md')
hold([677,750,583,561,562,717,718,719,832], 'Reliures/volumes/variantes concurrentes au sein du même millésime.', 'docs/339_metadata.md')
hold([1438,2963], 'Référence non physique; ISBN papier vérifié mais support de la citation non établi.', 'docs/340_metadata.md')
hold([971], 'Décision historique maintient le numérique distinct de 560; aucun eISBN vérifié.', 'docs/339_metadata.md; data/review/metadata/078_explicit_edition_years.md')
hold([965,2885,2619,797,798,829,928,749], 'Édition/date ou identifiant historique concurrent, erroné ou non établi.', 'docs/339_metadata.md')
hold([403,1090,1619,1836,1862,1995,1998,2171,2210,2215,2513,2999,1816], 'Décision historique de support/édition incertaine; pas de choix arbitraire.', 'docs/339_metadata.md')
hold([1166,1205,1271,1292,1267,1268,1472,2556,2604,2605,2669,2744,2843,2953], 'Identifiant équivalent présent sur autre notice ou décision de conserver manifestations distinctes.', 'docs/340_metadata.md')
hold([2390,2391,2392,2393,2394,2395,2431,2466,2476,2514], 'Année/édition concurrente ou ISBN d’une autre manifestation; pas de nouvel identifiant.', 'docs/340_metadata.md')
hold([688,483,1085,1031,1052,1070,756,670,714,831,2838,1053], 'Plusieurs reliures/éditions; ISBN exact du support original non déterminé.', 'data/review/metadata/028_dated_physical_isbn.md; data/review/metadata/030_dated_physical_isbn.md; data/review/metadata/101_remaining_jury_print.md; docs/340_metadata.md')
hold([478,487,512,556,899,943,1320,596], 'Édition ancienne sans ISBN démontré, ou tirage non établi; pas de substitution par une réédition.', 'data/review/metadata/031_dated_physical_isbn.md')
hold([591,1447,2633], 'Exercices de probabilités 2005/2016 et notices physiques concurrentes; ancienne décision explicite.', 'data/review/metadata/030_dated_physical_isbn.md; data/review/metadata/044_modern_isbn_and_credits.md')
hold([497,2578], 'Éditions McGraw-Hill 1978 standard et international student; réédition Springer 1999 distincte; pas de choix sans support précis.', 'https://books.google.com/books/about/Advanced_Mathematical_Methods_for_Scient.html?id=SCFQPgAACAAJ; data/review/metadata/087_historical_jury_imprints.md')
# Record prior evidence references conservatively, not an automatic verdict.
def historical_refs(ids):
    refs=defaultdict(list)
    files=sorted(Path('data/review/metadata').glob('[0-9][0-9][0-9]_*.md'))+sorted(Path('docs').glob('33[7-9]_metadata.md'))+sorted(Path('docs').glob('34[01]_metadata.md'))+[Path('data/review/duplicate_edition_holds.md')]
    for f in files:
        for n,line in enumerate(f.read_text(encoding='utf-8').splitlines(),1):
            # Strip URL paths, markdown link targets, ISBNs, and four-digit year tokens; only exact numeric references in the text.
            clean=re.sub(r'https?://\S+','',line)
            if not re.search(r'isbn|hold|réserv|defer|distinct|édition|print|identifier|manifestation|binding|format|support',clean,re.I): continue
            first=clean.split('|',2)[1] if clean.startswith('|') and '|' in clean[1:] else clean
            matches={int(x) for x in re.findall(r'(?<![\w/])([1-9]\d{0,3})(?![\w/])',first)} & ids
            # Four-digit numerals in historical prose may be publication years; only include table row header or explicit ID pointer.
            if not clean.startswith('|'):
                matches={i for i in matches if i<1000 or i>2026 or re.search(r'(?:ID|notice|record|\bHold\b|\bhold\b|\bHeld\b|\bheld\b|\bDeferred\b|\bdeferred\b|\bHOLD\b|^-|^\*)[^.!?]{0,80}\b'+str(i)+r'\b',clean,re.I)}
            for i in matches: refs[i].append(f'{f.as_posix()}:{n}')
    return refs

def main():
    raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw); assert data['version']==341
    sources=defaultdict(list)
    for s in data['sources']: sources[s['book_id']].append(s)
    books={b['book_id']:b for b in data['books'] if b['isbn'] is None}; assert len(books)==1717
    refs=historical_refs(set(books))
    dup=defaultdict(set)
    with Path('data/review/duplicates-341.csv').open(encoding='utf-8',newline='') as f:
        for row in csv.DictReader(f):
            a,b=int(row['a_id']),int(row['b_id']); dup[a].add(b); dup[b].add(a)
    out=[]
    for i,b in sorted(books.items()):
        names=[s['source_filename'] for s in sources[i]]
        categories=[]
        for cat,marker in [('JURY_2026','rapport_2026.csv'),('RENNES_2007','agreg-maths.univ-rennes1.fr__bibli.htm'),('MALLE_LYON','malle-lyon'),('IREMS','irems.u-paris.fr'),('CY','cyu.libguides'),('JURY_NUMERIQUE','rapport_2026-online')]:
            if any(marker in n for n in names): categories.append(cat)
        physical=any(c in categories for c in ('JURY_2026','RENNES_2007','MALLE_LYON','IREMS'))
        if i in DECISIONS:
            status,why,proof='AJOUT_342',f'ISBN vérifié : {DECISIONS[i][0]}',DECISIONS[i][3]
        elif i in HOLD:
            status='HOLD_CONCRET'; why,proof=HOLD[i]
        elif refs[i]:
            status='MENTION_HISTORIQUE_A_RELIRE'; why='Pointeurs de revue antérieure (index automatique, non verdict individualisé); relire le passage avant nouvelle recherche, ne pas répéter un hold sans preuve nouvelle.'; proof='; '.join(refs[i])
        elif not (b['authors'] and b['publisher']):
            status='IDENTITE_A_PRECISER'; why='Auteur ou éditeur absent; priorité identité/support avant recherche ISBN, peut être document non commercial.'; proof=''
        else:
            status='A_REVOIR'; why='Pas de décision ISBN individualisée retrouvée dans cet index; rechercher manifestation exacte.'; proof=''
        priority='1_PRINT_DATE' if physical and b['publication_year'] is not None else '2_PRINT_SANS_DATE' if physical else '3_NUMERIQUE_LIEN' if ('CY' in categories or 'JURY_NUMERIQUE' in categories) else '4_DATE' if b['publication_year'] is not None else '5_IDENTITE'
        out.append(dict(book_id=i,title=b['title'],authors=b['authors'],publisher=b['publisher'],publication_year=b['publication_year'],edition_label=b['edition_label'],volume=b['volume'],priority=priority,categories=';'.join(categories) or 'AUTRE',status=status,reason=why,evidence=proof,duplicate_candidates=';'.join(map(str,sorted(dup[i]))),original_citations='; '.join(f"{s['source_filename']}:{s['row']}" for s in sources[i])))
    assert len(out)==1717 and sum(r['status']=='AJOUT_342' for r in out)==len(DECISIONS)
    with Path(sys.argv[2]).open('w',encoding='utf-8',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=list(out[0]),lineterminator='\n'); writer.writeheader();writer.writerows(out)
    print('status:',dict(Counter(r['status'] for r in out)))
    print('priority:',dict(Counter(r['priority'] for r in out)))
    print('priority x status:',dict(Counter((r['priority'],r['status']) for r in out)))
if __name__=='__main__': main()
