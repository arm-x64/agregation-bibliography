<#
.SYNOPSIS
    Dumps a PostgreSQL database to a SQL file (pg_dump, plain format).

.DESCRIPTION
    Without -OutputFile, writes backups/<database>_<yyyyMMdd_HHmmss>.sql in the
    repository. Backups are committed to git; .gitattributes stores them
    byte-for-byte. The dump holds all the data but no password.

.EXAMPLE
    $env:PGPASSWORD = '<password>'
    ./scripts/powershell/backup_database.ps1
    ./scripts/powershell/backup_database.ps1 -OutputFile ./backups/before_change.sql
#>
[CmdletBinding()]
param(
    [string]$OutputFile,
    [string]$Database = 'agregation_bibliography',
    [string]$PgHost = 'localhost',
    [string]$User,
    [string]$PgDumpPath = 'pg_dump'
)

if (-not $env:PGPASSWORD) { throw 'Set $env:PGPASSWORD before running this script.' }

if (-not $OutputFile) {
    $projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
    $backupDir = Join-Path $projectRoot 'backups'
    New-Item -ItemType Directory -Force $backupDir | Out-Null
    $OutputFile = Join-Path (Resolve-Path $backupDir) ("{0}_{1:yyyyMMdd_HHmmss}.sql" -f $Database, (Get-Date))
}

$connectionArgs = @('-h', $PgHost)
if ($User) { $connectionArgs = @('-U', $User) + $connectionArgs }
& $PgDumpPath @connectionArgs $Database -f $OutputFile
if ($LASTEXITCODE -ne 0) { throw "pg_dump failed with exit code $LASTEXITCODE" }

Write-Host "Backup written: $OutputFile ($((Get-Item $OutputFile).Length) bytes)"
