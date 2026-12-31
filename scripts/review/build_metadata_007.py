"""Generate batch 220 from explicitly verified full author lists."""
from pathlib import Path
import re,json,sys
root=Path(sys.argv[1])
sage='Alexandre|CASAMAYOU-BOUCAU;Nathann|COHEN;Guillaume|CONNAN;Thierry|DUMONT;Laurent|FOUSSE;François|MALTEY;Matthias|MEULIEN;Marc|MEZZAROBBA;Clément|PERNET;Nicolas M.|THIÉRY;Paul|ZIMMERMANN'
rows=[
(559,sage,'CreateSpace',2013,None,None,168),
(972,sage,'CreateSpace',2013,None,None,168),
(955,'Alain|YGER','Ellipses',2018,None,'9782340024212',1002),
(968,'Alin|BOSTAN;Frédéric|CHYZAK;Marc|GIUSTI;Romain|LEBRETON;Grégoire|LECERF;Bruno|SALVY;Éric|SCHOST','HAL Inria',2017,None,None,127),
(985,'Thérèse|HARDIN;Mathieu|JAUME;François|PESSAUX;Véronique|VIGUIÉ DONZEAU-GOUGE','ISTE',None,None,None,448),
(1550,'Thomas H.|CORMEN;Charles E.|LEISERSON;Ronald L.|RIVEST;Clifford|STEIN','Dunod',2010,'3e édition','9782100545261',226),
(1929,'Dany-Jack|MERCIER;Jean-Étienne|ROMBALDI','Publibook',2013,None,'9782342009415',None),
(2171,'Guillaume|CONNAN;Stéphane|GROGNET','Dunod',2008,None,None,None),
(2387,'Pierre|LE BARBENCHON;Didier|LESESVRE;Pierre|MONTAGNON;Théo|PIERRON','Dunod',2020,None,None,None),
]
new_names=[('François','PESSAUX'),('Véronique','VIGUIÉ DONZEAU-GOUGE'),('Stéphane','GROGNET'),('Nathann','COHEN'),('Thierry','DUMONT'),('Laurent','FOUSSE'),('Matthias','MEULIEN'),('Marc','MEZZAROBBA'),('Clément','PERNET'),('Nicolas M.','THIÉRY')]
evidence={}
for line in (root/'batch006/03-audit_reviewed_metadata.log').read_text().splitlines():
 if 'evidence = "{' in line:
  obj=json.loads(line.split('evidence = "',1)[1].rsplit('"\t',1)[0]);evidence[obj['book_id']]=obj
def lit(v): return 'NULL' if v is None else str(v) if isinstance(v,int) else "'"+v.replace("'","''")+"'"
def tup(*v):return '('+','.join(map(lit,v))+')'
credits=[];fields=[];partial=[]
for id,names,pub,year,edition,isbn,first_id in rows:
 b=evidence[id];assert b['unresolved_authors'] is None and b['isbn'] is None and b['additional_authors']==(first_id is not None)
 for pos,name in enumerate(names.split(';'),1):
  if pos==1 and first_id is not None:
   partial.append(tup(id,first_id,b['title']));continue
  first,last=name.split('|');credits.append(tup(id,pos,first,last,b['title']))
 fields.append(tup(id,b['title'],b['publisher'],pub,b['year'],year,b['edition'],edition,isbn))
template=Path('sql/data/218_metadata_new_authorities.sql').read_text()
for table,vals,next_table in [('new_author',[tup(*n) for n in new_names],'credit_review'),('credit_review',credits,'field_review'),('field_review',fields,'old_books')]:
 template=re.sub(r'(INSERT INTO '+table+r' VALUES)\s+.*?(\nCREATE TEMP TABLE '+next_table+r')',lambda m:m[1]+'\n'+',\n'.join(vals)+';'+m[2],template,count=1,flags=re.S)
template=template.replace('CREATE TEMP TABLE old_books', 'CREATE TEMP TABLE partial_review(id bigint PRIMARY KEY,first_author_id bigint,expected_title text) ON COMMIT DROP;\nINSERT INTO partial_review VALUES\n'+',\n'.join(partial)+';\nCREATE TEMP TABLE old_books',1)
template=template.replace('FROM authors)<>1089','FROM authors)<>1100').replace('FROM book_author)<>3363','FROM book_author)<>3420')
template=template.replace('FROM authors)<>1092 THEN','FROM authors)<>1110 THEN').replace('FROM book_author)<>3374 THEN','FROM book_author)<>'+str(3420+len(credits))+' THEN')
template=template.replace('book_id=1686 AND author_id=810','book_id=2198 AND author_id=360')
template=template.replace("b.additional_authors OR EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id)","(b.additional_authors IS DISTINCT FROM EXISTS(SELECT FROM partial_review p WHERE p.id=v.id)) OR (NOT b.additional_authors AND EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id))")
template=template.replace("IF EXISTS(SELECT FROM field_review v LEFT", "IF EXISTS(SELECT FROM partial_review p LEFT JOIN book_record b ON b.book_id=p.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM p.expected_title OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=p.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=p.id AND a.author_id=p.first_author_id AND a.position=1)) THEN RAISE EXCEPTION 'Partial credit precondition failed'; END IF;\n IF EXISTS(SELECT FROM field_review v LEFT",1)
template=template.replace('UPDATE book_record b SET publisher=', 'UPDATE book_record SET additional_authors=false WHERE book_id IN (SELECT id FROM partial_review);\nUPDATE book_record b SET publisher=')
template=template.replace("-'edition_label'-'isbn'","-'edition_label'-'isbn'-'additional_authors'")
template=template.replace("IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher", "IF EXISTS(SELECT FROM old_books s JOIN book_record b USING(book_id) WHERE b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM partial_review p WHERE p.id=b.book_id))) THEN RAISE EXCEPTION 'Unexpected partial flag change'; END IF;\n IF EXISTS(SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher",1)
template=template.replace("CREATE TEMP TABLE inserted_authors", """DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=565 AND first_name='Rémi' AND last_name='LEBRETON' AND suffix IS NULL) OR EXISTS(SELECT FROM authors WHERE first_name='Romain' AND last_name='LEBRETON') OR (SELECT count(*) FROM book_author WHERE author_id=565)<>2 OR (SELECT count(*) FROM book_author a JOIN book_record b USING(book_id) WHERE a.author_id=565 AND a.book_id IN (1032,1110) AND a.position=4 AND b.title='Algorithmes efficaces en calcul formel')<>2 THEN RAISE EXCEPTION 'Lebreton authority precondition failed'; END IF;
END $$;
UPDATE authors SET first_name='Romain' WHERE author_id=565;
UPDATE old_authors SET first_name='Romain' WHERE author_id=565;
CREATE TEMP TABLE inserted_authors""",1)
Path('sql/data/220_metadata_full_author_lists.sql').write_text(template)
Path('sql/data/220_metadata_full_author_lists_preview.sql').write_text(template.replace('COMMIT;','ROLLBACK;'))
print('notices',len(rows),'partial',len(partial),'new credits',len(credits),'new identities',len(new_names))
