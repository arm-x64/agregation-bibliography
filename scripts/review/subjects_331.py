"""Produce reviewed 331 decisions from the exact 330 candidate CSV.
No fuzzy matching or edition/ISBN correction. The explicit book IDs were reviewed
against their titles and volume labels in the restored catalogue.
"""
import csv
import hashlib
import sys
from pathlib import Path

GROUPS = {
    'Algèbre linéaire': [669,542,543,754,1509,904,916,887,762,460,461,849],
    'Analyse complexe': [622,1599,1019,1529],
    'Analyse fonctionnelle': [3038,484,570,950,800,1016,1075,761,458,951,722,1617],
    'Analyse numérique': [651,2407,3057,2488],
    'Probabilités': [828,1051,763,2414,537,733,947,1694,805,554,2471,675,2996,552,729],
    'Géométrie différentielle': [833,776,792],
    'Théorie des nombres': [1042,611],
    'Mesure et intégration': [679],
    'Topologie': [455,652],
    'Algèbre linéaire; géométrie': [791,779,671],
    'Analyse numérique; optimisation': [581],
    'Mesure et intégration; probabilités': [3204,676],
    'Probabilités; statistique mathématique': [1038,1039,589,2429,564,2448],
    'Topologie; analyse fonctionnelle': [689,941],
    'Analyse numérique; équations différentielles': [2427],
}


def main():
    with open(sys.argv[1], newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        candidates = {int(r['book_id']): r for r in reader}
        fields = reader.fieldnames + ['proposed_subject', 'evidence']
    decisions = {}
    for subject, ids in GROUPS.items():
        for book_id in ids:
            assert book_id not in decisions
            source = candidates[book_id]
            assert not source['subject'] and source['isbn'] and source['authors']
            witness = source['title'] + (' — ' + source['volume'] if source['volume'] else '')
            decisions[book_id] = dict(source, proposed_subject=subject,
                evidence='Titre/volume du catalogue 330 : ' + witness)
    rows = [decisions[i] for i in sorted(decisions)]
    with Path(sys.argv[2]).open('w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fields, lineterminator='\n')
        writer.writeheader()
        writer.writerows(rows)
    data = '\n'.join('\t'.join(r[k] for k in fields) for r in rows).encode()
    print(len(rows), hashlib.sha256(data).hexdigest())
    for subject, ids in GROUPS.items():
        print(len(ids), subject)


if __name__ == '__main__':
    main()
