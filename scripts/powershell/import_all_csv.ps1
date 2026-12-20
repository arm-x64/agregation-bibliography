<#
.SYNOPSIS
    Imports every CSV file of data/csv into the staging tables, one file at a time,
    with scripts/python/import_csv.py.

.DESCRIPTION
    - Files matching -Exclude are skipped (default: the exam-subject list, which is
      not a list of books).
    - Files already imported (same checksum or same name) are reported and skipped
      by import_csv.py itself.
    - A failure on one file is reported and does not stop the others; the script
      fails at the end if any file failed.
    - -DryRun lists what would be imported.
    Each file keeps its own batch, so the original rows stay traceable.
    Afterwards run sql/09_load_books_from_import.sql to create the books.

.EXAMPLE
    $env:DATABASE_URL = 'postgresql://<user>:<password>@localhost:5432/agregation-bibliography'
    .\scripts\powershell\import_all_csv.ps1 -DryRun
    .\scripts\powershell\import_all_csv.ps1
#>
[CmdletBinding()]
param(
    [string]$CsvDir = (Join-Path $PSScriptRoot '..\..\data\csv'),
    [string[]]$Exclude = @('*InformationsRentree2.csv'),
    [switch]$DryRun
)

if (-not $env:DATABASE_URL) { throw 'Set $env:DATABASE_URL before running this script.' }

$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$importer = Join-Path $root 'scripts\python\import_csv.py'

$imported = 0; $skipped = 0; $already = 0; $failed = @()

foreach ($file in Get-ChildItem $CsvDir -Filter *.csv | Sort-Object Name) {
    if ($Exclude | Where-Object { $file.Name -like $_ }) {
        Write-Host "skip (excluded)   $($file.Name)"
        $skipped++
        continue
    }
    if ($DryRun) {
        Write-Host "would import      $($file.Name)"
        continue
    }

    $output = uv run python $importer $file.FullName --description "Imported from $($file.Name)" 2>&1 | Out-String
    if ($LASTEXITCODE -eq 0) {
        $rows = if ($output -match 'Rows imported: (\d+)') { $Matches[1] } else { '?' }
        Write-Host ("imported {0,5} rows  {1}" -f $rows, $file.Name)
        $imported++
    }
    elseif ($output -match 'Already imported') {
        Write-Host "skip (already)    $($file.Name)"
        $already++
    }
    else {
        Write-Host "FAILED            $($file.Name): $($output.Trim())"
        $failed += $file.Name
    }
}

Write-Host ''
Write-Host "imported: $imported; already imported: $already; excluded: $skipped; failed: $($failed.Count)"
if ($failed.Count -gt 0) { throw "Failed files: $($failed -join ', ')" }
