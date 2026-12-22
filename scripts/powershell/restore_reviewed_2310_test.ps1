$dump = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'agregation-review-preserve\agregation-reviewed-2310.dump'
$pgRestore = Join-Path $env:ProgramFiles 'PostgreSQL\19\bin\pg_restore.exe'
& $pgRestore --host=localhost --port=5432 --username=postgres --dbname=agregation_reviewed_2310_test_20261222 --no-owner --no-privileges --single-transaction --verbose $dump
Write-Host "pg_restore exit code: $LASTEXITCODE"