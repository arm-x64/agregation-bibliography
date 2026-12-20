#!/usr/bin/env python3
"""Write data/review/authors/01.tsv (decisions for sql/data/07_reviewed_authors.sql).

Run from the repository root:  python3 scripts/python/author_batch_01.py
Read-only with respect to PostgreSQL: it only reads baseline.tsv and writes
01.tsv plus data/review/authors/crosscheck/batch_01_preview.tsv (old -> new).
Format of 01.tsv: book_id <TAB> proposed <TAB> evidence, no header. '?' defers a row.
Every group is limited to books whose title/credit was matched by hand; there is
no global substitution.
"""
import csv, os

BASE = 'data/review/authors'
base = {r['book_id']: r for r in csv.DictReader(
    open(f'{BASE}/baseline.tsv', encoding='utf-8'), delimiter='\t', quotechar='\x01')}

R = lambda a, b: list(range(a, b + 1))

# (proposed credit, evidence, [book_ids])
GROUPS = [
    ('Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX',
     'E. Ramis is Edmond Ramis (1918-1996), not Jean-Pierre; library records for Cours de mathematiques speciales, e.g. https://bibliotheques-numeriques.defense.gouv.fr/impression/document/fcd912fc-79b7-483c-8ead-ffa65e03a861',
     [12, 305, 323, 344, 1295, 1296, 1297, 1298, 1299, 1521, 1522, 1625, 1721, 3051]
     + R(858, 865) + R(2389, 2396) + R(2853, 2860)),
    ('Jean-Pierre RAMIS; André WARUSFEL',
     'Tout-en-un pour la licence; full names in 2009-2011 and Nantes bibliography https://www.math.sciences.univ-nantes.fr/~agreg/DocumentAgreg/Gpe-sym.pdf',
     [375, 413, 866, 867, 868, 1300, 1301, 2009, 2010, 2011]),
    ('Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS',
     'Oraux X-ENS; Nicole/Serge Gianella/Guy Nicolas are wrong; Sudoc https://theses.univ-nantes.fr/vufind/Record/PPN122208986/Details',
     [1340]),
    ('Serge FRANCINOU; Hervé GIANELLA',
     'Exercices de mathematiques pour l agregation, Algebre 1 is Francinou and Gianella; first names as in 1340 (Sudoc)',
     [1341]),
    ('Stéphane GONNORD; Nicolas TOSEL',
     'Thèmes d analyse pour l agrégation; Stéphane Gonnord, Nicolas Tosel (not Serge, A. or Norbert) https://nantilus.univ-nantes.fr/vufind/Record/PPN003927377/Excerpt?lng=en',
     [87, 689, 690, 1229, 1230, 1356, 1454, 1757, 1975, 2712, 2713, 3031, 3118]),
    ('Rached MNEIMNÉ',
     'Rached (not Rachid); single-author Mneimne titles, spelling per Rennes TD https://agreg-maths.univ-rennes1.fr/journal/2022/td_quaternions_dans_SL2_F3.pdf',
     [118, 811, 812, 1380, 1797, 2819, 3105]),
    ('Rached MNEIMNÉ; Frédéric TESTARD',
     'Groupes de Lie classiques; source 1571 gives Rached and Frédéric (Frank/Rachid in 1352 are errors)',
     [813, 1352, 1571, 2316]),
    ('Rached MNEIMNÉ; Alain DEBREIL', 'Source 1385 full credit; Rached spelling as above', [1385]),
    ('Roger MANSUY; Rached MNEIMNÉ', 'Algèbre linéaire, réduction des endomorphismes; R. Mansuy = Roger Mansuy (267, source 3 rows) ', [267, 794, 1470]),
    ('Denis SERRE', 'Les matrices (Dunod) is by Denis Serre; spellings Serre, Denis in 1316', [158, 159, 914, 1316, 1528, 1781]),
    ('Jean-Pierre SERRE', 'Cours d arithmétique / Représentations linéaires: Jean-Pierre Serre; spellings in 1527, 1631, 1984', [915, 1527, 1630, 1631, 1984, 2888]),
    ('Emil ARTIN', 'Algèbre géométrique / Gamma function: Emil Artin; source spelling Artin, Emil in 234', [234, 481, 482, 2559, 2973]),
    ('Michael ARTIN', 'Algebra, Prentice Hall: Michael Artin (ARTIN M. vs ARTIN E.)', [483, 2560]),
    ('Gustave CHOQUET', 'Cours d analyse / topologie / enseignement de la géométrie; spellings Choquet, Gustave in 3122, 1175', [578, 579, 1175, 2621, 2622, 3122]),
    ('Yvonne CHOQUET-BRUHAT', 'Distributions: Choquet-Bruhat Y. is a different person from Gustave Choquet', [580, 2337]),
    ('Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS',
     'Cours de mathématiques Dunod; 1260/1261 split Lelong-Ferrand into two people; siblings 2787-2791 give J. and J.M. initials',
     [389, 418, 425, 1260, 1261, 2278, 2519] + R(473, 477) + R(2787, 2791)),
    ('Jacqueline LELONG-FERRAND', 'Solo titles credited LELONG-FERRAND J.', [776, 777, 778, 2785, 2786]),
    ('Martine QUEFFÉLEC; Hervé QUEFFÉLEC', 'Analyse complexe et applications; full names in 296 (1019 typo Quefféllec, 3049 initials)', [296, 1019, 3049]),
    ('Antoine CHAMBERT-LOIR; Stéphane FERMIGIER', 'Exercices de mathématiques pour l agrégation; Stefane is a typo, Stéphane per Le Boudec bibliography https://perso.uclouvain.be/adrien.le-boudec/developpements.pdf', [1545]),
    ('Martin AIGNER; Günter M. ZIEGLER', 'Proofs from THE BOOK; full credit in 3147 and 3148', [3, 3147, 3148]),
    ('Thomas H. CORMEN; Charles E. LEISERSON; Ronald L. RIVEST; Clifford STEIN', 'Introduction à l algorithmique: standard credit order Cormen, Leiserson, Rivest, Stein', [192]),
]
DEFER = {
    136: 'Ramis alone, titles L3 / Algèbre: Edmond Ramis or Jean-Pierre Ramis cannot be decided from the row',
    137: 'Ramis alone, Algèbre et géométrie: Edmond Ramis or Jean-Pierre Ramis undecided',
    138: 'Ramis alone, Algèbre: Edmond Ramis or Jean-Pierre Ramis undecided',
    256: 'Cours de mathématiques pures et appliquées, Algèbre et géométrie: likely missing coauthor François Moulin (Le Boudec ref 25); check publisher page',
    599: 'Nguyen T.-H. first name not verified',
    1043: 'Credit DELCOURT J. but import spellings are De Konninck / Mercier: possible wrong book_source link, check sql/diagnostics',
    1361: 'Livres d exercices, Yves? Chambert-Loir: first name wrong (Antoine); titles unspecified so coauthor Fermigier unknown',
    3037: 'Spellings mix Lelong-Ferrand/Arnaudiès and Arnaudiès/Fraysse for Analyse tome 2: two different Dunod courses',
}

