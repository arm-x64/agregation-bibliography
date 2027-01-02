from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-414.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],551+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 413 [adds 1 publication years and 9 edition labels](docs/413_metadata.md)' in s
s=s.replace('agregation-enriched-2320-413','agregation-enriched-2320-414').replace('dump (step 413)','dump (step 414)').replace('Step 413 [adds 1 publication years and 9 edition labels](docs/413_metadata.md)',f'Step 414 [adds {summary}](docs/414_metadata.md)').replace('agregation_enriched_413','agregation_enriched_414').replace('scripts/tests/413_metadata.sql','scripts/tests/414_metadata.sql').replace('rebuild step 413 from step 412','rebuild step 414 from step 413').replace('#rebuild-step-413-from-step-412','#rebuild-step-414-from-step-413').replace('To return to 412','To return to 413').replace('sql/data/413_metadata_undo.sql','sql/data/414_metadata_undo.sql').replace('[412 fingerprints](dump/agregation-enriched-2320-412.fingerprints.txt)','[413 fingerprints](dump/agregation-enriched-2320-413.fingerprints.txt)').replace('steps 339–413','steps 339–414').replace('date-edition-queue-413.csv','date-edition-queue-414.csv').replace('[413](docs/413_metadata.md) adds 1 publication years and 9 edition labels, for **796 recorded ISBNs, 1,261 publication years and 551 edition labels**',f'[413](docs/413_metadata.md) adds 1 publication years and 9 edition labels; [414](docs/414_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 413 CSV](data/review/editions-413.csv)','[Reviewed 414 CSV](data/review/editions-414.csv)').replace('[Publication test log](logs/metadata/413_execution.md)','[Publication test log](logs/metadata/414_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-413.dump) · [SHA-256](../dump/agregation-enriched-2320-413.dump.sha256) | 2,320 | [Step 413 metadata](413_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 413')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-414.dump) · [SHA-256](../dump/agregation-enriched-2320-414.dump.sha256) | 2,320 | [Step 414 metadata](414_metadata.md): {summary}; graph unchanged. |').replace('for step 413. Expect','for step 414. Expect')
a=s.index('## Rebuild step 413 from step 412');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('413','414').replace('412','413').replace('55531','55532')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
