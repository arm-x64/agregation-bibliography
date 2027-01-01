"""Produce reviewed checkpoint 333 classifications from the exact 332 projection.
Each explicit ID has been reviewed against its title, subtitle and volume.
No inferred editions or ISBNs; the other fields are copied as identity guards.
"""
import csv
import hashlib
import json
import sys
from pathlib import Path

SOURCE_SHA256 = "200c49da2e54359f488dc7f859582a82fb2295c9bd1a15e1be23fe740ecca7af"
FIELDS = ["book_id", "title", "subtitle", "authors", "publisher", "publication_year",
          "edition_label", "volume", "isbn", "subject", "proposed_subject", "evidence"]

GROUPS = {
    "Algèbre": [602,607,786,787,803,819,820,821,822,824,825,834,840,858,863,875,891,913,918,934,939,943,
                1025,1036,1037,1073,1080,1081,1083,1477,1496,1502,1513,1538,1543,1556,1557,1562,1608,1609,1610,1613,1640,
                1661,1662,1663,1669,1941,1958,1971,1972,1976,1981,1985,1996,2003,2202,2203,2204,2389,2396,2457,2466,
                2472,2475,2476,2499,2541,2553,2560,2574,2620,2623,2624,2673,2688,2714,2719,2727,2750,2751,2781,
                2787,2788,2796,2797,2815,2827,2828,2832,2833,2845,2853,2858,2870,3029,3093,3094],
    "Algèbre linéaire": [120,794,882,914,994,1021,1564,1901,2016,2071,2489,2495,2542,2543,2604,2605,2619,2701,2702,
                        2767,2768,2948],
    "Algèbre linéaire; calcul matriciel": [688],
    "Algèbre; polynômes": [131,848],
    "Algèbre; anneaux": [1034,2697],
    "Algèbre commutative": [3095,3096],
    "Algèbre; théorie des corps": [879,1084,2959,2962],
    "Algèbre; groupes de Lie": [1571,3043],
    "Théorie des groupes": [790,933,1026,1035,1043,1630,1649,2070,2698,2800],
    "Algèbre; calcul formel": [359,388,827,903,968,982,1006,1032,1049,3150,3153],
    "Algèbre; codes correcteurs": [126,836],
    "Algèbre; cryptographie": [808],
    "Algèbre; géométrie": [137,297,465,466,547,549,599,823,859,880,1022,1048,1072,1627,1668,1686,1687,1714,1715,
                         1891,1905,2005,2022,2075,2390,2493,2549,2550,2556,2559,2728,2729,2782,2810,2831,2854,
                         2878,2934,2936,3084,3092],
    "Algèbre; analyse": [587,1601,1917,2513],
    "Algèbre; probabilités": [1011,1671,1688,1716],
    "Algèbre; théorie des nombres": [272,1059,3152],
    "Théorie des ensembles": [641,2674],
    "Théorie des nombres": [920,921,945,1067,1984,2212,2544,2747,2888,2899,2901,2918,2953,1979],
    "Théorie des nombres; cryptographie": [963],
    "Géométrie": [66,389,476,811,837,895,925,930,931,946,952,1070,1082,1632,1648,1720,1902,1963,
                 2018,2020,2065,2084,2399,2404,2415,2431,2451,2502,2503,2504,2508,2511,2514,2519,
                 2579,2580,2581,2582,2583,2693,2694,2696,2717,2718,2772,2790,2794,2819,2843,2908,2919,2926,
                 3083,3105,3107,3108,3109,3110],
    "Géométrie; algorithmique": [524,832,850],
    "Géométrie projective": [1069,3113],
    "Géométrie algébrique": [2695],
    "Géométrie différentielle": [2765],
    "Analyse; géométrie": [445,862,2393,2398,2857],
    "Analyse; géométrie différentielle": [54],
    "Analyse": [642,796,801,815,816,817,818,845,846,864,865,881,902,909,910,923,932,935,936,937,944,1010,1050,1085,
                1476,1504,1545,1558,1559,1563,1570,1574,1611,1612,1624,1647,1670,1673,1675,1676,1677,1681,1689,
                1691,1697,1717,1718,1722,1887,1892,1914,1936,1942,1949,1960,1961,1964,1973,1977,1997,1999,2002,2004,
                2021,2028,2074,2091,2198,2199,2200,2201,2394,2395,2397,2400,2405,2406,2418,2422,2426,
                2432,2433,2465,2473,2485,2500,2501,2538,2539,2554,2555,2617,2618,2661,2662,2672,2675,2689,2690,
                2708,2709,2710,2720,2725,2726,2730,2746,2778,2783,2784,2809,2823,2824,2825,2826,2829,2830,2848,2849,
                2851,2859,2860,2869,2881,2889,2890,2910,2911,2917,2929,2941,2991,2992,2998,3010,3024,3025,3026,
                3037,3039,3040,3126,3127,3132],
    "Analyse; séries entières": [878],
    "Analyse; groupes de Lie": [67,646,2679],
    "Analyse; fonctions harmoniques": [442],
    "Analyse; équations différentielles": [344,655,861,1522,2392,2687,2856],
    "Analyse; probabilités": [1003,1054,1692,1719,2423,3012],
    "Analyse réelle": [789,797,798,799,1701,1898,2468,2491,2595,2596,2685,2806,2807,2808,3121],
    "Analyse réelle; analyse complexe": [892,894,1577,2872,2940],
    "Analyse complexe": [835,899,919,953,1062,1076,2210,2914,2964,3008,3042,3049,3142],
    "Analyse complexe; équations différentielles": [940],
    "Analyse fonctionnelle": [743,873,893,1594,2068,2512,2540,2561,2562,2566,2744,2779,2873,3036,3133,3134],
    "Analyse fonctionnelle; calcul différentiel": [2716],
    "Analyse de Fourier": [1018,1052,1053,1077,1486,1606,1623,2208,2209,2668,2752,2761,2995],
    "Analyse harmonique": [2753,3034],
    "Analyse; séries trigonométriques": [3067],
    "Analyse numérique": [857,2211,2507,3004,3169],
    "Analyse numérique; optimisation": [962,1480,1600,3021,3027],
    "Analyse numérique; équations différentielles": [1604,2650],
    "Mesure et intégration": [1001,1593,2069,2597,2645,2722,2777,3006,3052],
    "Mesure et intégration; analyse de Fourier": [955,2670,3035],
    "Mesure et intégration; probabilités": [3001,3016,3022,3176],
    "Mesure et intégration; topologie": [3137],
    "Calcul différentiel": [1063,1576,1628,2205,2417,2612,3031,3053,3118,3125],
    "Calcul différentiel; formes différentielles": [557,2610],
    "Calcul différentiel; calcul intégral": [2686,3062],
    "Calcul différentiel; équations différentielles": [908,965,2207,2883],
    "Équations différentielles; calcul intégral": [425,477,2791],
    "Équations différentielles; systèmes dynamiques": [838,2844,3144],
    "Équations différentielles; algèbre linéaire": [3143],
    "Équations différentielles": [2915,3011,3061,3173],
    "Équations différentielles ordinaires": [2557,3005],
    "Équations différentielles; équations aux dérivées partielles": [406],
    "Équations aux dérivées partielles": [942,961,1679],
    "Topologie": [1060,2537,2594,2622,2676,2684,2776,3122],
    "Topologie algébrique": [3116],
    "Topologie; analyse": [814,860,897,1071,1521,1625,1913,2391,2855,3051,3058,3059],
    "Topologie; analyse réelle": [2715],
    "Topologie; analyse fonctionnelle": [907,1975,2712,2882,3041],
    "Probabilités": [809,970,974,988,989,990,992,1056,1057,1540,2049,2059,2060,2413,2430,2460,2470,2633,2681,2682,
                    2723,2812,2840,2841,2912,2920,2999,3045,3046,3178,3181,3189,3190],
    "Probabilités; processus stochastiques": [928,3187],
    "Statistique mathématique": [870,876,2861,2984,2985,3193],
    "Statistique": [810,877,967,3182],
    "Probabilités; statistique mathématique": [929,973,980,1041,1046,1680,1696,1889,2988,3185,3197,3199],
    "Combinatoire": [1074,1555,2894,3100,3101],
    "Mathématiques discrètes": [1031],
    "Informatique > Algorithmique": [949,1550,1560,1566,2487,2568,2632,2738,2755,2756,2884,2885,2886,3154,3155,3158],
    "Informatique > Langages formels et automates": [898],
    "Informatique > Décidabilité et calculabilité": [1549],
    "Informatique > Langages de programmation": [985],
    "Informatique > Programmation fonctionnelle": [2636],
    "Informatique > Compilation": [2215],
    "Logique mathématique": [2630,2631],
    "Logique": [1551,2214,2643,2766],
    "Cryptographie": [802,906,938,997],
    "Optimisation; contrôle optimal": [788],
    "Optimisation; algorithmique": [2642],
}

