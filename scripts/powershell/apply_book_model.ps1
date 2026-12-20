<#
.SYNOPSIS
    Upgrades a database from the old work/edition schema to the book model.

.DESCRIPTION
    Runs, in order, with ON_ERROR_STOP:
      1. sql/migrations/001_simplify_to_book_model.sql
      2. sql/09_load_books_from_import.sql
      3. sql/10_validate_database.sql
    Take a backup first (scripts/powershell/backup_database.ps1): the migration
    drops the old catalogue tables. It is not meant to be run twice on the same database.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    ./scripts/powershell/apply_book_model.ps1
#>
[CmdletBinding()]
param(
    [string]$Database = 'agregation_bibliography',
    [string]$PgHost = 'localhost',
    [string]$User,
    [string]$PsqlPath = 'psql'
)

if (-not $env:PGPASSWORD) { throw 'Set $env:PGPASSWORD before running this script.' }
$env:PGCLIENTENCODING = 'UTF8'

$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$sqlDir = Join-Path $projectRoot 'sql'
$connectionArgs = @('-h', $PgHost)
if ($User) { $connectionArgs = @('-U', $User) + $connectionArgs }

foreach ($file in @(
    (Join-Path (Join-Path $sqlDir 'migrations') '001_simplify_to_book_model.sql'),
    (Join-Path $sqlDir '09_load_books_from_import.sql'),
    (Join-Path $sqlDir '10_validate_database.sql')
)) {
    Write-Host "== $file"
    & $PsqlPath @connectionArgs -d $Database -X -v ON_ERROR_STOP=1 -f $file
    if ($LASTEXITCODE -ne 0) { throw "$file failed with exit code $LASTEXITCODE" }
}