seen, out, prev = {}, [], []
for proposed, evidence, ids in GROUPS:
    for i in ids:
        k = str(i)
        assert k in base, f'book_id {i} not in baseline'
        assert k not in seen, f'book_id {i} in two groups'
        seen[k] = proposed
        out.append((k, proposed, evidence))
for i, why in DEFER.items():
    k = str(i)
    assert k in base and k not in seen
    out.append((k, '?', why))

os.makedirs(f'{BASE}/crosscheck', exist_ok=True)
with open(f'{BASE}/01.tsv', 'w', encoding='utf-8', newline='') as f:
    for k, p, e in sorted(out, key=lambda x: int(x[0])):
        assert '\t' not in p + e
        f.write(f'{k}\t{p}\t{e}\n')
with open(f'{BASE}/crosscheck/batch_01_preview.tsv', 'w', encoding='utf-8') as f:
    f.write('book_id\tcurrent\tproposed\ttitle\n')
    for k, p, e in sorted(out, key=lambda x: int(x[0])):
        f.write(f"{k}\t{base[k]['authors']}\t{p}\t{base[k]['title'][:70]}\n")
print(len(out), 'rows;', sum(1 for _, p, _ in out if p == '?'), 'deferred;',
      sum(1 for k, p, _ in out if p not in ('?', base[k]['authors'])), 'changed')
