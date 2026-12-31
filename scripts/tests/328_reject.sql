-- Fixtures and failed migration roll back together when ON_ERROR_STOP disconnects.
BEGIN;
\if :edition
 UPDATE public.book_record SET edition_label='3e édition' WHERE book_id=756;
\elif :isbn
 UPDATE public.book_record SET isbn='9782807332232' WHERE book_id=1695;
\elif :source
 DELETE FROM public.book_source WHERE book_id=529;
\else
 UPDATE public.book_record SET subject='Classement indépendant' WHERE book_id=3089;
\endif
\ir ../../sql/data/328_subjects.inc
ROLLBACK;
