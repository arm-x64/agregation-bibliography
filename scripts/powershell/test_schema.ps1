<#
.SYNOPSIS
    Tests the SQL schema on throw-away databases. Your real database is only read.

.DESCRIPTION
    1. Fresh install: runs sql/01..08 on an empty database, then checks that
       cycles, self-dependencies, duplicates and cycle-creating updates are
       rejected, and that the analysis views return the expected study order.
    2. Availability: checks exam-day status and copy counts, that each exam only
       counts its own exam center, and that the loader creates one book per
       volume, flags inconsistent rows and ambiguous multi-volume ISBNs,
       normalizes ISBN matching, and parses only supported year formats.
    3. Cycle detection: disables the trigger, forces a cycle, and checks that
       sql/10_validate_database.sql reports it.
    4. Migration (unless -SkipMigration or the source is already up to date):
       restores a pg_dump of SourceDatabase into a scratch database and runs
       the migration that applies to its state (001 for the old work/edition
       schema, 003 if it predates exams), then checks the exam center and runs
       sql/09_load_books_from_import.sql.

    Scratch databases are dropped at the end, even on failure.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    ./scripts/powershell/test_schema.ps1  # add -SkipMigration to skip the migration test
#>
[CmdletBinding()]
param(
    [string]$PgHost = 'localhost',
    [string]$User,
    [string]$SourceDatabase = 'agregation_bibliography',
    [string]$PsqlPath = 'psql',
    [string]$PgDumpPath = 'pg_dump',
    [switch]$SkipMigration
)

if (-not $env:PGPASSWORD) {
    throw 'Set $env:PGPASSWORD before running this script.'
}

# The SQL files contain accented characters.
$env:PGCLIENTENCODING = 'UTF8'

$psql = $PsqlPath
$pgDump = $PgDumpPath
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$sqlDir = Join-Path $projectRoot 'sql'
$connectionArgs = @('-h', $PgHost)
if ($User) { $connectionArgs = @('-U', $User) + $connectionArgs }

$suffix = Get-Date -Format 'yyyyMMddHHmmss'
$freshDb = "agreg_test_fresh_$suffix"
$migrationDb = "agreg_test_migration_$suffix"
$fixDb = "agreg_test_fix_$suffix"
$completeDb = "agreg_test_complete_$suffix"
$mappingDb = "agreg_test_mapping_$suffix"
$dupDb = "agreg_test_dup_$suffix"
$skipMigrationRequested = $SkipMigration.IsPresent
$dumpFile = Join-Path ([System.IO.Path]::GetTempPath()) "agreg_dump_$suffix.sql"

# Runs SQL (from -Sql or -File) and returns the output. Throws on error.
function Invoke-Sql {
    param([string]$Database, [string]$Sql, [string]$File)

    $base = $connectionArgs + @('-d', $Database, '-X', '-q', '-t', '-A', '-v', 'ON_ERROR_STOP=1')
    if ($File) {
        $output = & $psql @base -f $File 2>&1
    }
    else {
        $output = $Sql | & $psql @base 2>&1
    }
    if ($LASTEXITCODE -ne 0) {
        throw "psql failed on '$Database': $($output | Out-String)"
    }
    ($output | Out-String).Trim()
}

function Assert-Rejected {
    param([string]$Database, [string]$Sql, [string]$Label)

    $null = $Sql | & $psql @connectionArgs -d $Database -X -q -v ON_ERROR_STOP=1 2>&1
    if ($LASTEXITCODE -eq 0) { throw "FAIL: '$Label' was accepted." }
    Write-Host "  ok, rejected: $Label"
}

function Assert-Equal {
    param($Actual, $Expected, [string]$Label)

    if ("$Actual" -ne "$Expected") {
        throw "FAIL: $Label. Expected '$Expected', got '$Actual'."
    }
    Write-Host "  ok: $Label"
}

function New-ScratchDatabase([string]$Name) {
    Invoke-Sql -Database postgres -Sql "CREATE DATABASE `"$Name`"" | Out-Null
}

function Remove-ScratchDatabase([string]$Name) {
    $null = "DROP DATABASE IF EXISTS `"$Name`" WITH (FORCE)" |
        & $psql @connectionArgs -d postgres -X -q 2>&1
}

