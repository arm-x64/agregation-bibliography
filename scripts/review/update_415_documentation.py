from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-415.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],566+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 414 [adds 15 edition labels](docs/414_metadata.md)' in s
s=s.replace('agregation-enriched-2320-414','agregation-enriched-2320-415').replace('dump (step 414)','dump (step 415)').replace('Step 414 [adds 15 edition labels](docs/414_metadata.md)',f'Step 415 [adds {summary}](docs/415_metadata.md)').replace('agregation_enriched_414','agregation_enriched_415').replace('scripts/tests/414_metadata.sql','scripts/tests/415_metadata.sql').replace('rebuild step 414 from step 413','rebuild step 415 from step 414').replace('#rebuild-step-414-from-step-413','#rebuild-step-415-from-step-414').replace('To return to 413','To return to 414').replace('sql/data/414_metadata_undo.sql','sql/data/415_metadata_undo.sql').replace('[413 fingerprints](dump/agregation-enriched-2320-413.fingerprints.txt)','[414 fingerprints](dump/agregation-enriched-2320-414.fingerprints.txt)').replace('steps 339–414','steps 339–415').replace('date-edition-queue-414.csv','date-edition-queue-415.csv').replace('[414](docs/414_metadata.md) adds 15 edition labels, for **796 recorded ISBNs, 1,261 publication years and 566 edition labels**',f'[414](docs/414_metadata.md) adds 15 edition labels; [415](docs/415_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 414 CSV](data/review/editions-414.csv)','[Reviewed 415 CSV](data/review/editions-415.csv)').replace('[Publication test log](logs/metadata/414_execution.md)','[Publication test log](logs/metadata/415_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-414.dump) · [SHA-256](../dump/agregation-enriched-2320-414.dump.sha256) | 2,320 | [Step 414 metadata](414_metadata.md): 15 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 414')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-415.dump) · [SHA-256](../dump/agregation-enriched-2320-415.dump.sha256) | 2,320 | [Step 415 metadata](415_metadata.md): {summary}; graph unchanged. |').replace('for step 414. Expect','for step 415. Expect')
a=s.index('## Rebuild step 414 from step 413');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('414','415').replace('413','414').replace('55532','55533')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
