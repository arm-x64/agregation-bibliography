<#
.SYNOPSIS
    Copies the backups taken during the book-model migration into backups/,
    verifying each copy with a SHA-256 hash. The originals are left in place.
    Pass the directory containing the source backup files with -SourceDir.

.EXAMPLE
    ./scripts/powershell/copy_backups_to_repo.ps1 -SourceDir './backup-files'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Container })]
    [string]$SourceDir,
    [string[]]$Name = @(
        'agregation-bibliography_before_book_model.sql',
        'agregation-bibliography_before_exam.sql'
    )
)

$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$target = Join-Path $projectRoot 'backups'
New-Item -ItemType Directory -Force $target | Out-Null
$target = (Resolve-Path $target).Path

foreach ($file in $Name) {
    $from = Join-Path $SourceDir $file
    $to = Join-Path $target $file
    Copy-Item $from $to -Force

    $same = (Get-FileHash $from).Hash -eq (Get-FileHash $to).Hash
    if (-not $same) { throw "Hash mismatch after copying $file" }
    '{0}  {1} bytes  hash verified' -f $file, (Get-Item $to).Length
}
