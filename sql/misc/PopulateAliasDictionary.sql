WITH alias_groups (
    reference_book_id,
    canonical_name,
    aliases
) AS (
    VALUES
        (
            451,
            'Jean-Pierre Demailly',
            ARRAY[
                'Demailly',
                'DEMAILLY J.P.',
                'Demailly, Jean-Pierre',
                'J-P. Demailly',
                'J.-P. Demailly',
                'Jean-Pierre Demailly'
            ]
        ),
        (
            457,
            'Xavier Gourdon',
            ARRAY[
                'Gourdon',
                'X. Gourdon',
                'Xavier Gourdon'
            ]
        ),
        (
            1100,
            'Xavier Gourdon',
            ARRAY[
                'Gourdon',
                'X. Gourdon',
                'Xavier Gourdon'
            ]
        ),
        (
            156,
            'Jean-Pierre Serre',
            ARRAY[
                'J.-P. Serre',
                'Jean-Pierre Serre',
                'Serre',
                'SERRE J.P.',
                'Serre, Jean-Pierre'
            ]
        ),
        (
            157,
            'Jean-Pierre Serre',
            ARRAY[
                'J.-P. Serre',
                'Serre',
                'Serre, Jean-Pierre',
                'Serre; J.-P.'
            ]
        ),
        (
            1353,
            'Denis Serre',
            ARRAY[
                'D. Serre',
                'Denis Serre',
                'Serre, Denis'
            ]
        ),
        (
            944,
            'Denis Serre',
            ARRAY[
                'Serre',
                'SERRE D.',
                'Serre, Denis'
            ]
        ),
        (
            480,
            'Grégoire Allaire',
            ARRAY[
                'Allaire',
                'ALLAIRE G.',
                'G. Allaire',
                'Grégoire Allaire'
            ]
        ),
        (
            149,
            'Walter Rudin',
            ARRAY[
                'Rudin',
                'RUDIN W.',
                'W. Rudin',
                'Walter Rudin'
            ]
        ),
        (
            924,
            'Walter Rudin',
            ARRAY[
                'Rudin',
                'RUDIN W.',
                'Rudin, Walter'
            ]
        ),
        (
            1312,
            'Walter Rudin',
            ARRAY[
                'Rudin',
                'W. Rudin',
                'Walter Rudin'
            ]
        ),
        (
            470,
            'François Rouvière',
            ARRAY[
                'F. Rouvière',
                'François Rouvière',
                'Rouvière',
                'ROUVIÈRE F.',
                'Rouvière, François'
            ]
        ),
        (
            147,
            'François Rouvière',
            ARRAY[
                'F. Rouvière',
                'François Rouvière',
                'Rouvière'
            ]
        ),
        (
            21,
            'Vincent Beck; Jérôme Malick; Gabriel Peyré',
            ARRAY[
                'Beck et al.',
                'BECK V.; MALICK J.; PEYRÉ G.',
                'Beck, Malick, Peyré',
                'Beck, Vincent, Jérôme Malick et Gabriel Peyré',
                'Beck; Malick; Peyré',
                'V. Beck; J. Malick; G. Peyré',
                'Vincent Beck, Jérome Malick, Gabriel Peyré',
                'Vincent Beck; Jérôme Malick; Gabriel Peyré'
            ]
        ),
        (
            134,
            'Hervé Queffélec; Claude Zuily',
            ARRAY[
                'C. Zuily; H. Queffélec',
                'H. Queffélec; C. Zuily',
                'Hervé Queffélec; Claude Zuily',
                'Queffélec et Zuily',
                'QUEFFÉLEC H.; ZUILY C.',
                'Queffelec, Zuily',
                'ZUILY C., QUEFFELEC H.',
                'Zuily, Claude et Hervé Queffélec',
                'Zuily; Queffélec'
            ]
        ),
        (
            82,
            'Olivier Garet; Aline Kurtzmann',
            ARRAY[
                'GARET O.; KURTZMANN A.',
                'Garet, Kurtzman',
                'O. Garet; A. Kurtzmann',
                'Olivier Garet et Aline Kurtzmann',
                'Olivier Garet, Aline Kurtzmann',
                'Olivier Garet; Aline Kurtzmann'
            ]
        ),
        (
            994,
            'Philippe Barbe; Michel Ledoux',
            ARRAY[
                'Barbe, Philippe et Michel Ledoux',
                'BARBE, Philippe et Michel LEDOUX',
                'Barbe; Ledoux',
                'P. Barbe; M. Ledoux',
                'Philippe Barbe et Michel Ledoux',
                'Philippe Barbe; Michel Ledoux'
            ]
        ),
        (
            44,
            'Philippe G. Ciarlet',
            ARRAY[
                'Ciarlet',
                'CIARLET P.G.',
                'Ciarlet, Philippe G.',
                'CIARLET, Philippe G.',
                'P. G. Ciarlet'
            ]
        ),
        (
            1021,
            'Jean-Yves Ouvrard',
            ARRAY[
                'J.-Y. Ouvrard',
                'Jean-Yves Ouvrard',
                'Ouvrard'
            ]
        ),
        (
            1022,
            'Jean-Yves Ouvrard',
            ARRAY[
                'J.-Y. Ouvrard',
                'Jean-Yves Ouvrard',
                'Ouvrard'
            ]
        ),
        (
            549,
            'Patrick Billingsley',
            ARRAY[
                'Billingsley',
                'BILLINGSLEY P.',
                'Billingsley, Patrick',
                'P. Billingsley',
                'Patrick Billingsley'
            ]
        ),
        (
            62,
            'Rick Durrett',
            ARRAY[
                'Durret',
                'Durrett',
                'Durrett, Rick',
                'Rick Durrett'
            ]
        ),
        (
            59,
            'Jean Dieudonné',
            ARRAY[
                'Dieudonné',
                'DIEUDONNE J.',
                'DIEUDONNÉ J.',
                'Dieudonné, Jean',
                'J. Dieudonné'
            ]
        ),
        (
            144,
            'Jean-Étienne Rombaldi',
            ARRAY[
                'Jean-Etienne Rombaldi',
                'Jean-Étienne Rombaldi',
                'Rombaldi',
                'ROMBALDI J.-E.',
                'ROMBALDI J.E.'
            ]
        ),
        (
            467,
            'Jean-Étienne Rombaldi',
            ARRAY[
                'J.-E. Rombaldi',
                'Jean-Etienne Rombaldi',
                'Jean-Étienne Rombaldi',
                'Rombaldi',
                'ROMBALDI J.-E.'
            ]
        ),
        (
            169,
            'Patrice Tauvel',
            ARRAY[
                'P. Tauvel',
                'Tauvel',
                'TAUVEL P.',
                'TAUVEL, Patrice'
            ]
        ),
        (
            176,
            'Maxime Zavidovique',
            ARRAY[
                'M. Zavidovique',
                'Zavidovique'
            ]
        ),
        (
            987,
            'Maxime Zavidovique',
            ARRAY[
                'Zavidovique',
                'ZAVIDOVIQUE M.'
            ]
        ),
        (
            1987,
            'Maxime Zavidovique',
            ARRAY[
                'M. Zavidovique',
                'Zavidovique, Maxime'
            ]
        )
)
INSERT INTO public.book_author_alias (
    alias_name,
    canonical_name,
    title_key
)
SELECT DISTINCT
    a.alias_name,
    g.canonical_name,
    b.title_key
FROM alias_groups AS g
INNER JOIN public.book_normalized AS b
    ON b.book_id = g.reference_book_id
CROSS JOIN LATERAL UNNEST(g.aliases) AS a(alias_name)
WHERE NULLIF(BTRIM(b.title_key), '') IS NOT NULL
ON CONFLICT (alias_name, title_key) DO NOTHING