try {
    Write-Host "== Fresh install on $freshDb"
    New-ScratchDatabase $freshDb
    foreach ($script in '01_create_book', '02_create_dependency', '03_prevent_dependency_cycles',
                        '04_create_location_and_availability', '05_create_import_staging',
                        '06_create_import_book_candidate_view', '07_create_analysis_views',
                        '08_create_availability_views') {
        Invoke-Sql -Database $freshDb -File (Join-Path $sqlDir "$script.sql") | Out-Null
    }
    Write-Host '  ok: scripts applied'

    # Graph: A->B, A->E, B->C, B->D (recommended), B->E
    Invoke-Sql -Database $freshDb -Sql @'
INSERT INTO book(title) VALUES ('A'),('B'),('C'),('D'),('E');
INSERT INTO dependency(book_id, prerequisite_id, kind) VALUES
    (1,2,'ESSENTIAL'), (2,3,'ESSENTIAL'), (2,4,'RECOMMENDED'),
    (2,5,'ESSENTIAL'), (1,5,'ESSENTIAL');
'@ | Out-Null

    Assert-Rejected $freshDb 'INSERT INTO dependency(book_id, prerequisite_id) VALUES (3,1);' 'direct-chain cycle (C depends on A)'
    Assert-Rejected $freshDb 'INSERT INTO dependency(book_id, prerequisite_id) VALUES (5,1);' 'cycle through a longer path (E depends on A)'
    Assert-Rejected $freshDb 'INSERT INTO dependency(book_id, prerequisite_id) VALUES (4,4);' 'self-dependency'
    Assert-Rejected $freshDb 'INSERT INTO dependency(book_id, prerequisite_id) VALUES (1,2);' 'duplicate pair'
    Assert-Rejected $freshDb "INSERT INTO dependency(book_id, prerequisite_id, kind) VALUES (3,4,'WHATEVER');" 'invalid kind'
    Assert-Rejected $freshDb 'UPDATE dependency SET book_id = 5, prerequisite_id = 1 WHERE book_id = 1 AND prerequisite_id = 5;' 'update that creates a cycle'

    Invoke-Sql -Database $freshDb -Sql 'UPDATE dependency SET prerequisite_id = 4 WHERE book_id = 1 AND prerequisite_id = 5;' | Out-Null
    Write-Host '  ok: harmless update accepted'

    $order = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(title, ',' ORDER BY study_position) FROM book_study_order;"
    Assert-Equal $order 'C,D,E,B,A' 'study order'

    $starting = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(title || ':' || total_dependents, ',' ORDER BY title) FROM book_starting_points;"
    Assert-Equal $starting 'C:2,D:2,E:2' 'starting points'

    Write-Host '== Availability (books A..E are ids 1..5)'
    Invoke-Sql -Database $freshDb -Sql "UPDATE location SET address = E'Lycée Kléber\n25, place de Bordeaux', phone = '03 88 14 31 00' WHERE name = 'Exam center library';" | Out-Null
    $addr = Invoke-Sql -Database $freshDb -Sql "SELECT phone FROM location WHERE name = 'Exam center library' AND address LIKE 'Lycée Kléber%';"
    Assert-Equal $addr '03 88 14 31 00' 'exam center address and phone stored'
    Assert-Rejected $freshDb "INSERT INTO location(name, kind, exam_id) VALUES ('Second center', 'EXAM_CENTER', (SELECT exam_id FROM exam WHERE name = 'Mathematics'));" 'second exam center for the same exam'
    Assert-Rejected $freshDb "INSERT INTO location(name, kind) VALUES ('Center without exam', 'EXAM_CENTER');" 'exam center without an exam'
    Assert-Rejected $freshDb "INSERT INTO location(name, kind, exam_id) VALUES ('Library with exam', 'LIBRARY', (SELECT exam_id FROM exam WHERE name = 'Mathematics'));" 'non-center location attached to an exam'
    Assert-Rejected $freshDb "INSERT INTO book_availability(book_id, location_id, copies) VALUES (1, 1, -1);" 'negative copies'

    Invoke-Sql -Database $freshDb -Sql @'
INSERT INTO location(name, kind) VALUES ('Library X', 'LIBRARY'), ('Library Y', 'LIBRARY');
INSERT INTO book_availability(book_id, location_id, copies, url) VALUES
    -- A: only in other libraries, so it must be bought
    (1, (SELECT location_id FROM location WHERE name = 'Library X'), 1, NULL),
    (1, (SELECT location_id FROM location WHERE name = 'Library Y'), 2, NULL),
    -- B: one copy at the exam center, C: three copies
    (2, (SELECT location_id FROM location WHERE name = 'Exam center library'), 1, NULL),
    (3, (SELECT location_id FROM location WHERE name = 'Exam center library'), 3, NULL),
    -- D: online only
    (4, (SELECT location_id FROM location WHERE kind = 'ONLINE'), NULL, 'https://example.org/d.pdf'),
    -- E: listed at the exam center, count unknown
    (5, (SELECT location_id FROM location WHERE name = 'Exam center library'), NULL, NULL);
'@ | Out-Null

    $access = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(title || ':' || exam_day_status || ':' || exam_day_copies, ',' ORDER BY book_id) FROM book_access WHERE book_id <= 5 AND exam = 'Mathematics';"
    Assert-Equal $access 'A:MUST_BUY:0,B:AVAILABLE:1,C:AVAILABLE:3,D:MUST_BUY:0,E:COUNT_UNKNOWN:0' 'exam-day status and copies'

    $others = Invoke-Sql -Database $freshDb -Sql "SELECT other_library_copies || '/' || other_libraries FROM book_access WHERE title = 'A' AND exam = 'Mathematics';"
    Assert-Equal $others '3/2' 'other library copies and number of libraries for A'

    $online = Invoke-Sql -Database $freshDb -Sql "SELECT available_online FROM book_access WHERE title = 'D' AND exam = 'Mathematics';"
    Assert-Equal $online 't' 'online access detected without counting as a copy'

    Write-Host '== Second exam with its own center'
    Invoke-Sql -Database $freshDb -Sql @'
INSERT INTO exam(name) VALUES ('Computer science');
INSERT INTO location(name, kind, exam_id)
VALUES ('Computer science center library', 'EXAM_CENTER', (SELECT exam_id FROM exam WHERE name = 'Computer science'));
-- B is held at the computer science center (2 copies); A is held by neither exam center.
INSERT INTO book_availability(book_id, location_id, copies)
VALUES (2, (SELECT location_id FROM location WHERE name = 'Computer science center library'), 2),
       (1, (SELECT location_id FROM location WHERE name = 'Computer science center library'), 0);
'@ | Out-Null

    $maths = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(title || ':' || exam_day_copies, ',' ORDER BY book_id) FROM book_access WHERE book_id <= 3 AND exam = 'Mathematics';"
    Assert-Equal $maths 'A:0,B:1,C:3' 'Mathematics ignores the other exam center'

    $cs = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(title || ':' || exam_day_copies, ',' ORDER BY book_id) FROM book_access WHERE book_id <= 3 AND exam = 'Computer science';"
    Assert-Equal $cs 'A:0,B:2,C:0' 'Computer science counts only its own center'

    Write-Host '== Loader on synthetic staging rows'
    Invoke-Sql -Database $freshDb -Sql "INSERT INTO book(title, isbn) VALUES ('Existing formatted ISBN', '2-7298-3903-8');" | Out-Null
    Invoke-Sql -Database $freshDb -Sql @'
WITH holdings AS (
    INSERT INTO import_batch(source_filename, batch_status)
    VALUES ('agreg.org__data__uploads__rapports__rapport_2026.csv', 'IMPORTED') RETURNING batch_id
), other AS (
    INSERT INTO import_batch(source_filename, batch_status)
    VALUES ('other.csv', 'IMPORTED') RETURNING batch_id
)
INSERT INTO import_row(batch_id, source_row_number, raw_data)
SELECT holdings.batch_id, v.n,
       jsonb_build_object('Auteurs', 'Auth', 'Titre et tomes', v.t,
                          'Nombre(s) d' || chr(8217) || 'exemplaires', v.c,
                          'ISBN', v.i, 'Année', v.y)
FROM holdings, (VALUES
    (1, 'Set ' || chr(8212) || ' Tome 1 ' || chr(8212) || ' Tome 2', '3ex.; 1ex.', NULL, NULL),
    (2, 'Single', '2ex.', NULL, NULL),
    (3, 'Merged One Publisher Two', '2ex.; 1ex.', NULL, NULL),
    (4, 'No count', '', NULL, NULL),
    (5, 'Set ISBN ' || chr(8212) || ' Tome 1 ' || chr(8212) || ' Tome 2', '3ex.; 1ex.', '2-7298-3903-8', NULL)
) AS v(n, t, c, i, y)
UNION ALL
SELECT other.batch_id, v.n, jsonb_build_object('title', v.t, 'ISBN', v.i, 'year', v.y)
FROM other, (VALUES
    (1, 'Other', '2-7298-3903-8', NULL),
    (2, 'Other again', '2729839038', NULL),
    (3, 'Ambiguous year', NULL, 'Revised edition 1999'),
    (4, 'Year range', NULL, '2017–2018')
) AS v(n, t, i, y);
'@ | Out-Null
    Invoke-Sql -Database $freshDb -File (Join-Path $sqlDir '09_load_books_from_import.sql') | Out-Null

    $copies = Invoke-Sql -Database $freshDb -Sql @'
SELECT string_agg(b.title || '/' || coalesce(b.volume, '-') || '=' || coalesce(a.copies::text, '?'),
                  ',' ORDER BY b.title, b.volume)
FROM book b
JOIN book_availability a ON a.book_id = b.book_id
JOIN location l ON l.location_id = a.location_id
WHERE l.name = 'Exam center library' AND b.title IN ('Set', 'Single', 'No count');
'@
    Assert-Equal $copies 'No count/-=?,Set/Tome 1=3,Set/Tome 2=1,Single/-=2' 'one book per volume with its own copies'

    $merged = Invoke-Sql -Database $freshDb -Sql "SELECT processing_status || '/' || (SELECT COUNT(*) FROM book WHERE title LIKE 'Merged%') FROM import_row WHERE raw_data->>'Titre et tomes' = 'Merged One Publisher Two';"
    Assert-Equal $merged 'REVIEW_REQUIRED/0' 'mismatching volumes and counts flagged, no book guessed'

    $multiIsbn = Invoke-Sql -Database $freshDb -Sql "SELECT processing_status || '/' || (SELECT COUNT(*) FROM book WHERE title LIKE 'Set ISBN%') FROM import_row WHERE raw_data->>'Titre et tomes' LIKE 'Set ISBN%';"
    Assert-Equal $multiIsbn 'REVIEW_REQUIRED/0' 'multi-volume ISBN flagged for manual review'

    $isbn = Invoke-Sql -Database $freshDb -Sql "SELECT (SELECT COUNT(*) FROM book WHERE upper(regexp_replace(isbn, '[^0-9Xx]', '', 'g')) = '2729839038') || '/' || (SELECT COUNT(*) FROM book_source s JOIN book b ON b.book_id = s.book_id WHERE upper(regexp_replace(b.isbn, '[^0-9Xx]', '', 'g')) = '2729839038');"
    Assert-Equal $isbn '1/2' 'formatted existing ISBN links both rows to one book'

    $years = Invoke-Sql -Database $freshDb -Sql "SELECT coalesce((SELECT publication_year::text FROM book WHERE title = 'Ambiguous year'), 'NULL') || '/' || (SELECT publication_year::text FROM book WHERE title = 'Year range');"
    Assert-Equal $years 'NULL/2017' 'ambiguous year text ignored, year range parsed'

    Write-Host '== Extra columns of the newer CSV layouts'
    Invoke-Sql -Database $freshDb -Sql @'
WITH batch AS (
    INSERT INTO import_batch(source_filename, batch_status)
    VALUES ('layout_extra.csv', 'IMPORTED') RETURNING batch_id
)
INSERT INTO import_row(batch_id, source_row_number, raw_data)
SELECT batch.batch_id, v.n, v.d::jsonb
FROM batch, (VALUES
    (1, '{"title":"Layout notes","author":"A","publisher":"","notes":"verify the edition","source":"https://example.org/a","cote":"03.58 PER 26","reference_key":"k1","lessons":"101;102"}'),
    (2, '{"title":"Layout url","source_url":"https://example.org/b"}'),
    (3, '{"Titre":"Layout ref","URL / Référence":"https://example.org/c"}')
) AS v(n, d);
'@ | Out-Null
    Invoke-Sql -Database $freshDb -File (Join-Path $sqlDir '09_load_books_from_import.sql') | Out-Null

    $mapped = Invoke-Sql -Database $freshDb -Sql @'
SELECT concat_ws('|', source_url_raw, shelf_mark_raw, reference_key_raw, lessons_raw, coalesce(publisher_raw, 'NULL'))
FROM import_book_candidate WHERE source_filename = 'layout_extra.csv' AND source_row_number = 1;
'@
    Assert-Equal $mapped 'https://example.org/a|03.58 PER 26|k1|101;102|NULL' 'source, cote, reference_key, lessons mapped; empty cell is NULL'
    $urls = Invoke-Sql -Database $freshDb -Sql "SELECT string_agg(source_url_raw, ',' ORDER BY source_row_number) FROM import_book_candidate WHERE source_filename = 'layout_extra.csv';"
    Assert-Equal $urls 'https://example.org/a,https://example.org/b,https://example.org/c' 'source, source_url and URL / Référence all map to source_url_raw'
    $note = Invoke-Sql -Database $freshDb -Sql "SELECT notes FROM book WHERE title = 'Layout notes';"
    Assert-Equal $note 'verify the edition' 'CSV notes copied to book.notes'

    Write-Host '== Duplicate guard of scripts/python/import_csv.py'
    if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
        Write-Warning 'uv not found; duplicate guard test skipped.'
    }
    else {
        $guardCsv = Join-Path $env:TEMP "agreg_guard_$suffix.csv"
        "title,author`nGuard book,Someone" | Set-Content -Encoding UTF8 $guardCsv
        $savedUrl = $env:DATABASE_URL
        $env:DATABASE_URL = if ($PgHost.StartsWith('/')) { "postgresql://$User@/${freshDb}?host=$PgHost" } else { "postgresql://$User@$PgHost/$freshDb" }
        try {
            $importer = Join-Path $projectRoot 'scripts\python\import_csv.py'
            $first = uv run python $importer $guardCsv 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "FAIL: first import failed: $first" }
            $second = uv run python $importer $guardCsv 2>&1 | Out-String
            if ($LASTEXITCODE -eq 0 -or $second -notmatch 'Already imported') { throw "FAIL: second import was not refused: $second" }
            Write-Host '  ok, rejected: importing the same file twice'
            $third = uv run python $importer $guardCsv --allow-duplicate 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "FAIL: --allow-duplicate import failed: $third" }
            Write-Host '  ok: --allow-duplicate imports it again'
        }
        finally {
            $env:DATABASE_URL = $savedUrl
            Remove-Item $guardCsv -ErrorAction SilentlyContinue
        }
    }

    Write-Host '== Duplicate detection and merge (scripts/python/find_duplicate_books.py, merge_duplicate_books.py)'
    if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
        Write-Warning 'uv not found; duplicate detection and merge tests skipped.'
    }
    else {
        New-ScratchDatabase $dupDb
        foreach ($script in '01_create_book', '02_create_dependency', '03_prevent_dependency_cycles',
                            '04_create_location_and_availability', '05_create_import_staging') {
            Invoke-Sql -Database $dupDb -File (Join-Path $sqlDir "$script.sql") | Out-Null
        }
        Invoke-Sql -Database $dupDb -Sql @'
INSERT INTO book(title, authors, publisher, publication_year, isbn, volume) VALUES
 ('Algèbre linéaire', 'Joseph Grifone', 'Éditions Cépaduès', 2019, '2364936737', NULL),   -- 1 survivor
 ('Algèbre linéaire', 'GRIFONE J.', NULL, NULL, NULL, NULL),                              -- 2
 ('Algèbre Linéaire', 'Grifone', NULL, NULL, NULL, NULL),                                 -- 3
 ('Cours de mathématiques', 'J.M. Arnaudiès; H. Fraysse', NULL, NULL, NULL, NULL),        -- 4
 ('Cours de mathématiques', 'Arnaudiès; Bertin', NULL, NULL, NULL, NULL),                 -- 5 other authors
 ('Géométrie', 'Berger', NULL, 1977, NULL, NULL),                                         -- 6
 ('Géométrie', 'Berger', NULL, 2009, NULL, NULL),                                         -- 7 other year
 ('Exercices corrigés', 'Ahuès', NULL, NULL, NULL, NULL),                                 -- 8 the set
 ('Exercices corrigés', 'Ahuès', NULL, NULL, NULL, 'Tome 1'),                             -- 9 one volume
 ('Théorie des groupes', 'Delcourt', NULL, NULL, NULL, NULL),                             -- 10
 ('Théorie des groupes', 'Delcourt', NULL, NULL, NULL, NULL),                             -- 11 same location as 10
 ('Titre sans auteur', NULL, NULL, NULL, NULL, NULL),                                     -- 12
 ('Titre sans auteur', 'Quelqu''un', NULL, NULL, NULL, NULL);                             -- 13
INSERT INTO book_availability(book_id, location_id, copies)
SELECT b, (SELECT location_id FROM location WHERE name = 'Exam center library'), c
FROM (VALUES (2, 2), (10, 1), (11, 3)) AS v(b, c);
WITH batch AS (INSERT INTO import_batch(source_filename, batch_status) VALUES ('dup.csv', 'IMPORTED') RETURNING batch_id),
     rows AS (INSERT INTO import_row(batch_id, source_row_number, raw_data)
              SELECT batch_id, n, '{}'::jsonb FROM batch, generate_series(1, 3) n RETURNING import_row_id, source_row_number)
INSERT INTO book_source(book_id, import_row_id) SELECT source_row_number, import_row_id FROM rows;
'@ | Out-Null

        $dupOut = Join-Path $env:TEMP "agreg_dup_$suffix"
        $savedUrl = $env:DATABASE_URL
        $env:DATABASE_URL = if ($PgHost.StartsWith('/')) { "postgresql://$User@/${dupDb}?host=$PgHost" } else { "postgresql://$User@$PgHost/$dupDb" }
        try {
            $finder = Join-Path $projectRoot 'scripts\python\find_duplicate_books.py'
            $merger = Join-Path $projectRoot 'scripts\python\merge_duplicate_books.py'

            uv run python $finder --output-dir $dupOut 2>&1 | Out-Null
            if ($LASTEXITCODE -ne 0) { throw 'FAIL: find_duplicate_books.py failed.' }
            $proposed = (Import-Csv (Join-Path $dupOut 'duplicate_merges.csv') | ForEach-Object { "$($_.survivor_id)>$($_.duplicate_id)" }) -join ','
            Assert-Equal $proposed '1>2,1>3' 'only spelling variants of the same author are proposed (other authors, year, volume, same location are not)'
            $review = (Import-Csv (Join-Path $dupOut 'duplicate_review.csv') | ForEach-Object { "$($_.a_id)/$($_.b_id)" }) -join ','
            Assert-Equal $review '13/12' 'same title with a missing author goes to the review list'

            $dryOut = uv run python $merger --csv (Join-Path $dupOut 'duplicate_merges.csv') 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "FAIL: merge dry run failed: $dryOut" }
            Assert-Equal (Invoke-Sql -Database $dupDb -Sql 'SELECT COUNT(*) FROM book;') 13 'dry run changes nothing'

            $applyOut = uv run python $merger --csv (Join-Path $dupOut 'duplicate_merges.csv') --apply 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "FAIL: merge --apply failed: $applyOut" }
            Assert-Equal (Invoke-Sql -Database $dupDb -Sql 'SELECT COUNT(*) FROM book;') 11 'two duplicates removed'
            $kept = Invoke-Sql -Database $dupDb -Sql "SELECT publisher || '|' || isbn || '|' || (SELECT COUNT(*) FROM book_source WHERE book_id = 1) || '|' || (SELECT copies FROM book_availability WHERE book_id = 1) || '|' || (notes LIKE '%Merged duplicate book(s): 2, 3.%') FROM book WHERE book_id = 1;"
            Assert-Equal $kept 'Éditions Cépaduès|2364936737|3|2|true' 'survivor keeps its values, gets the source links, the exam-center copies and a note'
            Assert-Equal (Invoke-Sql -Database $dupDb -Sql 'SELECT COUNT(*) FROM book_source;') 3 'no source link lost'

            "survivor_id,duplicate_id`n10,11" | Set-Content -Encoding UTF8 (Join-Path $dupOut 'bad.csv')
            uv run python $merger --csv (Join-Path $dupOut 'bad.csv') --apply 2>&1 | Out-Null
            if ($LASTEXITCODE -eq 0) { throw 'FAIL: a merge of two books available at the same location was accepted.' }
            Assert-Equal (Invoke-Sql -Database $dupDb -Sql 'SELECT COUNT(*) FROM book;') 11 'merge refused when both books are at the same location, nothing changed'
        }
        finally {
            $env:DATABASE_URL = $savedUrl
            Remove-Item $dupOut -Recurse -ErrorAction SilentlyContinue
        }
    }

    Write-Host '== Cycle detection in sql/10_validate_database.sql'
    Invoke-Sql -Database $freshDb -Sql @'
