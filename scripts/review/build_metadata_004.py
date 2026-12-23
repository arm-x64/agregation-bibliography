"""Generate reviewed SQL from explicit human-reviewed choices and archived evidence indexes."""
from pathlib import Path
import json,re,sys
root=Path(sys.argv[1])
rows=[
(1648,'p',1,'Yves|LADEGAILLERIE','Ellipses',None,None),
(1651,'p',4,'Jean|DE BIASI','Ellipses',None,'3e édition'),
(1662,'p',15,'Jean-Marie|MONIER','Dunod',None,'4e édition'),
(1677,'p',30,'Guy|AULIAC;Jean-Yves|CABY','Ellipses',2005,None),
(1685,'p',38,'Jamal|KARMATI;Sévan|POLTEAU','Dunod',2020,None),
(1686,'p',39,'Jean-Étienne|ROMBALDI','De Boeck Supérieur',2021,'2e édition'),
(1689,'p',42,'Jean-Marie|MONIER','Dunod',None,None),
(1692,'p',45,'Jean-François|DANTZER','Vuibert',None,None),
(1693,'p',46,'Jean-Étienne|ROMBALDI','EDP Sciences',2004,None),
(1696,'e',2,'Jérôme|ESCOFFIER','Ellipses',None,'3e édition'),
(1701,'e',7,'Jean-Étienne|ROMBALDI','EDP Sciences',None,'2e édition'),
(1706,'e',12,'Jean-Marc|GARNIER','Ellipses',None,None),
(1707,'e',13,'Maximilien|DREVETON','Ellipses',None,None),
(1708,'e',14,'Jean-Claude|JACQUENS;Jean|FRANCHINI','Ellipses',None,None),
(1709,'e',15,'Julien|ROUYER','Ellipses',None,None),
(1710,'e',16,'Jean-Étienne|ROMBALDI','EDP Sciences',None,'2e édition'),
(1711,'e',17,'Jean|FRANCHINI;Jean-Claude|JACQUENS','Ellipses',None,None),
(1715,'e',21,'Jean-Étienne|ROMBALDI','De Boeck Supérieur',2021,'2e édition'),
(1720,'e',26,'Michèle|AUDIN','EDP Sciences',None,None)]
evidence={}
for line in (root/'batch003/03-audit_reviewed_metadata.log').read_text().splitlines():
 if 'evidence = "{' in line:
  obj=json.loads(line.split('evidence = "',1)[1].rsplit('"\t',1)[0]); evidence[obj['book_id']]=obj
covers={k:[json.loads(x) for x in (root/file).read_text().splitlines()] for k,file in [('p','cyu-cover-evidence.jsonl'),('e','cyu-ebook-evidence.jsonl')]}
def lit(v):
 return 'NULL' if v is None else str(v) if isinstance(v,int) else "'"+v.replace("'","''")+"'"
def tup(*v):return '('+','.join(map(lit,v))+')'
credits=[];fields=[];notes=[]
for id,k,i,names,pub,year,edition in rows:
 b=evidence[id];assert all(b[x] is None for x in ('authors','unresolved_authors','isbn','publisher','year','edition')) and not b['additional_authors']
 for pos,name in enumerate(names.split(';'),1):
  first,last=name.split('|');credits.append(tup(id,pos,first,last,b['title']))
 fields.append(tup(id,b['title'],None,None,pub,None,year,None,edition))
 c=covers[k][i];notes.append(f"| {id} | {k} | {names.replace('|',' ').replace(';',' / ')} | {pub} | {year or '—'} | {edition or '—'} | [source]({c['catalogue']}) / `{Path(c['cover']).name}` |")
template=Path('sql/data/216_metadata_credits.sql').read_text()
template=re.sub(r'(?<=INSERT INTO author_review VALUES\n).*?;',lambda _: ',\n'.join(credits)+';',template,count=1,flags=re.S) if False else template
# SQL literals contain semicolons only in strings; replace the complete block by delimiting next CREATE.
template=re.sub(r'(INSERT INTO author_review VALUES\n).*?(\nCREATE TEMP TABLE field_review)',lambda m:m[1]+',\n'.join(credits)+';'+m[2],template,count=1,flags=re.S)
template=re.sub(r'(INSERT INTO field_review VALUES\n).*?(\nCREATE TEMP TABLE before_books)',lambda m:m[1]+',\n'.join(fields)+';'+m[2],template,count=1,flags=re.S)
template=template.replace("NOT EXISTS (SELECT FROM book_record WHERE book_id=735 AND isbn='9782842251611')","NOT EXISTS (SELECT FROM book_author WHERE book_id=1087)")
Path('sql/data/217_metadata_cyu_credits.sql').write_text(template)
Path('sql/data/217_metadata_cyu_credits_preview.sql').write_text(template.replace('COMMIT;','ROLLBACK;'))
Path('data/review/metadata/004_cyu_credits.md').write_text("""# Batch 004: CY Cergy Paris Université guide

The original archived HTML and its linked cover images in `data/original/html/cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.html` contain evidence absent from the title-only CSV. The print and electronic sections are distinct; p = printed, e = electronic. The original catalogue links and cover names below are retained for audit. OCR is a locator, not an authority; names are matched to existing exact author identities and corroborated by the covers or publisher pages. The original fields were null. No ISBN is assigned in this batch (especially not print identifiers to ebooks).

| ID | Section | Author credits in cover order | Publisher | Year | Edition | Archived evidence |
|---:|:---:|---|---|---|---|---|
"""+'\n'.join(notes)+"""

Additional publisher/authority corroboration:
- [1648 Ellipses](https://www.editions-ellipses.fr/fr/accueil/5946-geometrie-pour-le-capes-de-mathematiques-9782729811488.html); date left blank.
- [1651 Ellipses, 3rd edition](https://www.editions-ellipses.fr/fr/accueil/11159-mathematiques-pour-le-capes-et-l-agregation-interne-3e-edition-9782729818555.html).
- [1677 Ellipses](https://www.editions-ellipses.fr/fr/accueil/847-exercices-corriges-d-analyse-pour-le-capes-et-l-agregation-interne-9782729822644.html).
- [1685 Dunod](https://www.dunod.com/prepas-concours/51-lecons-pour-premiere-epreuve-orale-d-expose).
- [1686 print](https://www.deboecksuperieur.com/livre/9782807332201-mathematiques-pour-l-agregation-algebre-et-geometrie), [1715 digital](https://www.deboecksuperieur.com/numerique/9782807332911-mathematiques-pour-l-agregation-algebre-et-geometrie). Both are distinct records, not merged.
- [1693 Publimath](https://publimath.fr/mcs04004/).
- [1706 Ellipses](https://www.editions-ellipses.fr/fr/accueil/15574-les-mathematiques-du-capes-ecrit-et-oral-2e-edition-9782340096257.html); year/edition left blank for the ebook.
- [1711 Ellipses](https://www.editions-ellipses.fr/fr/accueil/10779-cours-particuliers-de-mathematiques-pour-lagregation-interne-9782340042636.html). 1708 uses order on the original cover even though the publisher catalogue displays authors alphabetically.

Deferred: Delaunay, Darracq and Éric Thomas do not have exact existing authority records. Several poor images and collective-work credits also require further evidence. No guessed author identity, no merged records and no stock adjustments.
""")
print(f'{len(rows)} notices, {len(credits)} credit links, {sum(x[5] is not None for x in rows)} years, {sum(x[6] is not None for x in rows)} editions')
