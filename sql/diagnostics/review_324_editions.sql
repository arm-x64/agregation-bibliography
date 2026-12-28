-- Candidate local editions for numerical analysis and optimization.
BEGIN READ ONLY;
SELECT book_id,title,subtitle,authors,publisher,publication_year,edition_label,volume,language,isbn
FROM public.book
WHERE authors ~* 'burden|faires|sauer|acton|epperson|sundaram|bertsimas|tsitsiklis|baldick|chong|zak\M|gill\M|murray|wright|bertsekas|boyd|vandenberghe|borwein|lewis|g.ler|ciarlet|allaire|demailly|bonnans|nocedal|rombaldi|az.|rockafellar'
   OR title ~* 'optimisation|optimization|analyse num.rique|numerical analysis|convex'
ORDER BY title, publication_year, book_id;
COMMIT;
