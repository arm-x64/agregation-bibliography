SELECT json_build_object(
 'books', (SELECT json_agg(b ORDER BY book_id) FROM public.book b),
 'dependencies', (SELECT json_agg(d ORDER BY book_id,prerequisite_id) FROM public.dependency d)
);
