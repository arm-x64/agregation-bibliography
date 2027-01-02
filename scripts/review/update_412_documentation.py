from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-412.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1258+counts['publication_year'],535+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 411 [adds 1 publication years and 8 edition labels](docs/411_metadata.md)' in s
s=s.replace('agregation-enriched-2320-411','agregation-enriched-2320-412').replace('dump (step 411)','dump (step 412)').replace('Step 411 [adds 1 publication years and 8 edition labels](docs/411_metadata.md)',f'Step 412 [adds {summary}](docs/412_metadata.md)').replace('agregation_enriched_411','agregation_enriched_412').replace('scripts/tests/411_metadata.sql','scripts/tests/412_metadata.sql').replace('rebuild step 411 from step 410','rebuild step 412 from step 411').replace('#rebuild-step-411-from-step-410','#rebuild-step-412-from-step-411').replace('To return to 410','To return to 411').replace('sql/data/411_metadata_undo.sql','sql/data/412_metadata_undo.sql').replace('[410 fingerprints](dump/agregation-enriched-2320-410.fingerprints.txt)','[411 fingerprints](dump/agregation-enriched-2320-411.fingerprints.txt)').replace('steps 339–411','steps 339–412').replace('date-edition-queue-411.csv','date-edition-queue-412.csv').replace('[411](docs/411_metadata.md) adds 1 publication years and 8 edition labels, for **796 recorded ISBNs, 1,258 publication years and 535 edition labels**',f'[411](docs/411_metadata.md) adds 1 publication years and 8 edition labels; [412](docs/412_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 411 CSV](data/review/editions-411.csv)','[Reviewed 412 CSV](data/review/editions-412.csv)').replace('[Publication test log](logs/metadata/411_execution.md)','[Publication test log](logs/metadata/412_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-411.dump) · [SHA-256](../dump/agregation-enriched-2320-411.dump.sha256) | 2,320 | [Step 411 metadata](411_metadata.md): 1 publication years and 8 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 411')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-412.dump) · [SHA-256](../dump/agregation-enriched-2320-412.dump.sha256) | 2,320 | [Step 412 metadata](412_metadata.md): {summary}; graph unchanged. |').replace('for step 411. Expect','for step 412. Expect')
a=s.index('## Rebuild step 411 from step 410');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('411','412').replace('410','411').replace('55529','55530')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
