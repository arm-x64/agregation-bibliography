<#
.SYNOPSIS
    Checks that every local link in README.md points to an existing file or folder.

.EXAMPLE
    ./scripts/powershell/check_readme_links.ps1
#>
[CmdletBinding()]
param([string]$Readme = (Join-Path (Join-Path $PSScriptRoot '../..') 'README.md'))

$root = Split-Path (Resolve-Path $Readme).Path
$text = Get-Content $Readme -Raw -Encoding UTF8

$links = [regex]::Matches($text, '\]\(([^)#]+)\)') |
    ForEach-Object { $_.Groups[1].Value } |
    Where-Object { $_ -notmatch '^https?:' } |
    Sort-Object -Unique

$missing = 0
foreach ($link in $links) {
    $exists = Test-Path (Join-Path $root $link)
    if (-not $exists) { $missing++ }
    '{0,-6} {1}' -f $exists, $link
}

if ($missing -gt 0) { throw "$missing broken link(s) in README.md" }
Write-Host "All $($links.Count) local links resolve."
