-- All roadmap authors (including the Debanath spelling), title fragments and local alternatives.
BEGIN READ ONLY;
SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,language,isbn
FROM public.book
WHERE authors ~* '\m(anton|rorres|strang|lay|mcdonald|boyce|di[ -]?prima|snider|saff|nagle|zill|wright|farlow|strauss|myint|deba?nath|pinsky|lang|demailly|allaire)\M'
   OR concat_ws(' ',title,subtitle) ~* 'differential equation|.quations? diff.rentiell|.quations? aux d.riv.es partielles|\mED[OP]\M|linear algebra|alg.bre lin.aire'
ORDER BY title, publication_year, book_id;
COMMIT;
