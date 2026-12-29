-- A dedicated scratch database only; exercises every duplicate grouping and
-- the original exclusions for missing/blank normalised title, author or ISBN.
CREATE TABLE public.book (
    book_id bigint PRIMARY KEY, title text, authors text, isbn text,
    publication_year integer, publisher text, edition_label text, volume text
);
INSERT INTO public.book VALUES
    (1, 'Algèbre générale', 'J. Martin', '978-1234567890', 2000, 'Editeur', '1', 'A'),
    (2, ' ALGÈBRE  GÉNÉRALE ', 'j. martin ', '978 1234567890', 2000, 'EDITEUR', '1', 'a'),
    (3, 'Algèbre générale', 'J. Martin', NULL, 2000, 'Other', NULL, NULL),
    (4, 'Algèbre générale', 'J. Martin', '', 2010, 'Editeur', '2', 'B'),
    (5, 'Algèbre générale', 'J. Martin', NULL, NULL, NULL, NULL, NULL),
    (6, 'Algèbre générale', 'J. Martin', NULL, NULL, NULL, NULL, NULL),
    (7, 'Algèbre générale', NULL, NULL, 2000, 'Editeur', '1', 'A'),
    (8, 'Algèbre générale', '  ', ' -- ', 2000, 'Editeur', '1', 'A'),
    (9, NULL, 'J. Martin', '9781234567890', 2000, 'Editeur', '1', 'A'),
    (10, ' ', 'J. Martin', NULL, 2000, 'Editeur', '1', 'A'),
    (11, ' ', 'J. Martin', NULL, 2000, 'Editeur', '1', 'A'),
    (12, 'Other title', 'J. Martin', ' -- ', 2000, 'Editeur', '1', 'A');
