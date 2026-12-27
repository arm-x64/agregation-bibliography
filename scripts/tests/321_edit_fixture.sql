-- Simulate subsequent editorial work in the disposable cluster.
UPDATE public.dependency SET note = 'later editorial decision'
WHERE book_id = 3007 AND prerequisite_id = 1349;
