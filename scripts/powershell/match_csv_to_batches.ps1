<#
.SYNOPSIS
    Matches the CSV files in data/csv to the batches already imported
    (import_batch.file_checksum is the SHA-256 of the file's bytes).

.DESCRIPTION
    Read-only. For each already-imported batch it reports whether a file in
    data/csv has identical bytes (same checksum) or the same row count, and
    lists the CSV files that no batch matches by checksum.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    .\scripts\powershell\match_csv_to_batches.ps1
#>
[CmdletBinding()]
param(
    [string]$CsvDir = (Join-Path $PSScriptRoot '..\..\data\csv'),
    [string]$Database = 'agregation-bibliography',
    [string]$PgHost = 'localhost',
    [string]$User = 'postgres',
    [string]$PsqlDir = 'C:\Program Files\PostgreSQL\19\bin'
)

if (-not $env:PGPASSWORD) { throw 'Set $env:PGPASSWORD before running this script.' }
$env:PGCLIENTENCODING = 'UTF8'

$batches = & (Join-Path $PsqlDir 'psql.exe') -U $User -h $PgHost -d $Database -X -t -A -F '|' -c @"
SELECT b.source_filename, b.file_checksum, COUNT(r.import_row_id)
FROM import_batch b LEFT JOIN import_row r USING (batch_id)
GROUP BY b.batch_id, b.source_filename, b.file_checksum
ORDER BY b.source_filename;
"@
if ($LASTEXITCODE -ne 0) { throw 'psql failed' }

$files = Get-ChildItem $CsvDir -Filter *.csv | ForEach-Object {
    [pscustomobject]@{
        Name = $_.Name
        Hash = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower()
        Rows = (@(Import-Csv $_.FullName -Delimiter $(if ((Get-Content $_.FullName -TotalCount 1 -Encoding UTF8) -match ';') { ';' } else { ',' }) -Encoding UTF8)).Count
    }
}

$matchedNames = @()
foreach ($line in $batches) {
    $name, $hash, $rows = $line -split '\|'
    $same = $files | Where-Object { $_.Hash -eq $hash.ToLower() }
    $sameRows = $files | Where-Object { $_.Rows -eq [int]$rows -and $_.Hash -ne $hash.ToLower() }
    '{0}  ({1} rows imported)' -f $name, $rows
    if ($same) { $same | ForEach-Object { '   identical bytes: {0}' -f $_.Name; $matchedNames += $_.Name } }
    else { '   no file with identical bytes' }
    $sameRows | ForEach-Object { '   same row count, different bytes: {0}' -f $_.Name }
}

''
'CSV files not matching any imported batch by checksum: {0} of {1}' -f (@($files | Where-Object { $_.Name -notin $matchedNames }).Count), @($files).Count
