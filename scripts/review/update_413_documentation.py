from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-413.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1260+counts['publication_year'],542+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 412 [adds 2 publication years and 7 edition labels](docs/412_metadata.md)' in s
s=s.replace('agregation-enriched-2320-412','agregation-enriched-2320-413').replace('dump (step 412)','dump (step 413)').replace('Step 412 [adds 2 publication years and 7 edition labels](docs/412_metadata.md)',f'Step 413 [adds {summary}](docs/413_metadata.md)').replace('agregation_enriched_412','agregation_enriched_413').replace('scripts/tests/412_metadata.sql','scripts/tests/413_metadata.sql').replace('rebuild step 412 from step 411','rebuild step 413 from step 412').replace('#rebuild-step-412-from-step-411','#rebuild-step-413-from-step-412').replace('To return to 411','To return to 412').replace('sql/data/412_metadata_undo.sql','sql/data/413_metadata_undo.sql').replace('[411 fingerprints](dump/agregation-enriched-2320-411.fingerprints.txt)','[412 fingerprints](dump/agregation-enriched-2320-412.fingerprints.txt)').replace('steps 339–412','steps 339–413').replace('date-edition-queue-412.csv','date-edition-queue-413.csv').replace('[412](docs/412_metadata.md) adds 2 publication years and 7 edition labels, for **796 recorded ISBNs, 1,260 publication years and 542 edition labels**',f'[412](docs/412_metadata.md) adds 2 publication years and 7 edition labels; [413](docs/413_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 412 CSV](data/review/editions-412.csv)','[Reviewed 413 CSV](data/review/editions-413.csv)').replace('[Publication test log](logs/metadata/412_execution.md)','[Publication test log](logs/metadata/413_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-412.dump) · [SHA-256](../dump/agregation-enriched-2320-412.dump.sha256) | 2,320 | [Step 412 metadata](412_metadata.md): 2 publication years and 7 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 412')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-413.dump) · [SHA-256](../dump/agregation-enriched-2320-413.dump.sha256) | 2,320 | [Step 413 metadata](413_metadata.md): {summary}; graph unchanged. |').replace('for step 412. Expect','for step 413. Expect')
a=s.index('## Rebuild step 412 from step 411');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('412','413').replace('411','412').replace('55530','55531')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
