from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-398.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1226+counts['publication_year'],444+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 397 [adds 18 publication years](docs/397_metadata.md)' in s
s=s.replace('agregation-enriched-2320-397','agregation-enriched-2320-398').replace('dump (step 397)','dump (step 398)').replace('Step 397 [adds 18 publication years](docs/397_metadata.md)',f'Step 398 [adds {summary}](docs/398_metadata.md)').replace('agregation_enriched_397','agregation_enriched_398').replace('scripts/tests/397_metadata.sql','scripts/tests/398_metadata.sql').replace('rebuild step 397 from step 396','rebuild step 398 from step 397').replace('#rebuild-step-397-from-step-396','#rebuild-step-398-from-step-397').replace('To return to 396','To return to 397').replace('sql/data/397_metadata_undo.sql','sql/data/398_metadata_undo.sql').replace('[396 fingerprints](dump/agregation-enriched-2320-396.fingerprints.txt)','[397 fingerprints](dump/agregation-enriched-2320-397.fingerprints.txt)').replace('steps 339–397','steps 339–398').replace('date-edition-queue-397.csv','date-edition-queue-398.csv').replace('[397](docs/397_metadata.md) adds 18 publication years, for **795 recorded ISBNs, 1,226 publication years and 444 edition labels**',f'[397](docs/397_metadata.md) adds 18 publication years; [398](docs/398_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 397 CSV](data/review/editions-397.csv)','[Reviewed 398 CSV](data/review/editions-398.csv)').replace('[Publication test log](logs/metadata/397_execution.md)','[Publication test log](logs/metadata/398_execution.md)')
s=s.replace("[ISBN review queue](data/review/isbn-queue-384.csv)","[ISBN review queue](data/review/isbn-queue-398.csv) · [Historical ISBN queue 384](data/review/isbn-queue-384.csv)") if p.name=="README.md" else s
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-397.dump) · [SHA-256](../dump/agregation-enriched-2320-397.dump.sha256) | 2,320 | [Step 397 metadata](397_metadata.md): 18 publication years; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 397')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-398.dump) · [SHA-256](../dump/agregation-enriched-2320-398.dump.sha256) | 2,320 | [Step 398 metadata](398_metadata.md): {summary}; graph unchanged. |').replace('for step 397. Expect','for step 398. Expect')
a=s.index('## Rebuild step 397 from step 396');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('397','398').replace('396','397').replace('55515','55516')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
