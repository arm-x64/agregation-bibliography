#!/usr/bin/env python3
"""Regenerate reviewed ISBN-only additions from the exact published checkpoint 338."""
import csv, hashlib, json, re, sys
from pathlib import Path
SHA = "95de4541d91c66a848f67d0229ad5534f59e6ca686b1d351a19fa2763fb3565c"
FIELDS = ["book_id","title","subtitle","authors","publisher","publication_year",
          "edition_label","volume","isbn","subject","proposed_isbn","proposed_publication_year",
          "proposed_edition_label","evidence"]
ISBN = {
 608: ("9780387984063", "Jury 2026 imprimé, année bibliographique 1998 et 2e édition (revue 087); KAIST exemplaire daté, éditeur distingue le souple corrigé 2009 de l'original : https://library.kaist.ac.kr/search/ctlgSearch/posesn/view.do?bibctrlno=260417&se=b0&ty=B ; https://link.springer.com/book/10.1007/978-3-642-03311-7 ; 2653 sans date non modifié"),
 843: ("9780262161978", "Jury 2026 1 exemplaire imprimé; publication originale 2000, exemplaire relié Wellcome/notice MARC, souple ultérieur : https://wellcomecollection.org/works/zyy4kzjt ; https://lib.huflit.edu.vn/en/tai-lieu/16923 ; https://mitpress.mit.edu/9780262528177/computational-molecular-biology/"),
 850: ("9780387961316", "Jury 2026 1 exemplaire imprimé, date originale 1985 déjà corroborée (revue 081); éditeur identifie relié 1985 à distinguer du souple 2012, KIT identifie même édition physique 1985 avec ISBN US et variante européenne; ISBN canonique éditeur : https://link.springer.com/book/10.1007/978-1-4612-1098-6 ; https://katalog.bibliothek.kit.edu/bib/11812"),
 932: ("9780198533757", "Jury imprimé, Oxford 1997; notice MARC Harvard et exemplaire KAIST de l'édition physique 1997 : https://openlibrary.org/show-records/harvard_bibliographic_metadata/20220215_023.bib.mrc%3A110423415%3A1504 ; https://library.kaist.ac.kr/search/ctlgSearch/posesn/view.do?bibctrlno=143197&se=b0&ty=B"),
 1240: ("9782729850548", "Malle physique de Lyon 2010, cote 515.2 GUE; édition 2009, éditeur et catalogue imprimé concordants : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://www.editions-ellipses.fr/fr/accueil/5097-suites-series-integrales-cours-et-exrercices-corriges-niveau-l2-9782729850548.html ; https://catalogue.univ-mosta.dz/fsei/index.php?id=379&lvl=coll_see"),
 1278: ("9782100049189", "Malle physique de Lyon 2010, cote 516.07 MON, année 2000 explicitement imprimée dans la référence; deux catalogues universitaires confirment 2e édition : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://www.ummto.dz/fgei/opac-fgei/index.php?id=12293&lvl=notice_display ; https://pmb.univ-batna2.dz/opac_css/index.php?id=2331&lvl=notice_display"),
 1282: ("9782100075669", "Malle physique de Lyon 2010, cote 512.07 MON, 4e édition 2004 explicitement citée; deux catalogues universitaires concordent : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://catalogue.univ-mosta.dz/fst/index.php?id=606&lvl=notice_display ; https://bib.univ-bba.dz/opac_css/index.php?id=731&lvl=coll_see ; ne pas assimiler l'impression 2005"),
 1328: ("9782729808440", "Malle physique de Lyon 2010, cote 510.7 VID, éditeur 2001 et catalogue imprimé concordants : http://agregmaths.free.fr/doc/divers/malle%20lyon.pdf ; https://www.editions-ellipses.fr/fr/accueil/10046-groupe-circulaire-rotations-et-quaternions-capes-et-agregation-de-mathematiques-9782729808440.html ; https://adminbuc.univ-saida.dz/opac_css/index.php?id=22244&lvl=notice_display"),
 1817: ("9782212137002", "Bibliographie source PDF p.10 lien direct catalogue ENS Rennes (16641, notice non accessible pendant cette revue); édition programmes 2013, roster complet de l'éditeur et des auteurs Inria, notice ESI imprimée exacte : https://bibliopac.ens-rennes.fr/cgi-bin/koha/opac-detail.pl?biblionumber=16641 ; https://www.editions-eyrolles.com/livre/informatique-pour-tous-en-classes-preparatoires-aux-grandes-ecoles ; https://toccata.gitlabpages.inria.fr/toccata/publications/2013-book_bib.html ; https://elibrary.esi-sba.dz/opac_css/index.php?id=771&lvl=notice_display"),
 1940: ("9782340100497", "Bibliothèque IREMS, cote physique 03.5 FRA 25, 2e édition 2025 explicite; ISBN papier distinct de 9782340102743 numérique dans catalogue éditeur : https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral ; https://www.editions-ellipses.fr/fr/accueil/15746-loral-en-poche-agregation-interne-de-mathematiques-2e-edition-9782340100497.html ; 1708 sans date non modifié"),
 2569: ("9783540423416", "Bibliothèque de l'agrégation jury session 2007 (archive Rennes), édition originale 2001 attestée 2019 p.71 et bibliographie LSV; deux catalogues imprimés : https://www.devenirenseignant.gouv.fr/media/8945/download#page=71 ; https://lsv.ens-paris-saclay.fr/Presentation/rapport_2006-09.pdf#page=117 ; https://pmb.univ-batna.dz/opac_bcu/index.php?id=14907&lvl=notice_display ; https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=46691&lvl=author_see"),
 2636: ("9782840741145", "Bibliothèque de l'agrégation jury 2007 (archive Rennes) et édition 1995 confirmée par jury 2019 p.75; ISAE-ENSMA exemplaire imprimé, auteurs/éditeur/date concordants : https://www.devenirenseignant.gouv.fr/media/8945/download#page=75 ; https://bibliotheque.ensma.fr/index.php?id=149&lvl=publisher_see ; https://catalogue.univ-mosta.dz/bc/index.php?id=3221&lvl=notice_display"),
 2909: ("9782020135719", "Bibliothèque de l'agrégation jury 2007 (archive Rennes), édition française Seuil 1995 confirmée par jury 2019 p.90; BnF ISBN-10 202013571X imprimé et Publimath ISBN13 équivalent, Girard présentateur sans modification des crédits : https://www.devenirenseignant.gouv.fr/media/8945/download#page=90 ; https://catalogue.bnf.fr/ark%3A/12148/cb35764538j ; https://publimath.fr/avm95039/"),
}
def body(value):
    clean = re.sub(r"[^0-9X]", "", (value or "").upper())
    return ("978"+clean[:9]) if len(clean)==10 else clean[:12] if len(clean)==13 else None
