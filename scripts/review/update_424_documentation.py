from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-424.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1264+counts['publication_year'],619+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 423 [adds 3 edition labels](docs/423_metadata.md)' in s
s=s.replace('agregation-enriched-2320-423','agregation-enriched-2320-424').replace('dump (step 423)','dump (step 424)').replace('Step 423 [adds 3 edition labels](docs/423_metadata.md)',f'Step 424 [adds {summary}](docs/424_metadata.md)').replace('agregation_enriched_423','agregation_enriched_424').replace('scripts/tests/423_metadata.sql','scripts/tests/424_metadata.sql').replace('rebuild step 423 from step 422','rebuild step 424 from step 423').replace('#rebuild-step-423-from-step-422','#rebuild-step-424-from-step-423').replace('To return to 422','To return to 423').replace('sql/data/423_metadata_undo.sql','sql/data/424_metadata_undo.sql').replace('[422 fingerprints](dump/agregation-enriched-2320-422.fingerprints.txt)','[423 fingerprints](dump/agregation-enriched-2320-423.fingerprints.txt)').replace('steps 339–423','steps 339–424').replace('date-edition-queue-423.csv','date-edition-queue-424.csv').replace('[423](docs/423_metadata.md) adds 3 edition labels, for **796 recorded ISBNs, 1,264 publication years and 619 edition labels**',f'[423](docs/423_metadata.md) adds 3 edition labels; [424](docs/424_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 423 CSV](data/review/editions-423.csv)','[Reviewed 424 CSV](data/review/editions-424.csv)').replace('[Publication test log](logs/metadata/423_execution.md)','[Publication test log](logs/metadata/424_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-423.dump) · [SHA-256](../dump/agregation-enriched-2320-423.dump.sha256) | 2,320 | [Step 423 metadata](423_metadata.md): 3 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 423')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-424.dump) · [SHA-256](../dump/agregation-enriched-2320-424.dump.sha256) | 2,320 | [Step 424 metadata](424_metadata.md): {summary}; graph unchanged. |').replace('for step 423. Expect','for step 424. Expect')
a=s.index('## Rebuild step 423 from step 422');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('423','424').replace('422','423').replace('55541','55542')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
