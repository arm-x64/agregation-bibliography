-- psql from repository root on the migration 006 catalog.
\set ON_ERROR_STOP on
BEGIN;
LOCK TABLE authors, book_author, book_record IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE alias_pair(old_name text PRIMARY KEY, keep_name text) ON COMMIT DROP;
INSERT INTO alias_pair VALUES
-- Same topology book (897/3059), Frido (1729/2386), Fourier (998/1606), V.V. Prasolov.
('Jean SAINT-RAYMOND','Jean SAINT RAYMOND'),
('Laurent CLAESSENS-DONADELLO','Laurent CLAESSENS'),
('Mohammed EL-AMRANI','Mohammed EL AMRANI'),
('Viktor V. PRASOLOV','Victor V. PRASOLOV');
CREATE TEMP VIEW directory AS SELECT author_id,concat_ws(' ',first_name,last_name,suffix) AS label FROM authors;
DO $$
DECLARE r record; src bigint; dest bigint;
BEGIN
 FOR r IN SELECT * FROM alias_pair LOOP
  SELECT author_id INTO STRICT src FROM directory WHERE label=r.old_name;
  SELECT author_id INTO STRICT dest FROM directory WHERE label=r.keep_name;
  UPDATE book_author SET author_id=dest WHERE author_id=src;
  UPDATE authors SET notes=concat_ws(E'\n',notes,'Also credited as '||r.old_name) WHERE author_id=dest;
  DELETE FROM authors WHERE author_id=src AND notes IS NULL;
  IF NOT FOUND THEN RAISE EXCEPTION 'Check notes for %',src; END IF;
 END LOOP;
END $$;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY, reference_id bigint, names text, incomplete boolean DEFAULT false) ON COMMIT DROP;
-- Reuse the ordered bylines from matching titles and editions.
INSERT INTO reviewed(book_id,reference_id) VALUES
(2585,511),(2657,613),(2759,1042),(2811,804),(2821,814),(2822,815),
(2887,912),(2904,926),(2917,944),(2918,945),(2919,946),(2920,947),
(606,350),(831,2838),(3178,707),(634,2671),(3037,389),(1043,329);
UPDATE reviewed r SET names=b.authors FROM book b WHERE b.book_id=r.reference_id;
-- Preserve only the named contributors. See data/review/authors/people.md.
INSERT INTO reviewed VALUES
(256,NULL,'Jean-Pierre RAMIS; André WARUSFEL',true),
(403,NULL,'Claude DESCHAMPS; François MOULIN',true),
(2533,NULL,'Luc ALBERT',true),
(2614,NULL,'Pierre CARTIER; Jean-Pierre KAHANE; Vladimir ARNOLD',true),
(1432,NULL,'Mark Anthony ARMSTRONG',false),
(586,NULL,'David COLLETT',false),(2628,NULL,'David COLLETT',false),
(888,NULL,'Christiane ROUSSEAU; Yvan SAINT-AUBIN',false),
(3167,NULL,'Brigitte LUCQUIN; Olivier PIRONNEAU',false);
INSERT INTO authors(first_name,last_name)
SELECT f,l FROM (VALUES ('Pierre','CARTIER'),('Mark Anthony','ARMSTRONG'),
 ('David','COLLETT'),('Yvan','SAINT-AUBIN'),('Olivier','PIRONNEAU')) n(f,l)
WHERE NOT EXISTS (SELECT FROM authors WHERE first_name=f AND last_name=l);
CREATE TEMP TABLE snapshot(book_id bigint,authors text,title text,v text,p text,y text,e text,i text,s text,a text) ON COMMIT DROP;
\copy snapshot FROM 'data/review/authors/baseline.tsv' WITH (FORMAT csv, DELIMITER E'\t', HEADER true)
DO $$
DECLARE r record; person record; aid bigint;
BEGIN
 FOR r IN SELECT * FROM reviewed LOOP
  IF r.names IS NULL OR NOT EXISTS (
   SELECT FROM book_record b JOIN snapshot s USING(book_id)
   WHERE b.book_id=r.book_id AND b.unresolved_authors=s.authors AND b.title=s.title)
   OR EXISTS(SELECT FROM book_author WHERE book_id=r.book_id)
  THEN RAISE EXCEPTION 'Unexpected credit %',r.book_id; END IF;
  FOR person IN SELECT * FROM unnest(string_to_array(r.names,'; ')) WITH ORDINALITY AS p(label,pos) LOOP
   SELECT author_id INTO STRICT aid FROM directory WHERE label=person.label;
   INSERT INTO book_author VALUES (r.book_id,aid,person.pos);
  END LOOP;
  UPDATE book_record SET unresolved_authors=NULL, additional_authors=r.incomplete WHERE book_id=r.book_id;
 END LOOP;
END $$;
SELECT b.book_id,b.authors FROM book b JOIN reviewed USING(book_id) ORDER BY 1;
DROP VIEW directory;
COMMIT;
