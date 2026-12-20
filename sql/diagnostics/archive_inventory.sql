-- Reconstruct the original inventory including the archived empty rows.
CREATE TEMP VIEW book_availability AS
 SELECT * FROM public.book_availability
 UNION ALL
 SELECT (jsonb_populate_record(NULL::public.book_availability,original_availability)).*
 FROM jury_fragment_archive;
\ir compare_rennes_sources.sql
