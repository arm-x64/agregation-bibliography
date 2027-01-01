#!/usr/bin/env python3
"""Regenerate the reviewed missing fields from published checkpoint 339."""
import csv, hashlib, json, re, sys
from pathlib import Path
SHA = "3312aa4ec4f9d753ee11d2312d48a484b40ed43b7f09c3236ef8a419f4c28797"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
# Each value: newly supplied ISBN, year, edition label, or None to retain existing field; evidence.
DECISIONS = {
 670: (None, None, "1st edition", "Springer même ouvrage de Fulton 1995 numéro d’édition 1; revue 094, reliures multiples interdisent toujours le choix d’un ISBN : https://link.springer.com/book/10.1007/978-1-4612-4180-5"),
 20: (None, None, "1re édition", "Éditeur EDP indique édition 1 et ISBN papier exact 9782759806164 dans la notice du produit numérique distinct : https://laboutique.edpsciences.fr/produit/512/9782759812233/Analyse%20complexe%20et%20equations%20differentielles"),
 804: (None, None, "1st edition", "Springer même ISBN 9780387947617, numéro 1 explicite; conserver année 1997 selon revue 028 sans assimiler à la date de sortie novembre 1996 : https://link.springer.com/book/10.1007/978-1-4612-4046-4"),
 438: (None, None, "1st edition", "Springer same 2017 softcover 9783319686301, explicitly edition number 1: https://link.springer.com/book/10.1007/978-3-319-68631-8"),
 526: (None, None, "1re édition", "Springer same 1997 softcover 9783540631835, explicitly edition number 1: https://link.springer.com/book/9783540631835"),
 585: (None, None, "1st edition", "Springer same 2018 softcover 9783319740171, explicitly edition number 1: https://link.springer.com/book/10.1007/978-3-319-74018-8"),
 612: (None, None, "1re édition", "Springer same 2010 softcover 9783642116568, explicitly edition number 1: https://link.springer.com/book/10.1007/978-3-642-11657-5"),
 832: (None, None, "2nd edition", "La mention figure déjà dans le titre; bibliographie de l'auteur et catalogue de l'éditeur confirment la 2e édition 1998. Deux reliures simultanées, ISBN laissé NULL: https://www.science.smith.edu/~jorourke/books/compgeom.html ; https://www.cambridge.org/core/books/computational-geometry-in-c/22A04E03A4BB10C382A1257F64477E1B"),
 850: (None, None, "1st edition", "Springer même relié 1985 9780387961316, édition numéro 1 explicite : https://link.springer.com/book/10.1007/978-1-4612-1098-6"),
 1185: ("9782100039227", None, None, "Malle physique de Lyon, cote 005.13 INT, 2e édition explicitement citée; 2002 bibliographique, exemplaires Laghouat et Mostaganem concordants; numérique distinct 9782100540495, les notices 192/2632 indéterminées restent séparées : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=724&lvl=indexint_see&main= ; https://catalogue.univ-mosta.dz/fst/index.php?lvl=more_results&mode=keyword&tags=ok&user_query=NP-compl%C3%A9tude ; https://e.lavoisier.fr/produit/23868/9782100540495/introduction-a-l-algorithmique-2eme-edition"),
 1314: ("9782710808145", None, None, "Malle physique de Lyon, cote 519.2 SAP, 2e édition révisée et augmentée explicite; exemplaires CEA et Saïda + recension INSEE de la même édition 2006 : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://e-bib-fe.extra.cea.fr/Default/doc/SYRACUSE/147128/probabilites-analyse-des-donnees-et-statistique-gilbert-saporta?_lg=fr-FR ; https://buc.univ-saida.dz/index.php?id=11817&lvl=notice_display ; https://www.bnsp.insee.fr/ark%3A/12148/bc6p06xt2j0.pdf#page=97"),
 2738: ("9780321117847", None, None, "Bibliothèque physique de l'agrégation jury session 2007 (archive Rennes); éditeur Pearson 2004 3e broché et exemplaire UPC concordent, distinct des réimpressions Springer 2012 et 2014 : https://www.pearson.com/en-gb/subject-catalog/p/algorithmics-the-spirit-of-computing/P200000004403/9780321117847 ; https://www.iri.upc.edu/people/thomas/Collection/details/17707.html ; https://link.springer.com/book/9783642272653"),
 2817: ("9780521780988", None, None, "Bibliothèque physique de l'agrégation jury session 2007 (archive Rennes); Cambridge relié 2002 avec ISBN-10 et date de publication explicites dans copyright, numérique 2012 distinct : https://www.cambridge.org/core/books/concepts-in-programming-languages/1C05841AB47B49D12C7FC48D1022F11E ; https://assets.cambridge.org/97805217/80988/copyright/9780521780988_copyright.pdf#page=2"),
}
def body(value):
    clean = re.sub(r"[^0-9X]", "", (value or "").upper())
    return ("978"+clean[:9]) if len(clean)==10 else clean[:12] if len(clean)==13 else None
def valid13(value):
    return bool(re.fullmatch(r"97[89][0-9]{10}", value)) and sum(
        int(c)*(1 if i%2==0 else 3) for i,c in enumerate(value))%10==0
def main():
    raw=Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==SHA
    data=json.loads(raw)
    assert data['version']==339 and len(data['books'])==2320 and len(data['sources'])==3221
    assert sum(b['isbn'] is None for b in data['books'])==1727
    assert sum(b['publication_year'] is None for b in data['books'])==1331
    assert sum(b['edition_label'] is None for b in data['books'])==1975
    assert sum(b['subject'] is None for b in data['books'])==64
    books={b['book_id']:b for b in data['books']}
    used={body(b['isbn']) for b in books.values() if b['isbn'] is not None}
    rows=[]; counts=[0,0,0]
    for i,(isbn,year,edition,evidence) in sorted(DECISIONS.items()):
        b=books[i]
        assert b['subject'] and b['authors'] and b['publisher']
        refs='; '.join(f"{r['source_filename']}:{r['row']}" for r in data['sources'] if r['book_id']==i)
        assert refs
        assert any(v is not None for v in (isbn,year,edition))
        proposed={}
        for n,(field,value) in enumerate(zip(['isbn','publication_year','edition_label'],(isbn,year,edition))):
            if value is not None:
                assert b[field] is None
                counts[n]+=1
                if field=='isbn':
                    assert valid13(value) and body(value) not in used
                    used.add(body(value))
            proposed['proposed_'+field]=b[field] if value is None else value
        rows.append(dict({k:b[k] for k in FIELDS[:10]},**proposed,evidence='Citation existante: '+refs+' ; '+evidence))
    with Path(sys.argv[2]).open('w',newline='',encoding='utf-8') as f:
        writer=csv.DictWriter(f,fieldnames=FIELDS,lineterminator='\n'); writer.writeheader(); writer.writerows(rows)
    canonical='\n'.join('\t'.join('' if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows),hashlib.sha256(canonical).hexdigest())
    print('ISBN:',counts[0],'year:',counts[1],'edition:',counts[2])
if __name__=='__main__': main()
