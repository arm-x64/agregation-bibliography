from pathlib import Path
import csv
rows=list(csv.DictReader(Path('data/review/editions-387.csv').open()))
counts={f:sum(r[f]!=r['proposed_'+f] for r in rows) for f in ('isbn','publication_year','edition_label')}
parts=[f'{counts[f]} {label}' for f,label in [('isbn','ISBNs'),('publication_year','publication years'),('edition_label','edition labels')] if counts[f]]
summary=' and '.join(parts) if len(parts)<3 else ', '.join(parts[:-1])+', and '+parts[-1]
ni,ny,ne=795+counts['isbn'],1082+counts['publication_year'],385+counts['edition_label']
p=Path('README.md');s=p.read_text();assert 'Step 386 [adds 90 publication years and 25 edition labels](docs/386_metadata.md)' in s
s=s.replace('agregation-enriched-2320-386','agregation-enriched-2320-387').replace('dump (step 386)','dump (step 387)').replace('Step 386 [adds 90 publication years and 25 edition labels](docs/386_metadata.md)',f'Step 387 [adds {summary}](docs/387_metadata.md)').replace('agregation_enriched_386','agregation_enriched_387').replace('scripts/tests/386_metadata.sql','scripts/tests/387_metadata.sql').replace('rebuild step 386 from step 384','rebuild step 387 from step 386').replace('#rebuild-step-386-from-step-384','#rebuild-step-387-from-step-386').replace('To return to 384','To return to 386').replace('sql/data/386_metadata_undo.sql','sql/data/387_metadata_undo.sql').replace('[384 fingerprints](dump/agregation-enriched-2320-384.fingerprints.txt)','[386 fingerprints](dump/agregation-enriched-2320-386.fingerprints.txt)').replace('steps 339–386','steps 339–387').replace('date-edition-queue-386.csv','date-edition-queue-387.csv').replace('[386](docs/386_metadata.md) adds 90 years and 25 editions, for **795 recorded ISBNs, 1,082 publication years and 385 edition labels**',f'[386](docs/386_metadata.md) adds 90 years and 25 editions; [387](docs/387_metadata.md) adds {summary}, for **{ni:,} recorded ISBNs, {ny:,} publication years and {ne:,} edition labels**').replace('[Reviewed 386 CSV](data/review/editions-386.csv)','[Reviewed 387 CSV](data/review/editions-387.csv)').replace('[Publication test log](logs/metadata/386_execution.md)','[Publication test log](logs/metadata/387_execution.md)')
p.write_text(s)
p=Path('docs/catalogue_guide.md');s=p.read_text();q='| [Current catalogue](../dump/agregation-enriched-2320-386.dump) · [SHA-256](../dump/agregation-enriched-2320-386.dump.sha256) | 2,320 | [Step 386 metadata](386_metadata.md): 90 publication years and 25 edition labels; ISBNs and graph unchanged. |'
assert q in s
s=s.replace(q,q.replace('Current catalogue','Step 386')+f'\n| [Current catalogue](../dump/agregation-enriched-2320-387.dump) · [SHA-256](../dump/agregation-enriched-2320-387.dump.sha256) | 2,320 | [Step 387 metadata](387_metadata.md): {summary}; graph unchanged. |').replace('for step 386. Expect','for step 387. Expect')
a=s.index('## Rebuild step 386 from step 384');b=s.index('\n## ',a+5);prior=s[a:b];new=prior.replace('386','387').replace('384','386').replace('55504','55505')
s=s[:a]+new+'\n'+s[a:];p.write_text(s)
print(counts,ni,ny,ne)
