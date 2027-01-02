from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-423.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1264+counts['publication_year'],616+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 422 [adds 2 publication years and 1 edition label](docs/422_metadata.md)' in s
s=s.replace('agregation-enriched-2320-422','agregation-enriched-2320-423').replace('dump (step 422)','dump (step 423)').replace('Step 422 [adds 2 publication years and 1 edition label](docs/422_metadata.md)',f'Step 423 [adds {summary}](docs/423_metadata.md)').replace('agregation_enriched_422','agregation_enriched_423').replace('scripts/tests/422_metadata.sql','scripts/tests/423_metadata.sql').replace('rebuild step 422 from step 421','rebuild step 423 from step 422').replace('#rebuild-step-422-from-step-421','#rebuild-step-423-from-step-422').replace('To return to 421','To return to 422').replace('sql/data/422_metadata_undo.sql','sql/data/423_metadata_undo.sql').replace('[421 fingerprints](dump/agregation-enriched-2320-421.fingerprints.txt)','[422 fingerprints](dump/agregation-enriched-2320-422.fingerprints.txt)').replace('steps 339–422','steps 339–423').replace('date-edition-queue-422.csv','date-edition-queue-423.csv').replace('[422](docs/422_metadata.md) adds 2 publication years and 1 edition label, for **796 recorded ISBNs, 1,264 publication years and 616 edition labels**',f'[422](docs/422_metadata.md) adds 2 publication years and 1 edition label; [423](docs/423_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 422 CSV](data/review/editions-422.csv)','[Reviewed 423 CSV](data/review/editions-423.csv)').replace('[Publication test log](logs/metadata/422_execution.md)','[Publication test log](logs/metadata/423_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-422.dump) · [SHA-256](../dump/agregation-enriched-2320-422.dump.sha256) | 2,320 | [Step 422 metadata](422_metadata.md): 2 publication years and 1 edition label; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 422')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-423.dump) · [SHA-256](../dump/agregation-enriched-2320-423.dump.sha256) | 2,320 | [Step 423 metadata](423_metadata.md): {summary}; graph unchanged. |').replace('for step 422. Expect','for step 423. Expect')
a=s.index('## Rebuild step 422 from step 421');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('422','423').replace('421','422').replace('55540','55541')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