ALTER TABLE dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
INSERT INTO dependency(book_id, prerequisite_id) VALUES (3,1);
'@ | Out-Null
    $report = Invoke-Sql -Database $freshDb -File (Join-Path $sqlDir '10_validate_database.sql')
    if ($report -notmatch 'cycle trigger missing or disabled') { throw 'FAIL: disabled trigger not reported.' }
    if ($report -notmatch '(?m)^[123]\r?$') { throw 'FAIL: forced cycle not reported.' }
    Write-Host '  ok: forced cycle and disabled trigger reported'

    if (-not $SkipMigration) {
        # Pick the migration that applies to the current state of the source database.
        $state = Invoke-Sql -Database $SourceDatabase -Sql @'
SELECT CASE
    WHEN to_regclass('public.work') IS NOT NULL THEN 'legacy'
    WHEN to_regclass('public.exam') IS NULL AND to_regclass('public.location') IS NOT NULL THEN 'before_exam'
    ELSE 'current'
END;
'@
        if ($state -eq 'current') {
            Write-Warning "'$SourceDatabase' is already up to date; migration test skipped."
            $SkipMigration = $true
        }
    }

    if (-not $SkipMigration) {
        Write-Host "== Migration test ($state) on a copy of '$SourceDatabase'"
        & $pgDump @connectionArgs -f $dumpFile $SourceDatabase 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "Could not dump '$SourceDatabase'; migration test skipped."
        }
        else {
            New-ScratchDatabase $migrationDb
            Invoke-Sql -Database $migrationDb -File $dumpFile | Out-Null

            if ($state -eq 'legacy') {
                # 001 builds the current schema, including exams and addresses.
                Invoke-Sql -Database $migrationDb -File (Join-Path (Join-Path $sqlDir 'migrations') '001_simplify_to_book_model.sql') | Out-Null
            }
            else {
                Invoke-Sql -Database $migrationDb -File (Join-Path (Join-Path $sqlDir 'migrations') '003_add_exam.sql') | Out-Null
            }
            Write-Host '  ok: migration applied'

            $center = Invoke-Sql -Database $migrationDb -Sql "SELECT e.name FROM location l JOIN exam e USING (exam_id) WHERE l.kind = 'EXAM_CENTER';"
            Assert-Equal $center 'Mathematics' 'existing exam center attached to the Mathematics exam'
            Assert-Rejected $migrationDb "INSERT INTO location(name, kind, exam_id) VALUES ('Second center', 'EXAM_CENTER', (SELECT exam_id FROM exam WHERE name = 'Mathematics'));" 'second center for Mathematics after migration'

            Invoke-Sql -Database $migrationDb -File (Join-Path $sqlDir '09_load_books_from_import.sql') | Out-Null
            $pending = Invoke-Sql -Database $migrationDb -Sql "SELECT COUNT(*) FROM import_row WHERE processing_status = 'PENDING';"
            Assert-Equal $pending 0 'no staged row left PENDING'

            $summary = Invoke-Sql -Database $migrationDb -Sql @'
SELECT (SELECT COUNT(*) FROM book) || ' books, '
    || (SELECT COUNT(*) FROM book_availability) || ' availability rows, '
    || (SELECT COUNT(*) FROM import_row WHERE processing_status = 'REVIEW_REQUIRED') || ' rows to review, from '
    || (SELECT COUNT(*) FROM import_row) || ' staged rows; '
    || (SELECT COUNT(*) FROM book_access) || ' rows in book_access';
'@
            Write-Host "  $summary"
        }
    }

    $mappingNeeded = Invoke-Sql -Database $SourceDatabase -Sql "SELECT to_regclass('public.import_book_candidate') IS NOT NULL AND NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'import_book_candidate' AND column_name = 'notes_raw');"
    if (-not $skipMigrationRequested -and $mappingNeeded -eq 't') {
        Write-Host "== Migration 005 (extended CSV mapping) on a copy of '$SourceDatabase'"
        & $pgDump @connectionArgs -f $dumpFile $SourceDatabase 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Could not dump '$SourceDatabase'." }
        New-ScratchDatabase $mappingDb
        Invoke-Sql -Database $mappingDb -File $dumpFile | Out-Null
        $before = Invoke-Sql -Database $mappingDb -Sql 'SELECT COUNT(*) FROM import_book_candidate;'
        Invoke-Sql -Database $mappingDb -File (Join-Path (Join-Path $sqlDir 'migrations') '005_extend_import_mapping.sql') | Out-Null
        $after = Invoke-Sql -Database $mappingDb -Sql 'SELECT COUNT(*) FROM import_book_candidate;'
        Assert-Equal $after $before 'view still returns every imported row'
        $cols = Invoke-Sql -Database $mappingDb -Sql "SELECT COUNT(*) FROM information_schema.columns WHERE table_name = 'import_book_candidate' AND column_name IN ('notes_raw', 'source_url_raw', 'shelf_mark_raw', 'reference_key_raw', 'lessons_raw');"
        Assert-Equal $cols 5 'five new mapped columns'
        Invoke-Sql -Database $mappingDb -File (Join-Path $sqlDir '09_load_books_from_import.sql') | Out-Null
        Invoke-Sql -Database $mappingDb -File (Join-Path (Join-Path $sqlDir 'migrations') '005_extend_import_mapping.sql') | Out-Null
        Write-Host '  ok: migration is safe to re-run, loader still works'
    }

    if ($state -eq 'current') {
        $flagged = [int](Invoke-Sql -Database $SourceDatabase -Sql "SELECT COUNT(*) FROM import_row WHERE processing_status = 'REVIEW_REQUIRED';")
        if ($flagged -gt 0) {
            Write-Host "== Test of sql/data/02_fix_flagged_import_rows.sql on a copy ($flagged rows flagged)"
            & $pgDump @connectionArgs -f $dumpFile $SourceDatabase 2>&1 | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "Could not dump '$SourceDatabase'." }
            New-ScratchDatabase $fixDb
            Invoke-Sql -Database $fixDb -File $dumpFile | Out-Null

            $before = [int](Invoke-Sql -Database $fixDb -Sql 'SELECT COUNT(*) FROM book;')
            Invoke-Sql -Database $fixDb -File (Join-Path (Join-Path $sqlDir 'data') '02_fix_flagged_import_rows.sql') | Out-Null

            $left = Invoke-Sql -Database $fixDb -Sql "SELECT COUNT(*) FROM import_row WHERE processing_status = 'REVIEW_REQUIRED';"
            Assert-Equal $left 0 'no row left REVIEW_REQUIRED'
            $added = [int](Invoke-Sql -Database $fixDb -Sql 'SELECT COUNT(*) FROM book;') - $before
            Assert-Equal $added 59 'books created (21 rows with 2 books, 1 row with 17)'
            $linked = Invoke-Sql -Database $fixDb -Sql "SELECT COUNT(*) FROM book b JOIN book_availability a USING (book_id) JOIN location l USING (location_id) WHERE b.book_id > $before AND l.name = 'Exam center library' AND a.copies > 0;"
            Assert-Equal $linked 59 'each new book has copies at the exam center'
            $sources = Invoke-Sql -Database $fixDb -Sql "SELECT COUNT(DISTINCT s.import_row_id) FROM book_source s WHERE s.book_id > $before;"
            Assert-Equal $sources 22 'new books come from the 22 rows'
            $row406 = Invoke-Sql -Database $fixDb -Sql "SELECT SUM(a.copies) || '/' || COUNT(*) FROM book b JOIN book_availability a USING (book_id) JOIN book_source s USING (book_id) JOIN import_row r USING (import_row_id) WHERE b.book_id > $before AND r.source_row_number = 406;"
            Assert-Equal $row406 '24/17' 'row 406: 17 books and 24 copies, as in the OCR text'

            Invoke-Sql -Database $fixDb -File (Join-Path (Join-Path $sqlDir 'data') '02_fix_flagged_import_rows.sql') | Out-Null
            $again = [int](Invoke-Sql -Database $fixDb -Sql 'SELECT COUNT(*) FROM book;') - $before
            Assert-Equal $again 59 'second run changes nothing'
        }
    }

    if ($state -eq 'current') {
        $toComplete = [int](Invoke-Sql -Database $SourceDatabase -Sql "SELECT COUNT(*) FROM book WHERE notes LIKE 'Check the PDF%';")
        if ($toComplete -gt 0) {
            Write-Host "== Test of sql/data/03_complete_book_details_from_pdf.sql on a copy ($toComplete books to complete)"
            & $pgDump @connectionArgs -f $dumpFile $SourceDatabase 2>&1 | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "Could not dump '$SourceDatabase'." }
            New-ScratchDatabase $completeDb
            Invoke-Sql -Database $completeDb -File $dumpFile | Out-Null

            Invoke-Sql -Database $completeDb -File (Join-Path (Join-Path $sqlDir 'data') '03_complete_book_details_from_pdf.sql') | Out-Null

            $left = Invoke-Sql -Database $completeDb -Sql "SELECT COUNT(*) FROM book WHERE notes LIKE 'Check the PDF%';"
            Assert-Equal $left 0 'no book left to check in the PDF'
            $done = Invoke-Sql -Database $completeDb -Sql "SELECT COUNT(*) FROM book WHERE notes LIKE 'Author and publisher completed%' AND authors IS NOT NULL AND publisher IS NOT NULL;"
            Assert-Equal $done 14 '14 books completed with author and publisher'
            $delcourt = Invoke-Sql -Database $completeDb -Sql "SELECT authors || '/' || publisher FROM book WHERE title = 'Théorie des groupes' AND notes LIKE 'Author and publisher completed%';"
            Assert-Equal $delcourt 'DELCOURT J./Dunod' 'row 136 is DELCOURT, not another Théorie des groupes'
            $copies = Invoke-Sql -Database $completeDb -Sql "SELECT COUNT(*) FROM book_availability;"
            Assert-Equal $copies (Invoke-Sql -Database $SourceDatabase -Sql 'SELECT COUNT(*) FROM book_availability;') 'availability rows untouched'

            Invoke-Sql -Database $completeDb -File (Join-Path (Join-Path $sqlDir 'data') '03_complete_book_details_from_pdf.sql') | Out-Null
            $again = Invoke-Sql -Database $completeDb -Sql "SELECT COUNT(*) FROM book WHERE notes LIKE 'Author and publisher completed%';"
            Assert-Equal $again 14 'second run changes nothing'
        }
    }

    Write-Host 'All checks passed.'
}
finally {
    Remove-ScratchDatabase $freshDb
    Remove-ScratchDatabase $migrationDb
    Remove-ScratchDatabase $fixDb
    Remove-ScratchDatabase $completeDb
    Remove-ScratchDatabase $mappingDb
    Remove-ScratchDatabase $dupDb
    Remove-Item $dumpFile -ErrorAction SilentlyContinue
}
