from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-399.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1229+counts['publication_year'],455+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 398 [adds 1 ISBNs, 3 publication years, and 11 edition labels](docs/398_metadata.md)' in s
s=s.replace('agregation-enriched-2320-398','agregation-enriched-2320-399').replace('dump (step 398)','dump (step 399)').replace('Step 398 [adds 1 ISBNs, 3 publication years, and 11 edition labels](docs/398_metadata.md)',f'Step 399 [adds {summary}](docs/399_metadata.md)').replace('agregation_enriched_398','agregation_enriched_399').replace('scripts/tests/398_metadata.sql','scripts/tests/399_metadata.sql').replace('rebuild step 398 from step 397','rebuild step 399 from step 398').replace('#rebuild-step-398-from-step-397','#rebuild-step-399-from-step-398').replace('To return to 397','To return to 398').replace('sql/data/398_metadata_undo.sql','sql/data/399_metadata_undo.sql').replace('[397 fingerprints](dump/agregation-enriched-2320-397.fingerprints.txt)','[398 fingerprints](dump/agregation-enriched-2320-398.fingerprints.txt)').replace('steps 339–398','steps 339–399').replace('date-edition-queue-398.csv','date-edition-queue-399.csv').replace('[398](docs/398_metadata.md) adds 1 ISBNs, 3 publication years, and 11 edition labels, for **796 recorded ISBNs, 1,229 publication years and 455 edition labels**',f'[398](docs/398_metadata.md) adds 1 ISBNs, 3 publication years, and 11 edition labels; [399](docs/399_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 398 CSV](data/review/editions-398.csv)','[Reviewed 399 CSV](data/review/editions-399.csv)').replace('[Publication test log](logs/metadata/398_execution.md)','[Publication test log](logs/metadata/399_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-398.dump) · [SHA-256](../dump/agregation-enriched-2320-398.dump.sha256) | 2,320 | [Step 398 metadata](398_metadata.md): 1 ISBNs, 3 publication years, and 11 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 398')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-399.dump) · [SHA-256](../dump/agregation-enriched-2320-399.dump.sha256) | 2,320 | [Step 399 metadata](399_metadata.md): {summary}; graph unchanged. |').replace('for step 398. Expect','for step 399. Expect')
a=s.index('## Rebuild step 398 from step 397');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('398','399').replace('397','398').replace('55516','55517')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
