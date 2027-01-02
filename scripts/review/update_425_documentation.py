from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-425.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1264+counts['publication_year'],622+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 424 [adds 3 edition labels](docs/424_metadata.md)' in s
s=s.replace('agregation-enriched-2320-424','agregation-enriched-2320-425').replace('dump (step 424)','dump (step 425)').replace('Step 424 [adds 3 edition labels](docs/424_metadata.md)',f'Step 425 [adds {summary}](docs/425_metadata.md)').replace('agregation_enriched_424','agregation_enriched_425').replace('scripts/tests/424_metadata.sql','scripts/tests/425_metadata.sql').replace('rebuild step 424 from step 423','rebuild step 425 from step 424').replace('#rebuild-step-424-from-step-423','#rebuild-step-425-from-step-424').replace('To return to 423','To return to 424').replace('sql/data/424_metadata_undo.sql','sql/data/425_metadata_undo.sql').replace('[423 fingerprints](dump/agregation-enriched-2320-423.fingerprints.txt)','[424 fingerprints](dump/agregation-enriched-2320-424.fingerprints.txt)').replace('steps 339–424','steps 339–425').replace('date-edition-queue-424.csv','date-edition-queue-425.csv').replace('[424](docs/424_metadata.md) adds 3 edition labels, for **796 recorded ISBNs, 1,264 publication years and 622 edition labels**',f'[424](docs/424_metadata.md) adds 3 edition labels; [425](docs/425_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 424 CSV](data/review/editions-424.csv)','[Reviewed 425 CSV](data/review/editions-425.csv)').replace('[Publication test log](logs/metadata/424_execution.md)','[Publication test log](logs/metadata/425_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-424.dump) · [SHA-256](../dump/agregation-enriched-2320-424.dump.sha256) | 2,320 | [Step 424 metadata](424_metadata.md): 3 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 424')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-425.dump) · [SHA-256](../dump/agregation-enriched-2320-425.dump.sha256) | 2,320 | [Step 425 metadata](425_metadata.md): {summary}; graph unchanged. |').replace('for step 424. Expect','for step 425. Expect')
a=s.index('## Rebuild step 424 from step 423');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('424','425').replace('423','424').replace('55542','55543')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
