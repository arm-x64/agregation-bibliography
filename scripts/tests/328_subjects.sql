-- Run on a clean 327 restore in a single psql session.
\set ON_ERROR_STOP on
CREATE TEMP TABLE original AS TABLE public.book_record;
CREATE TEMP TABLE expected (book_id bigint PRIMARY KEY, subject text NOT NULL);
INSERT INTO expected VALUES
 (453,'Analyse complexe'), (526,'Analyse numérique; optimisation'), (529,'Combinatoire'),
 (756,'Algèbre linéaire'), (1030,'Statistique mathématique'), (1064,'Algèbre'),
 (1078,'Analyse réelle; mesure et intégration'), (1629,'Analyse réelle; analyse complexe'),
 (1693,'Analyse réelle'), (1695,'Probabilités'), (2412,'Théorie des nombres'),
 (3007,'Analyse fonctionnelle'), (3089,'Algèbre');
CREATE TEMP VIEW linked AS
 SELECT book_id FROM public.dependency UNION SELECT prerequisite_id FROM public.dependency;

DO $$
BEGIN
 IF (SELECT count(*) FROM original) <> 2316
 OR (SELECT count(subject) FROM original) <> 661
 OR (SELECT count(DISTINCT subject) FROM original) <> 230
 OR (SELECT count(*) FROM linked) <> 28
 OR (SELECT count(*) FROM original JOIN linked USING(book_id) WHERE subject IS NULL) <> 13
 THEN RAISE EXCEPTION 'Unexpected baseline'; END IF;
END $$;

\ir ../../sql/data/328_subjects.sql

DO $$
BEGIN
 IF (SELECT count(*) FROM public.book) <> 2316
 OR (SELECT count(subject) FROM public.book) <> 674
 OR EXISTS (SELECT FROM public.book JOIN linked USING(book_id) WHERE subject IS NULL)
 OR EXISTS (TABLE expected EXCEPT SELECT book_id,subject FROM public.book)
 OR EXISTS (
   SELECT FROM original a FULL JOIN public.book_record b USING(book_id)
   LEFT JOIN expected e USING(book_id)
   WHERE (to_jsonb(a)-'subject') IS DISTINCT FROM (to_jsonb(b)-'subject')
      OR (e.book_id IS NOT NULL AND a.subject IS NOT NULL)
      OR b.subject IS DISTINCT FROM coalesce(e.subject,a.subject)
 ) THEN RAISE EXCEPTION 'Unexpected subject or collateral change'; END IF;
END $$;
