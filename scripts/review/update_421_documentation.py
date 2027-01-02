from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-421.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
parts=[p[:-1] if p.startswith('1 ') and p.endswith('s') else p for p in parts]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=796+counts['isbn'],1262+counts['publication_year'],603+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 420 [adds 1 publication year](docs/420_metadata.md)' in s
s=s.replace('agregation-enriched-2320-420','agregation-enriched-2320-421').replace('dump (step 420)','dump (step 421)').replace('Step 420 [adds 1 publication year](docs/420_metadata.md)',f'Step 421 [adds {summary}](docs/421_metadata.md)').replace('agregation_enriched_420','agregation_enriched_421').replace('scripts/tests/420_metadata.sql','scripts/tests/421_metadata.sql').replace('rebuild step 420 from step 419','rebuild step 421 from step 420').replace('#rebuild-step-420-from-step-419','#rebuild-step-421-from-step-420').replace('To return to 419','To return to 420').replace('sql/data/420_metadata_undo.sql','sql/data/421_metadata_undo.sql').replace('[419 fingerprints](dump/agregation-enriched-2320-419.fingerprints.txt)','[420 fingerprints](dump/agregation-enriched-2320-420.fingerprints.txt)').replace('steps 339–420','steps 339–421').replace('date-edition-queue-420.csv','date-edition-queue-421.csv').replace('[420](docs/420_metadata.md) adds 1 publication year, for **796 recorded ISBNs, 1,262 publication years and 603 edition labels**',f'[420](docs/420_metadata.md) adds 1 publication year; [421](docs/421_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 420 CSV](data/review/editions-420.csv)','[Reviewed 421 CSV](data/review/editions-421.csv)').replace('[Publication test log](logs/metadata/420_execution.md)','[Publication test log](logs/metadata/421_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-420.dump) · [SHA-256](../dump/agregation-enriched-2320-420.dump.sha256) | 2,320 | [Step 420 metadata](420_metadata.md): 1 publication year; graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 420')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-421.dump) · [SHA-256](../dump/agregation-enriched-2320-421.dump.sha256) | 2,320 | [Step 421 metadata](421_metadata.md): {summary}; graph unchanged. |').replace('for step 420. Expect','for step 421. Expect')
a=s.index('## Rebuild step 420 from step 419');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('420','421').replace('419','420').replace('55538','55539')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