EXTRA_EVIDENCE = {
    898: "Catalogue universitaire de Chlef: https://bu.univ-chlef.dz/index.php/index.php?id=3663&lvl=notice_display&main=",
    1550: "Catalogue BnF: https://catalogue.bnf.fr/ark:/12148/cb42363501z ; éditeur: https://www.hachette.fr/livre/algorithmique-3eme-edition-cours-avec-957-exercices-et-158-problemes-9782100545261/",
    1074: "Bibliothèque du CIRM: https://bibli.cirm-math.fr/Record.htm?idlist=53&record=19296106124910143889",
}

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256, "not the exact verified projection of 332"
    catalogue = json.loads(raw)
    assert catalogue["version"] == 332
    assert len(catalogue["books"]) == 2320
    assert sum(b["subject"] is None for b in catalogue["books"]) == 1225
    candidates = {b["book_id"]: b for b in catalogue["books"]}
    decisions = {}
    for subject, ids in GROUPS.items():
        for book_id in ids:
            assert book_id not in decisions, book_id
            row = candidates[book_id]
            assert row["subject"] is None and row["authors"], (book_id, row)
            witness = " — ".join(str(row[k]) for k in ("title", "subtitle", "volume") if row[k])
            decisions[book_id] = dict(
                {k: row[k] for k in FIELDS[:-2]}, proposed_subject=subject,
                evidence="Titre/sous-titre/volume du catalogue 332 : " + witness +
                         (" ; " + EXTRA_EVIDENCE[book_id] if book_id in EXTRA_EVIDENCE else ""))
    rows = [decisions[i] for i in sorted(decisions)]
    with Path(sys.argv[2]).open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    data = "\n".join("\t".join("" if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()
    print(len(rows), hashlib.sha256(data).hexdigest())
    print("ISBN absents :", sum(r["isbn"] is None for r in rows))
    for subject, ids in GROUPS.items():
        print(len(ids), subject)

if __name__ == "__main__":
    main()
