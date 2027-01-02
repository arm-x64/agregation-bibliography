from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-420.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1261+counts['publication_year'],603+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 419 [adds 5 edition labels](docs/419_metadata.md)' in s
s=s.replace('agregation-enriched-2320-419','agregation-enriched-2320-420').replace('dump (step 419)','dump (step 420)').replace('Step 419 [adds 5 edition labels](docs/419_metadata.md)',f'Step 420 [adds {summary}](docs/420_metadata.md)').replace('agregation_enriched_419','agregation_enriched_420').replace('scripts/tests/419_metadata.sql','scripts/tests/420_metadata.sql').replace('rebuild step 419 from step 418','rebuild step 420 from step 419').replace('#rebuild-step-419-from-step-418','#rebuild-step-420-from-step-419').replace('To return to 418','To return to 419').replace('sql/data/419_metadata_undo.sql','sql/data/420_metadata_undo.sql').replace('[418 fingerprints](dump/agregation-enriched-2320-418.fingerprints.txt)','[419 fingerprints](dump/agregation-enriched-2320-419.fingerprints.txt)').replace('steps 339–419','steps 339–420').replace('date-edition-queue-419.csv','date-edition-queue-420.csv').replace('[419](docs/419_metadata.md) adds 5 edition labels, for **796 recorded ISBNs, 1,261 publication years and 603 edition labels**',f'[419](docs/419_metadata.md) adds 5 edition labels; [420](docs/420_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 419 CSV](data/review/editions-419.csv)','[Reviewed 420 CSV](data/review/editions-420.csv)').replace('[Publication test log](logs/metadata/419_execution.md)','[Publication test log](logs/metadata/420_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-419.dump) · [SHA-256](../dump/agregation-enriched-2320-419.dump.sha256) | 2,320 | [Step 419 metadata](419_metadata.md): 5 edition labels; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 419')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-420.dump) · [SHA-256](../dump/agregation-enriched-2320-420.dump.sha256) | 2,320 | [Step 420 metadata](420_metadata.md): {summary}; graph unchanged. |').replace('for step 419. Expect','for step 420. Expect')
a=s.index('## Rebuild step 419 from step 418');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('419','420').replace('418','419').replace('55537','55538')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
