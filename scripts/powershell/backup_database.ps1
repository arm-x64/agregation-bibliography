<#
.SYNOPSIS
    Dumps a PostgreSQL database to a SQL file (pg_dump, plain format).

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    .\scripts\powershell\backup_database.ps1 -OutputFile .\backups\before_change.sql
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$OutputFile,
    [string]$Database = 'agregation-bibliography',
    [string]$PgHost = 'localhost',
    [string]$User = 'postgres',
    [string]$PsqlDir = 'C:\Program Files\PostgreSQL\19\bin'
)

if (-not $env:PGPASSWORD) { throw 'Set $env:PGPASSWORD before running this script.' }

& (Join-Path $PsqlDir 'pg_dump.exe') -U $User -h $PgHost $Database -f $OutputFile
if ($LASTEXITCODE -ne 0) { throw "pg_dump failed with exit code $LASTEXITCODE" }

Write-Host "Backup written: $OutputFile ($((Get-Item $OutputFile).Length) bytes)"
