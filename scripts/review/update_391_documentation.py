from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-391.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1124+counts['publication_year'],424+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 390 [adds 5 publication years and 13 edition labels](docs/390_metadata.md)' in s
s=s.replace('agregation-enriched-2320-390','agregation-enriched-2320-391').replace('dump (step 390)','dump (step 391)').replace('Step 390 [adds 5 publication years and 13 edition labels](docs/390_metadata.md)',f'Step 391 [adds {summary}](docs/391_metadata.md)').replace('agregation_enriched_390','agregation_enriched_391').replace('scripts/tests/390_metadata.sql','scripts/tests/391_metadata.sql').replace('rebuild step 390 from step 389','rebuild step 391 from step 390').replace('#rebuild-step-390-from-step-389','#rebuild-step-391-from-step-390').replace('To return to 389','To return to 390').replace('sql/data/390_metadata_undo.sql','sql/data/391_metadata_undo.sql').replace('[389 fingerprints](dump/agregation-enriched-2320-389.fingerprints.txt)','[390 fingerprints](dump/agregation-enriched-2320-390.fingerprints.txt)').replace('steps 339–390','steps 339–391').replace('date-edition-queue-390.csv','date-edition-queue-391.csv').replace('[390](docs/390_metadata.md) adds 5 publication years and 13 edition labels, for **795 recorded ISBNs, 1,124 publication years and 424 edition labels**',f'[390](docs/390_metadata.md) adds 5 publication years and 13 edition labels; [391](docs/391_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 390 CSV](data/review/editions-390.csv)','[Reviewed 391 CSV](data/review/editions-391.csv)').replace('[Publication test log](logs/metadata/390_execution.md)','[Publication test log](logs/metadata/391_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-390.dump) · [SHA-256](../dump/agregation-enriched-2320-390.dump.sha256) | 2,320 | [Step 390 metadata](390_metadata.md): 5 publication years and 13 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 390')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-391.dump) · [SHA-256](../dump/agregation-enriched-2320-391.dump.sha256) | 2,320 | [Step 391 metadata](391_metadata.md): {summary}; graph unchanged. |').replace('for step 390. Expect','for step 391. Expect')
a=s.index('## Rebuild step 390 from step 389');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('390','391').replace('389','390').replace('55508','55509')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
