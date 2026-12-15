<#
.SYNOPSIS
    Tests the SQL schema on throw-away databases. Your real database is only read.

.DESCRIPTION
    1. Fresh install: runs sql/01..05 and 07 on an empty database, then checks
       that cycles, self-dependencies, duplicates and cycle-creating updates are
       rejected, and that the analysis views return the expected study order.
    2. Cycle detection: disables the trigger, forces a cycle, and checks that
       sql/08_validate_database.sql reports it.
    3. Migration (unless -SkipMigration): restores a pg_dump of SourceDatabase into
       a scratch database, runs sql/migrations/001_simplify_to_book_model.sql and
       sql/06_load_books_from_import.sql, and checks that every staged row is mapped.

    Scratch databases are dropped at the end, even on failure.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    .\scripts\powershell\test_schema.ps1  # add -SkipMigration to skip the migration test
#>
[CmdletBinding()]
param(
    [string]$PgHost = 'localhost',
    [string]$User = 'postgres',
    [string]$SourceDatabase = 'agregation-bibliography',
    [string]$PsqlDir,
    [switch]$SkipMigration
)

if (-not $env:PGPASSWORD) {
    throw 'Set $env:PGPASSWORD before running this script.'
}

if (-not $PsqlDir) {
    $found = Get-Command psql.exe -ErrorAction SilentlyContinue
    if ($found) {
        $PsqlDir = Split-Path $found.Source
    }
    else {
        $PsqlDir = Get-ChildItem 'C:\Program Files\PostgreSQL\*\bin\psql.exe' -ErrorAction SilentlyContinue |
            Sort-Object { [int]($_.Directory.Parent.Name) } -Descending |
            Select-Object -First 1 -ExpandProperty DirectoryName
    }
}
if (-not $PsqlDir) { throw 'psql.exe not found. Pass -PsqlDir.' }

$psql = Join-Path $PsqlDir 'psql.exe'
$pgDump = Join-Path $PsqlDir 'pg_dump.exe'
$sqlDir = (Resolve-Path (Join-Path $PSScriptRoot '..\..\sql')).Path

$suffix = Get-Date -Format 'yyyyMMddHHmmss'
$freshDb = "agreg_test_fresh_$suffix"
$migrationDb = "agreg_test_migration_$suffix"
$dumpFile = Join-Path $env:TEMP "agreg_dump_$suffix.sql"

# Runs SQL (from -Sql or -File) and returns the output. Throws on error.
function Invoke-Sql {
    param([string]$Database, [string]$Sql, [string]$File)

    $base = @('-U', $User, '-h', $PgHost, '-d', $Database, '-X', '-q', '-t', '-A', '-v', 'ON_ERROR_STOP=1')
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

    $null = $Sql | & $psql -U $User -h $PgHost -d $Database -X -q -v ON_ERROR_STOP=1 2>&1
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
        & $psql -U $User -h $PgHost -d postgres -X -q 2>&1
}

try {
    Write-Host "== Fresh install on $freshDb"
    New-ScratchDatabase $freshDb
    foreach ($script in '01_create_book', '02_create_dependency', '03_prevent_dependency_cycles',
                        '04_create_import_staging', '05_create_import_book_candidate_view',
                        '07_create_analysis_views') {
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

    Write-Host '== Cycle detection in sql/08_validate_database.sql'
    Invoke-Sql -Database $freshDb -Sql @'
ALTER TABLE dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
INSERT INTO dependency(book_id, prerequisite_id) VALUES (3,1);
'@ | Out-Null
    $report = Invoke-Sql -Database $freshDb -File (Join-Path $sqlDir '08_validate_database.sql')
    if ($report -notmatch 'cycle trigger missing or disabled') { throw 'FAIL: disabled trigger not reported.' }
    if ($report -notmatch '(?m)^[123]\r?$') { throw 'FAIL: forced cycle not reported.' }
    Write-Host '  ok: forced cycle and disabled trigger reported'

    if (-not $SkipMigration) {
        Write-Host "== Migration test on a copy of '$SourceDatabase'"
        & $pgDump -U $User -h $PgHost -f $dumpFile $SourceDatabase 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "Could not dump '$SourceDatabase'; migration test skipped."
        }
        else {
            New-ScratchDatabase $migrationDb
            Invoke-Sql -Database $migrationDb -File $dumpFile | Out-Null
            Invoke-Sql -Database $migrationDb -File (Join-Path $sqlDir 'migrations\001_simplify_to_book_model.sql') | Out-Null
            Write-Host '  ok: migration applied'

            Invoke-Sql -Database $migrationDb -File (Join-Path $sqlDir '06_load_books_from_import.sql') | Out-Null
            $unmapped = Invoke-Sql -Database $migrationDb -Sql "SELECT COUNT(*) FROM import_row WHERE book_id IS NULL AND processing_status = 'PENDING';"
            Assert-Equal $unmapped 0 'no pending staged row left unmapped'

            $summary = Invoke-Sql -Database $migrationDb -Sql 'SELECT (SELECT COUNT(*) FROM book) || '' books from '' || (SELECT COUNT(*) FROM import_row) || '' staged rows'';'
            Write-Host "  $summary"
        }
    }

    Write-Host 'All checks passed.'
}
finally {
    Remove-ScratchDatabase $freshDb
    Remove-ScratchDatabase $migrationDb
    Remove-Item $dumpFile -ErrorAction SilentlyContinue
}
