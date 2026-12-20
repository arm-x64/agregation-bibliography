WITH n AS (
 SELECT author_id, first_name, last_name,
 regexp_replace(lower(normalize(last_name,NFD)),'[^a-z]','','g') AS family,
 left(lower(normalize(first_name,NFD)),1) AS initial FROM authors
)
SELECT a.author_id,a.first_name,a.last_name,b.author_id,b.first_name,b.last_name
FROM n a JOIN n b ON a.author_id<b.author_id AND a.initial=b.initial
WHERE a.family=b.family OR (length(a.family)>=5 AND
 (a.family LIKE b.family||'%' OR b.family LIKE a.family||'%'));
SELECT count(*) FROM authors;
