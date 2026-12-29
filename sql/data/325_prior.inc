-- Reuse the exact checkpoint manifests, including kinds and editorial notes.
\ir 321_dependencies.inc
\ir 322_dependencies.inc
\ir 323_dependencies.inc
\ir 324_dependencies.inc
CREATE TEMP TABLE prior_325 ON COMMIT DROP AS
 SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
 UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
 UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_323
 UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_324;
