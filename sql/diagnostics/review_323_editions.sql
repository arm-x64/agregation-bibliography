-- H79, X78, X84, X94, X103 and local equivalents, including measure theory.
BEGIN READ ONLY;
SELECT book_id, title, subtitle, authors, publisher, publication_year,
       edition_label, volume, language, isbn
FROM public.book
WHERE authors ~* 'detemple|webb|faticoni|beeler|brualdi|ross\M|meester|bertsekas|berstekas|tsitsiklis|blitzstein|hwang|larsen|marx|devore|berk\M|dekking|kraaikamp|lopuha|bain\M|engelhardt|hogg|mckean|craig|wackerly|mendenhall|scheaffer|rohatgi|saleh|rosenthal|pollard|shir[yi]a|billingsley|feller|casella|berger|doksum|bickel|hampel|ronchetti|rousseeuw|stahel|schervish|wasserman'
   OR title ~* 'combinato|d.nombrement|counting|probabil|statisti|measure|mesure|int.gration'
ORDER BY title, publication_year, book_id;
COMMIT;
