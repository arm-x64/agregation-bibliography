from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-410.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1257+counts['publication_year'],518+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 409 [adds 2 publication years and 6 edition labels](docs/409_metadata.md)' in s
s=s.replace('agregation-enriched-2320-409','agregation-enriched-2320-410').replace('dump (step 409)','dump (step 410)').replace('Step 409 [adds 2 publication years and 6 edition labels](docs/409_metadata.md)',f'Step 410 [adds {summary}](docs/410_metadata.md)').replace('agregation_enriched_409','agregation_enriched_410').replace('scripts/tests/409_metadata.sql','scripts/tests/410_metadata.sql').replace('rebuild step 409 from step 408','rebuild step 410 from step 409').replace('#rebuild-step-409-from-step-408','#rebuild-step-410-from-step-409').replace('To return to 408','To return to 409').replace('sql/data/409_metadata_undo.sql','sql/data/410_metadata_undo.sql').replace('[408 fingerprints](dump/agregation-enriched-2320-408.fingerprints.txt)','[409 fingerprints](dump/agregation-enriched-2320-409.fingerprints.txt)').replace('steps 339–409','steps 339–410').replace('date-edition-queue-409.csv','date-edition-queue-410.csv').replace('[409](docs/409_metadata.md) adds 2 publication years and 6 edition labels, for **796 recorded ISBNs, 1,257 publication years and 518 edition labels**',f'[409](docs/409_metadata.md) adds 2 publication years and 6 edition labels; [410](docs/410_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 409 CSV](data/review/editions-409.csv)','[Reviewed 410 CSV](data/review/editions-410.csv)').replace('[Publication test log](logs/metadata/409_execution.md)','[Publication test log](logs/metadata/410_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-409.dump) · [SHA-256](../dump/agregation-enriched-2320-409.dump.sha256) | 2,320 | [Step 409 metadata](409_metadata.md): 2 publication years and 6 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 409')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-410.dump) · [SHA-256](../dump/agregation-enriched-2320-410.dump.sha256) | 2,320 | [Step 410 metadata](410_metadata.md): {summary}; graph unchanged. |').replace('for step 409. Expect','for step 410. Expect')
a=s.index('## Rebuild step 409 from step 408');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('409','410').replace('408','409').replace('55527','55528')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
