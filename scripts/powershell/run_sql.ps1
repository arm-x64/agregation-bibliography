<#
.SYNOPSIS
    Runs one or more SQL files against a database with ON_ERROR_STOP.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    .\scripts\powershell\run_sql.ps1 sql\migrations\002_add_location_address.sql, sql\data\01_set_exam_center_address.sql
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory, Position = 0)][string[]]$File,
    [string]$Database = 'agregation-bibliography',
    [string]$PgHost = 'localhost',
    [string]$User = 'postgres',
    [string]$PsqlDir = 'C:\Program Files\PostgreSQL\19\bin'
)

if (-not $env:PGPASSWORD) { throw 'Set $env:PGPASSWORD before running this script.' }
$env:PGCLIENTENCODING = 'UTF8'

foreach ($f in $File) {
    Write-Host "== $f"
    & (Join-Path $PsqlDir 'psql.exe') -U $User -h $PgHost -d $Database -X -v ON_ERROR_STOP=1 -f $f
    if ($LASTEXITCODE -ne 0) { throw "$f failed with exit code $LASTEXITCODE" }
}