def valid13(value):
    return bool(re.fullmatch(r"97[89][0-9]{10}", value)) and sum(
        int(c)*(1 if i%2==0 else 3) for i,c in enumerate(value))%10==0
def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SHA
    data = json.loads(raw)
    assert data["version"] == 338 and len(data["books"]) == 2320
    assert len(data["sources"]) == 3221
    assert sum(b["isbn"] is None for b in data["books"]) == 1740
    assert sum(b["publication_year"] is None for b in data["books"]) == 1331
    assert sum(b["subject"] is None for b in data["books"]) == 64
    books = {b["book_id"]:b for b in data["books"]}
    used = {body(b["isbn"]) for b in books.values() if b["isbn"] is not None}
    rows=[]
    for i,(proposed,evidence) in sorted(ISBN.items()):
        b=books[i]
        assert b["subject"] is not None and b["authors"] and b["publisher"] and b["publication_year"]
        refs="; ".join(f"{r['source_filename']}:{r['row']}" for r in data["sources"] if r["book_id"]==i)
        assert refs and b["isbn"] is None and valid13(proposed) and body(proposed) not in used
        used.add(body(proposed))
        rows.append(dict({k:b[k] for k in FIELDS[:10]},proposed_isbn=proposed,
                         proposed_publication_year=b["publication_year"],
                         proposed_edition_label=b["edition_label"],evidence="Citation existante: "+refs+" ; "+evidence))
    with Path(sys.argv[2]).open("w",newline="",encoding="utf-8") as f:
        writer=csv.DictWriter(f, fieldnames=FIELDS,lineterminator="\n")
        writer.writeheader(); writer.writerows(rows)
    canonical="\n".join("\t".join("" if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows),hashlib.sha256(canonical).hexdigest())
    print("ISBN:",len(ISBN),"year:",0,"edition:",0)
if __name__=="__main__":
    main()
