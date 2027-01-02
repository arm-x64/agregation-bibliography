from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-411.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1257+counts['publication_year'],527+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 410 [adds 9 edition labels](docs/410_metadata.md)' in s
s=s.replace('agregation-enriched-2320-410','agregation-enriched-2320-411').replace('dump (step 410)','dump (step 411)').replace('Step 410 [adds 9 edition labels](docs/410_metadata.md)',f'Step 411 [adds {summary}](docs/411_metadata.md)').replace('agregation_enriched_410','agregation_enriched_411').replace('scripts/tests/410_metadata.sql','scripts/tests/411_metadata.sql').replace('rebuild step 410 from step 409','rebuild step 411 from step 410').replace('#rebuild-step-410-from-step-409','#rebuild-step-411-from-step-410').replace('To return to 409','To return to 410').replace('sql/data/410_metadata_undo.sql','sql/data/411_metadata_undo.sql').replace('[409 fingerprints](dump/agregation-enriched-2320-409.fingerprints.txt)','[410 fingerprints](dump/agregation-enriched-2320-410.fingerprints.txt)').replace('steps 339–410','steps 339–411').replace('date-edition-queue-410.csv','date-edition-queue-411.csv').replace('[410](docs/410_metadata.md) adds 9 edition labels, for **796 recorded ISBNs, 1,257 publication years and 527 edition labels**',f'[410](docs/410_metadata.md) adds 9 edition labels; [411](docs/411_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 410 CSV](data/review/editions-410.csv)','[Reviewed 411 CSV](data/review/editions-411.csv)').replace('[Publication test log](logs/metadata/410_execution.md)','[Publication test log](logs/metadata/411_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-410.dump) · [SHA-256](../dump/agregation-enriched-2320-410.dump.sha256) | 2,320 | [Step 410 metadata](410_metadata.md): 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 410')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-411.dump) · [SHA-256](../dump/agregation-enriched-2320-411.dump.sha256) | 2,320 | [Step 411 metadata](411_metadata.md): {summary}; graph unchanged. |').replace('for step 410. Expect','for step 411. Expect')
a=s.index('## Rebuild step 410 from step 409');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('410','411').replace('409','410').replace('55528','55529')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
