SELECT raw_data FROM public.import_row JOIN public.import_batch USING(batch_id)
WHERE source_filename='ouvrages-candidats-325.csv' ORDER BY source_row_number;
