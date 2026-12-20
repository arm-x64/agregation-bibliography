\ir 130_caldero_series_part1.inc
DROP TABLE decision, reviewed, expected_books, expected_sources, expected_credits, unchanged_inventory, unchanged_imports, unchanged_dependencies, unchanged_people;
\ir 130_caldero_series_part2.inc
\ir ../diagnostics/verify_130_caldero_series.sql
