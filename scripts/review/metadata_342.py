#!/usr/bin/env python3
"""Regenerate the reviewed missing fields from published checkpoint 341."""
import csv, hashlib, json, re, sys
from pathlib import Path
SHA = "53741ce73b56b42cfcddc2bf9b899f44a7557fc58a86072a237ea266a8c666cd"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
# Each value: newly supplied ISBN, year, edition label, or None to retain existing field; evidence.
DECISIONS = {
 1696: ("9782340044890", None, None, "CY lien ebook ScholarVox docid88912698 et ISBN numérique exact, Ellipses 3e 2020, Perlego PDF; papier distinct 9782340042377 : https://www.editions-ellipses.fr/fr/accueil/10758-probabilites-et-statistiques-pour-le-capes-externe-et-lagregation-interne-de-mathematiques-3e-edition-9782340042377.html ; https://www.perlego.com/fr/book/3240955/probabilits-et-statistiques-pour-le-capes-externe-et-lagrgation-interne-de-mathmatiques-3e-dition-pdf"),
 1706: ("9782340100305", None, None, "CY couverture ebook fichier ISBN numérique exact; Ellipses deuxième édition, Decitre eBook, papier distinct 9782340096257; aucune année déduite : https://www.editions-ellipses.fr/fr/accueil/15574-29369-les-mathematiques-du-capes-ecrit-et-oral-2e-edition-9782340096257.html ; https://www.decitre.fr/ebooks/les-mathematiques-du-capes-9782340100305_9782340100305_10023.html"),
 1707: ("9782340057012", None, None, "CY lien ebook et fichier de couverture exact; Ellipses et Perlego PDF. 1005 ISBN papier distinct; crédits inchangés bien que Lhabouz figure chez éditeur : https://www.editions-ellipses.fr/fr/accueil/3543-13866-lecons-pour-lagregation-de-mathematiques-preparation-a-loral-9782340030183.html ; https://www.perlego.com/fr/book/3241864/leons-pour-lagrgation-de-mathmatiques-prparation-loral-pdf"),
 1709: ("9782340073654", None, None, "CY lien ebook, titre exact Ellipses 2022 et ISBN Numilog exact; papier 9782340069756 sur 1927 (IREMS) dans ce même lot, supports distincts : https://www.editions-ellipses.fr/fr/accueil/14447-reviser-les-bases-pour-lagregation-de-mathematiques-concours-externe-interne-et-special-docteur-9782340069756.html ; https://www.numilog.com/1426173/reviser-les-bases-pour-l-agregation-de-mathematiques.ebook"),
 1710: ("9782759823932", None, None, "CY couverture identifie ISBN numérique exact, EDP PDF distinct EPUB et Perlego PDF exact; papier séparé : https://laboutique.edpsciences.fr/produit/1091/9782759823932/themes-pour-l-agregation-de-mathematiques ; https://www.perlego.com/fr/book/3056695/thmes-pour-lagrgation-de-mathmatiques-2e-dition-pdf"),
 1711: ("9782340044906", None, None, "CY lien ScholarVox même doc ID 88912702, Numilog PDF exact. Aucun ISBN papier attribué : https://univ-senegal.scholarvox.com/catalog/book/88912702 ; https://www.numilog.com/1230440/cours-particuliers-de-mathematiques-pour-l-agregation-interne.ebook"),
 1701: ("9782759823789", None, None, "CY lien numérique ScholarVox docid88870482, second édition 2019, eISBN exact indexé, papier 9782759823390 distinct; EDP PDF exact et copyright Cairn : https://uiz.scholarvox.com/catalog/book/docid/88870482?searchterm=Rombaldi%2C+Jean-Etienne ; https://laboutique.edpsciences.fr/produit/1082/9782759823789/elements-d-analyse-reelle ; https://stm.cairn.info/article/EDP_ROMBA_2019_01_0000a/pdf?lang=fr#page=3"),
 1720: ("9782759801800", None, None, "CY couverture ebook exacte, ScholarVox même doc ID 88910773 et eISBN, EDP PDF distinct papier 9782868838834 : https://univ-senegal.scholarvox.com/catalog/book/88910773?_locale=en ; https://laboutique.edpsciences.fr/produit/166/9782759801800/geometrie"),
 462: ("9780486682525", None, None, "Jury 2026 1 exemplaire; édition Dover 1994 (et non Saunders 1971), éditeur et CiNii; revue 087. 2544 archive et 309 titre générique restent distincts : https://store.doverpublications.com/products/9780486682525 ; https://ci.nii.ac.jp/ncid/BB20440481?l=en"),
 610: ("9782100054121", None, None, "Jury 2026 citation scindée explicitement : une copie 2ème année MP, PC, PSI, volume actuel. BnF ISBN10 2100054120 et Grenoble ISBN13 exact, titre complet, 2001; ne pas assimiler 1re année 609 ni recopier sur 2656, crédits inchangés : https://catalogue.bnf.fr/ark:/12148/cb376463950 ; jury 2019 p.77 ISBN exact https://media.devenirenseignant.gouv.fr/file/int/74/8/Rj-2019-agregation-interne-maths_1177748.pdf#page=77 ; https://bm-grenoble.fr/detailstatic.aspx?RSC_BASE=SYRACUSE&RSC_DOCID=450190"),
 848: ("9783540407140", None, None, "Jury 2026 1 exemplaire; édition anglaise Springer 2004 reliée seule (souple et numérique 2009), UPC exemplaire exact, distincte de l'original russe 2001. 131 recommandation reste distincte : https://link.springer.com/book/10.1007/978-3-642-03980-5 ; ISBN explicite dans jury 2017 p.60 et 2019 p.86 : https://interne.agreg.org/data/uploads/rapports/ai2017.pdf#page=60 ; https://media.devenirenseignant.gouv.fr/file/int/74/8/Rj-2019-agregation-interne-maths_1177748.pdf#page=86 ; https://www.iri.csic.es/people/thomas/Collection/details/8149.html"),
 1925: ("9782340105539", None, None, "IREMS catalogue physique original HTML cote 02.3 FON 25, auteur·s et annales 2020–2025 exacts, Ellipses 2025 et Eyrolles papier; autres recommandations 1095 et 2001 non modifiées : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges ; https://www.editions-ellipses.fr/fr/accueil/16000-maths-agregation-annales-corrigees-et-commentees-concours-2020-2025-9782340105539.html ; https://www.eyrolles.com/Entreprise/Livre/maths-agregation-interne-annales-corrigees-et-commentees-concours-2020-2025-9782340105539/"),
 1926: ("9782340105683", None, None, "IREMS catalogue physique original HTML cote 02.3 ROU 25; Ellipses 2025 ISBN papier confirmé BnF, numérique distinct 9782340107236. 1094/1989 recommandations restent distinctes : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges ; https://www.editions-ellipses.fr/fr/accueil/16014-agregation-de-mathematiques-10-ans-d-annales-avec-corriges-detailles-de-questions-fondamentales-9782340105683.html ; https://catalogue.bnf.fr/ark:/12148/cb48589128x"),
 1927: ("9782340069756", None, None, "IREMS catalogue physique original HTML cote 02.3 ROU 22, Ellipses édition 2022, ISBN papier distinct de 9782340073654 numérique (Perlego distingue supports); autres 1709/1990 inchangées : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges ; https://www.editions-ellipses.fr/fr/accueil/14447-reviser-les-bases-pour-lagregation-de-mathematiques-concours-externe-interne-et-special-docteur-9782340069756.html ; https://www.perlego.com/fr/book/3724099/rviser-les-bases-pour-lagrgation-de-mathmatiques-concours-externe-interne-et-spcial-docteur-pdf"),
 1941: ("9782383952381", None, None, "IREMS cote physique 03.51 PRU 25, éditeur Cépaduès 2025 et dépôt légal BnF exact; 1996 recommandation inchangée : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.cepadues.com/livres/sciences/mathematiques/1839-33-lecons-dalgebre-pour-lagregation-interne-de-mathematiques-oral-1-9782383952381.html ; https://nouveautes-editeurs.bnf.fr/accueil?id_declaration=10000001259977"),
 1942: ("9782383952466", None, None, "IREMS cote physique 03.54 PRU 25, titre et ISBN analyse (pas algèbre malgré fragment URL de l'éditeur), Cépaduès et BnF exacts 2025. 1999 recommandation inchangée : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.cepadues.com/livres/sciences/mathematiques/1847-33-lecons-dalgebre-pour-lagregation-interne-de-mathematiques-oral-1-9782383952466.html ; https://nouveautes-editeurs.bnf.fr/accueil?id_declaration=10000001263125"),
 1944: ("9782100795567", None, None, "IREMS cote physique 03.5 LES 20, quatre auteurs et titre Dunod 2020; Hachette ISBN papier et Publimath corroborent, roster préservé selon revue 048, 341/1728/2387 restent distinctes : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.hachette.fr/livre/131-developpements-pour-loral-9782100795567/ ; https://publimath.fr/mcs20001/"),
 1949: ("9782340022904", None, None, "IREMS cote physique 03.54 BER 18, édition Ellipses 2018 attestée par l'éditeur et Mollat/Electre, format numérique 9782340087828 et nouvelle édition 2024 distincts. 2998 recommandation inchangée : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.editions-ellipses.fr/fr/accueil/1411-analyse-pour-l-agregation-de-mathematiques-40-developpements-9782340022904.html ; https://www.mollat.com/livres/2188379/julien-bernis-analyse-pour-l-agregation-de-mathematiques-40-developpements"),
 1956: ("9782100498314", None, None, "IREMS cote 03.5 NOU 06, édition Dunod 2006 distincte du titre 2001; Mollat/Electre date exacte et ISBN papier, bibliothèque Béjaïa ISBN10 2100498312 et titre exact. 1283/3044/2447 restent distinctes : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.mollat.com/livres/1415312/ivan-nourdin-agregation-de-mathematiques-epreuve-orale-68-themes-pour-se-preparer-efficacement ; https://univ-bejaia.dz/images/2021/ouvrages.pdf#page=113"),
 1957: ("9782100056682", None, None, "IREMS cote 03.5 NOU 02 mais citation datée 2001; catalogue Batna et Decitre exact ouvrage imprimé Dunod 2001; édition 2006 distincte, aucune date de tirage inférée, 2447 date/titre contradictoires laissé vide : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://pmb.univ-batna2.dz/opac_css/index.php?id=1972&lvl=author_see ; https://www.decitre.fr/livres/lecons-d-analyse-probabilites-algebre-et-geometrie-9782100056682.html"),
 1961: ("9782729857073", None, None, "IREMS cote physique 03.54 MAD 97, Ellipses titre et ISBN 1997 exacts, ENP deux exemplaires papier et même année; distingué de Développements 1691 et références undatées : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.editions-ellipses.fr/fr/accueil/6723-lecons-d-analyse-preparation-a-l-oral-de-l-agregation-de-mathematiques-9782729857073.html ; https://catalogue1.biblio.enp.edu.dz/index.php?id=4004&lvl=notice_display"),
 1962: ("9782130486923", None, None, "IREMS cote physique 02.3 MEU 97, seul tome de 1997 (les volumes suivants de 1998 ont autres ISBN). UMMTO exact titre/ISBN imprimé 1997, AbeBooks 1997 tome 1; vendeurs donnent aussi 1998 même ISBN, sans modification de l'année : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.ummto.dz/fgei/opac-fgei/index.php?id=12540&lvl=notice_display ; https://www.abebooks.fr/9782130486923/Agr%C3%A9gation-interne-math%C3%A9matiques-tome-1-2130486924/plp"),
 2040: ("9783540412793", None, None, "IREMS catalogue original HTML cote 03.38 RUG 01, matériel papier établi malgré ancienne réserve 030. Springer broché de l'édition copyright 2001 (parution décembre 2000) et Ammareal exemplaire ancien bibliothèque, contemporain compte-rendu 2001; conserver année, credits et autres sources : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges ; https://link.springer.com/book/9783540412793 ; https://www.ammareal.fr/livre/1556477-mathematiques-en-situation-issues-de-l-epreuve-de-modelisation-de-l-agregation"),
 2565: ("9782225840012", None, None, "Bibliothèque physique de l'agrégation jury session 2007 (archive Rennes), édition originale Masson 1994 confirmée par ENSMA et UMMTO. Réimpression Dunod 1997 même ISBN, aucune date de tirage inférée; recommandations 1840 restent distinctes : https://bibliotheque.ensma.fr/index.php?id=1573&lvl=author_see ; jury 2019 p.71 ISBN exact https://media.devenirenseignant.gouv.fr/file/int/74/8/Rj-2019-agregation-interne-maths_1177748.pdf#page=71 ; https://www.ummto.dz/fgei/opac-fgei/index.php?id=9461&lvl=notice_display"),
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
    assert data['version']==341 and len(data['books'])==2320 and len(data['sources'])==3221
    assert sum(b['isbn'] is None for b in data['books'])==1717
    assert sum(b['publication_year'] is None for b in data['books'])==1328
    assert sum(b['edition_label'] is None for b in data['books'])==1960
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
