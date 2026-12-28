-- Compare French and English candidates, including translations and competing editions.
BEGIN READ ONLY;
SELECT book_id, title, subtitle, authors, publisher, publication_year,
       edition_label, volume, language, isbn
FROM public.book
WHERE title ~* 'topolog|analyse (r.elle|fonctionnelle|math.mat|complexe)|int.gration|espaces (m.triques|norm.s)|real analysis|mathematical analysis'
   OR authors ~* '(rudin|bartle|sherbert|munkres|hatcher|willard|royden|folland|kreyszig|schechter|sutherland|armstrong|apostol|howie|needham|shakarchi|alcock|trench|croom|buskes|bredon|spanier|dundas|rotman|massey|pedersen|goldberg|quef+.|br.zis|queff.lec|gourdon|rombaldi|garet)'
ORDER BY title, publication_year, book_id;
COMMIT;
