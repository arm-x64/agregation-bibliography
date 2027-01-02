from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-388.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1083+counts['publication_year'],399+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 387 [adds 1 publication years and 14 edition labels](docs/387_metadata.md)' in s
s=s.replace('agregation-enriched-2320-387','agregation-enriched-2320-388').replace('dump (step 387)','dump (step 388)').replace('Step 387 [adds 1 publication years and 14 edition labels](docs/387_metadata.md)',f'Step 388 [adds {summary}](docs/388_metadata.md)').replace('agregation_enriched_387','agregation_enriched_388').replace('scripts/tests/387_metadata.sql','scripts/tests/388_metadata.sql').replace('rebuild step 387 from step 386','rebuild step 388 from step 387').replace('#rebuild-step-387-from-step-386','#rebuild-step-388-from-step-387').replace('To return to 386','To return to 387').replace('sql/data/387_metadata_undo.sql','sql/data/388_metadata_undo.sql').replace('[386 fingerprints](dump/agregation-enriched-2320-386.fingerprints.txt)','[387 fingerprints](dump/agregation-enriched-2320-387.fingerprints.txt)').replace('steps 339–387','steps 339–388').replace('date-edition-queue-387.csv','date-edition-queue-388.csv').replace('[387](docs/387_metadata.md) adds 1 publication years and 14 edition labels, for **795 recorded ISBNs, 1,083 publication years and 399 edition labels**',f'[387](docs/387_metadata.md) adds 1 publication years and 14 edition labels; [388](docs/388_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 387 CSV](data/review/editions-387.csv)','[Reviewed 388 CSV](data/review/editions-388.csv)').replace('[Publication test log](logs/metadata/387_execution.md)','[Publication test log](logs/metadata/388_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-387.dump) · [SHA-256](../dump/agregation-enriched-2320-387.dump.sha256) | 2,320 | [Step 387 metadata](387_metadata.md): 1 publication years and 14 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 387')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-388.dump) · [SHA-256](../dump/agregation-enriched-2320-388.dump.sha256) | 2,320 | [Step 388 metadata](388_metadata.md): {summary}; graph unchanged. |').replace('for step 387. Expect','for step 388. Expect')
a=s.index('## Rebuild step 387 from step 386');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('387','388').replace('386','387').replace('55505','55506')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
