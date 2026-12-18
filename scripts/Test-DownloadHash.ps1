[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$Path,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[0-9A-Fa-f]{64}$')]
    [string]$ExpectedSha256
)

$ErrorActionPreference = 'Stop'
$resolvedPath = (Resolve-Path -LiteralPath $Path).Path
$actualSha256 = (Get-FileHash -LiteralPath $resolvedPath -Algorithm SHA256).Hash
$matchesExpected = [string]::Equals(
    $actualSha256,
    $ExpectedSha256,
    [System.StringComparison]::OrdinalIgnoreCase
)

[pscustomobject]@{
    File           = $resolvedPath
    ExpectedSha256 = $ExpectedSha256.ToUpperInvariant()
    ActualSha256   = $actualSha256
    Match          = $matchesExpected
}

if (-not $matchesExpected) {
    Write-Error 'SHA-256 mismatch. Do not install or open the file; obtain it again from the official publisher.'
    exit 1
}
