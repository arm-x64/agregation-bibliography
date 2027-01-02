from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-419.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],598+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 418 [adds 7 edition labels](docs/418_metadata.md)' in s
s=s.replace('agregation-enriched-2320-418','agregation-enriched-2320-419').replace('dump (step 418)','dump (step 419)').replace('Step 418 [adds 7 edition labels](docs/418_metadata.md)',f'Step 419 [adds {summary}](docs/419_metadata.md)').replace('agregation_enriched_418','agregation_enriched_419').replace('scripts/tests/418_metadata.sql','scripts/tests/419_metadata.sql').replace('rebuild step 418 from step 417','rebuild step 419 from step 418').replace('#rebuild-step-418-from-step-417','#rebuild-step-419-from-step-418').replace('To return to 417','To return to 418').replace('sql/data/418_metadata_undo.sql','sql/data/419_metadata_undo.sql').replace('[417 fingerprints](dump/agregation-enriched-2320-417.fingerprints.txt)','[418 fingerprints](dump/agregation-enriched-2320-418.fingerprints.txt)').replace('steps 339–418','steps 339–419').replace('date-edition-queue-418.csv','date-edition-queue-419.csv').replace('[418](docs/418_metadata.md) adds 7 edition labels, for **796 recorded ISBNs, 1,261 publication years and 598 edition labels**',f'[418](docs/418_metadata.md) adds 7 edition labels; [419](docs/419_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 418 CSV](data/review/editions-418.csv)','[Reviewed 419 CSV](data/review/editions-419.csv)').replace('[Publication test log](logs/metadata/418_execution.md)','[Publication test log](logs/metadata/419_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-418.dump) · [SHA-256](../dump/agregation-enriched-2320-418.dump.sha256) | 2,320 | [Step 418 metadata](418_metadata.md): 7 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 418')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-419.dump) · [SHA-256](../dump/agregation-enriched-2320-419.dump.sha256) | 2,320 | [Step 419 metadata](419_metadata.md): {summary}; graph unchanged. |').replace('for step 418. Expect','for step 419. Expect')
a=s.index('## Rebuild step 418 from step 417');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('418','419').replace('417','418').replace('55536','55537')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
