#!/usr/bin/env python3
"""Regenerate the reviewed missing fields from published checkpoint 340."""
import csv, hashlib, json, re, sys
from pathlib import Path
SHA = "5bb40ba9b4623329cfcd48c8b55936951293403d418c8fb34c4e9216f09fb368"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
# Each value: newly supplied ISBN, year, edition label, or None to retain existing field; evidence.
DECISIONS = {
 498: ("9782100044320", None, None, "Jury 2026 1 exemplaire; 1999 Dunod, exact ISBN10/13 confirmé par Chlef et Annaba; revue historique 085. Notice historique 2573 laissée distincte, sans transfert: https://bu.univ-chlef.dz/index.php?id=56122&lvl=author_see ; https://biblio.univ-annaba.dz/ingeniorat/wp-content/uploads/2021/03/Catalogue-analytique-621.381-pdf.pdf#page=22"),
 502: ("9782100513796", None, None, "Jury 2026 1 exemplaire; Dunod 2007, ISBN papier explicite chez éditeur et exemplaire USTO. Les références 23/2227 restent séparées : https://www.hachette.fr/livre/modelisation-stochastique-et-simulation-cours-et-applications-livrecomplements-en-ligne/ ; https://maktabati.univ-usto.dz/pmb_ge/index.php?id=1580&lvl=notice_display"),
 524: ("9782840741121", None, None, "Jury 2026 1 exemplaire, Ediscience 1995, deux exemplaires imprimés confirmés par Mostaganem et USTO. Ne pas confondre avec l'édition de langue anglaise ni la notice 1825 : https://catalogue.univ-mosta.dz/bc/index.php?id=548&lvl=coll_see ; https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=735&lvl=coll_see"),
 537: (None, None, "1re édition", "ENP notice de la deuxième édition indique explicitement 1ère édition parue en 1984 sous le titre Introduction aux probabilités, et Springer confirme la deuxième édition remaniée 2009, distincte. Tirage de l'exemplaire non déterminé; année/ISBN actuels conservés : https://catalogue1.biblio.enp.edu.dz/index.php?id=37181&lvl=notice_display ; https://link.springer.com/book/10.1007/978-3-540-68402-2"),
 622: (None, None, "1re édition", "EPFL Press, 2017, édition numéro 1 et EAN papier exact; numérique distinct : https://www.epflpress.org/produit/864/9782889151745/analyse-complexe"),
 624: (None, None, "1re édition", "EPFL Press, volume 2, 2004, édition numéro 1 et EAN papier exact. Ne pas extrapoler au volume 1 : https://www.epflpress.org/product/347/9782880745707/analyse-volume-2"),
 895: (None, None, "2e édition", "Cassini, 2e édition explicite avec ISBN papier exact, corroborée par Mostaganem et BnF. Dates 2005/2009 contradictoires dans les catalogues; année laissée NULL selon réserve 099 : https://cassini.fr/42-introduction-a-la-geometrie-hyperbolique-et-aux-surfaces-de-riemann.html ; https://catalogue.univ-mosta.dz/fst/index.php?id=843&lvl=coll_see"),
 912: (None, None, "1st edition", "Actes SISDEP 93, Springer indique édition numéro 1 et identifie l'édition originale 1993, distincte de la réimpression et du numérique 2012; ISBN physique déjà confirmé revue 028. Ne pas déduire d'autres informations des numéros de conférence : https://link.springer.com/book/10.1007/978-3-7091-6657-4"),
 951: (None, 2008, None, "BnF dépôt légal 2008, exact ISBN imprimé, nouvelle corroboration ONIX distributeur i6doc indique date de première publication du titre ET publication format 01/04/2008, ISBN exact. Catalogue Relizane donne 2007 sans distinction de tirage; année bibliographique 2008 et aucun tirage attribué : https://catalogue.bnf.fr/ark:/12148/cb420330483 ; https://i6doc.com/fr/book/?gcoi=28001100187170 ; https://catalogue.univ-relizane.dz/bc/opac_css/index.php?dcote=27&id=27&lvl=section_see"),
 1045: (None, 1999, None, "Éditeur Ellipses exact ISBN 1999, recension contemporaine Publimath corroborée par nouvelle notice ENP (2 exemplaires papier) et non la date d'un vendeur isolé 2000, revue 101. Notices 61/2035 distinctes; année bibliographique seulement : https://www.editions-ellipses.fr/fr/accueil/11627-modelisation-a-l-oral-de-l-agregation-calcul-scientifique-9782729859312.html ; https://publimath.fr/mcs99012/ ; https://catalogue1.biblio.enp.edu.dz/index.php?id=3603&lvl=notice_display"),
 1712: (None, 2020, None, "Revue 005 ISBN numérique exact associé à la citation CYU ScholarVox; eKnos catalogue d'abonnement indique 25/02/2020 et exact ISBN numérique, Perlego indique PDF 2020 et distingue ISBN papier 9782340036727. Aucun transfert de date papier : https://www.eknos.fr/accueil/10504/produit/-44-problemes-olympiens-de-mathematiques-de-la-mpsi-a-l-agregation-9782340054127.html ; https://www.perlego.com/fr/book/3241641/44-problmes-olympiens-de-mathmatiques-de-la-mpsi-lagrgation-pdf ; https://www.editions-ellipses.fr/fr/accueil/379-44-problemes-olympiens-de-mathematiques-de-la-mpsi-a-l-agregation-9782340036727.html"),
 2037: (None, None, "1re édition", "Mila catalogue physique 2009 même ISBN et mention 1ed explicite; EDP catalogue actuel indique première édition, ISBN papier inchangé mais date de vente 2023. Ne pas changer année bibliographique 2009 confirmée : https://cl.univ-mila.dz/index.php?dcote=&id=33&lcote=0&location=8&lvl=section_see&main=&nbr_lignes=8702&nc=0&page=173&plettreaut=&ssub= ; https://laboutique.edpsciences.fr/produit/48/9782759807000/optimisation-et-analyse-convexe"),
 2561: ("9782130392644", None, None, "Bibliothèque physique de l'agrégation jury session 2007 (archive Rennes), tome I 1987 PUF, unique volume I distinct des notices tome II 484/2562; revue 090, ENSMA et Mostaganem concordent : https://bibliotheque.ensma.fr/index.php?id=10763&lvl=author_see ; https://catalogue.univ-mosta.dz/bc/index.php?lvl=more_results&mode=keyword&tags=ok&user_query=analyse+fonctionnelle+appliqu%C3%A9e"),
 2564: ("9782225826320", None, None, "Bibliothèque physique jury session 2007 (archive Rennes), Masson 1992, exemplaires ISAE-ENSMA et Tizi-Ouzou exacts (revue 084); ne pas transférer à recommandation 184 : https://bibliotheque.ensma.fr/index.php?id=1573&lvl=author_see ; https://www.ummto.dz/fgei/opac-fgei/index.php?id=1973&lvl=coll_see"),
 2766: ("9782225821042", None, None, "Bibliothèque physique jury session 2007 (archive Rennes), Masson 1990; Saïda exact print ISBN, Mollat/Electre exact ISBN cartonné et INRAE même titre/année (revue 086). 224/1850 restent distinctes, préfacier non modifié : https://adminbuc.univ-saida.dz/opac_css/index.php?id=24993&lvl=notice_display ; https://www.mollat.com/livres/1419682/rene-lalement-logique-reduction-resolution ; https://belinrae.inrae.fr/index.php?id=217673&lvl=notice_display"),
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
    assert data['version']==340 and len(data['books'])==2320 and len(data['sources'])==3221
    assert sum(b['isbn'] is None for b in data['books'])==1723
    assert sum(b['publication_year'] is None for b in data['books'])==1331
    assert sum(b['edition_label'] is None for b in data['books'])==1966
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
