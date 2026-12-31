SELECT raw_data FROM public.import_row JOIN public.import_batch USING(batch_id)
WHERE source_filename='editions-329.csv' ORDER BY source_row_number;
