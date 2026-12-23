"""Generate guarded 219 migration from explicit bibliographic decisions."""
from pathlib import Path
import re, json, sys
root=Path(sys.argv[1])
rows=[
(1650,'Vincent|BECK;Jérôme|MALICK;Gabriel|PEYRÉ','H&K',None,None,None),
(1668,'François|COMBES','Bréal',None,None,None),
(1697,'Franck|ELLUL','Dunod',2025,None,'9782100881895'),
(1713,'Daniel|FREDON','Dunod',2021,'3e édition','9782100822980'),
(1716,'François|COTTET-EMARD','De Boeck Supérieur',2021,'1re édition','9782807334274'),
(1717,'François|COTTET-EMARD','De Boeck Supérieur',2021,'1re édition','9782807334281'),
(1819,'Danièle|BEAUQUIER;Jean|BERSTEL;Philippe|CHRÉTIENNE',None,None,None,None),
(1849,'Mathieu|JAUME;Matthieu|JOURNAULT;Marie-Jeanne|LESOT;Pascal|MANOURY;Isabelle|MOUNIER','Ellipses',2020,None,None),
(1851,'René|CORI;Daniel|LASCAR','Dunod',2003,'Tome 1','9782100054527'),
(1852,'René|CORI;Daniel|LASCAR','Dunod',2020,'Tome 2','9782100807703'),
(1853,'René|DAVID;Karim|NOUR;Christophe|RAFFALLI','Dunod',None,None,None),
(1877,'Franz|BAADER;Tobias|NIPKOW','Cambridge University Press',None,None,None),
]
rows.extend((i,'Serge|FRANCINOU;Hervé|GIANELLA;Serge|NICOLAS','Cassini',None,None,None) for i in range(2198,2205))
new_names=[('Franck','ELLUL'),('Daniel','FREDON'),('François','COTTET-EMARD'),('Matthieu','JOURNAULT'),('Marie-Jeanne','LESOT'),('Pascal','MANOURY'),('Isabelle','MOUNIER'),('Tobias','NIPKOW')]
evidence={}
for line in (root/'batch005/03-audit_reviewed_metadata.log').read_text().splitlines():
 if 'evidence = "{' in line:
  obj=json.loads(line.split('evidence = "',1)[1].rsplit('"\t',1)[0]);evidence[obj['book_id']]=obj
def lit(v): return 'NULL' if v is None else str(v) if isinstance(v,int) else "'"+v.replace("'","''")+"'"
def tup(*v):return '('+','.join(map(lit,v))+')'
credits=[];fields=[]
for id,names,pub,year,edition,isbn in rows:
 b=evidence[id];assert b['authors'] is None and b['unresolved_authors'] is None and b['isbn'] is None and not b['additional_authors']
 assert b['publisher'] is None
 for pos,name in enumerate(names.split(';'),1):
  first,last=name.split('|');credits.append(tup(id,pos,first,last,b['title']))
 fields.append(tup(id,b['title'],b['publisher'],pub,b['year'],year,b['edition'],edition,isbn))
template=Path('sql/data/218_metadata_new_authorities.sql').read_text()
for table,vals,next_table in [('new_author',[tup(*n) for n in new_names],'credit_review'),('credit_review',credits,'field_review'),('field_review',fields,'old_books')]:
 template=re.sub(r'(INSERT INTO '+table+r' VALUES)\s+.*?(\nCREATE TEMP TABLE '+next_table+r')',lambda m:m[1]+'\n'+',\n'.join(vals)+';'+m[2],template,count=1,flags=re.S)
template=template.replace('FROM authors)<>1089','FROM authors)<>1092').replace('FROM book_author)<>3363','FROM book_author)<>3374')
# Replace final expected counts only.
template=template.replace('FROM authors)<>1092 THEN','FROM authors)<>1100 THEN').replace('FROM book_author)<>3374 THEN','FROM book_author)<>'+str(3374+len(credits))+' THEN')
template=template.replace('book_id=1686 AND author_id=810','book_id=1718 AND author_id=810')
Path('sql/data/219_metadata_source_credits.sql').write_text(template)
Path('sql/data/219_metadata_source_credits_preview.sql').write_text(template.replace('COMMIT;','ROLLBACK;'))
print('notices',len(rows),'credits',len(credits),'new authorities',len(new_names),'ISBN',sum(x[5] is not None for x in rows))
