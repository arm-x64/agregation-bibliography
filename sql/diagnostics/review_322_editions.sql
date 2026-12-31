-- Draw.io H70, H110, H127, X24 and X73, including local alternatives.
BEGIN READ ONLY;
SELECT book_id, title, subtitle, authors, publisher, publication_year,
       edition_label, volume, language, isbn
FROM public.book
WHERE authors ~* 'burton|koshy|rosen|gallian|rotman|axler|lang\M|treil|shilov|silverman|hungerford|dummit|foote|isaacs|aluffi|cohn|vinberg|atiyah|macdonald|niven|zuckerman|montgomery|marcus'
   OR title ~* 'algebra|algèbre|arithm.tique|th.orie des nombres|corps de nombres|number fields|number theory|theory of numbers'
ORDER BY title, publication_year, book_id;
COMMIT;
