-- Include competing editions and translations before selecting individual IDs.
BEGIN READ ONLY;
SELECT book_id, title, subtitle, authors, publisher, publication_year,
       edition_label, volume, language, isbn
FROM public.book
WHERE authors ~* '(rudin|bartle|sherbert|munkres|hatcher|willard|royden|folland|kreyszig|schechter|sutherland|armstrong|apostol|howie|needham|shakarchi|alcock|trench|croom|buskes|bredon|spanier|dundas|rotman|massey|pedersen|goldberg)'
   OR title ~* 'topology|real analysis|mathematical analysis'
ORDER BY title, publication_year, book_id;
COMMIT;
