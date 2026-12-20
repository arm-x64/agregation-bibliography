# Book 1043: jury bibliography page-break extraction error

The [2026 jury report, PDF pages 163–164](https://agreg.org/data/uploads/rapports/rapport_2026.pdf#page=163) lists two independent records across a page break:

| Printed report page | Credit | Title | Publisher | Copies |
|---|---|---|---|---:|
| 163 | De Koninck and Mercier | Introduction à la théorie des nombres | Modulo | 1 |
| 164 | Jean Delcourt | Théorie des groupes | Dunod | 2 |

The [raw imported CSV, physical line 137](../../csv/agreg.org__data__uploads__rapports__rapport_2026.csv#L137), combines both titles and both copy counts under the first credit. The [author baseline](baseline.tsv) consequently shows the De Koninck–Mercier source credit for both the number-theory record (1042) and the Delcourt record (1043). [Dunod](https://www.dunod.com/sciences-techniques/theorie-groupes-rappels-cours-exercices-et-problemes-corriges-0) independently confirms Jean Delcourt's credit; the jury list does not specify which edition its copies are.

Normalize the canonical credit to Jean DELCOURT when requested. Separately, retain the original CSV as provenance and repair the source association on a scratch copy. Inspect existing holdings before any write: the report supports one copy for number theory and two for group theory at that source, not a three-copy total assigned to either title. No source, holdings or database edits in this step.
