-- ============================================================
-- data/01_set_exam_center_address.sql
-- Address and phone of the exam center (the oral). Safe to re-run.
-- Requires sql/migrations/002_add_location_address.sql.
-- ============================================================

UPDATE location
SET address = 'Lycée Kléber'    || E'\n' ||
              '25, place de Bordeaux' || E'\n' ||
              '67082 Strasbourg Cedex' || E'\n' ||
              'France',
    phone = '03 88 14 31 00'
WHERE name = 'Exam center library';

SELECT location_id, name, kind, exam_id, address, phone
FROM location
WHERE name = 'Exam center library';
