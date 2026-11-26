[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [ValidateNotNullOrEmpty()]
    [string]$PackagePath
)

$ErrorActionPreference = "Stop"
$ExpectedSha256 = "7a930b70d4eef5c9c3e48db7e18db5e803a43d190b4176bb41120da7d7a1ad2f"

try {
    if (-not (Test-Path -LiteralPath $PackagePath -PathType Leaf)) {
        throw "Package file not found: $PackagePath"
    }

    $File = Get-Item -LiteralPath $PackagePath
    Write-Host "File:   $($File.FullName)"
    Write-Host "Size:   $($File.Length) bytes"
    Write-Host "Hashing package; this may take a while..."

    $ActualSha256 = (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash.ToLowerInvariant()

    Write-Host "Actual:   $ActualSha256"
    Write-Host "Expected: $ExpectedSha256"

    if ($ActualSha256 -ne $ExpectedSha256) {
        Write-Error "CHECK FAILED: SHA-256 does not match the upstream release value."
        exit 1
    }

    Write-Host "CHECK PASSED: package SHA-256 matches the expected upstream value." -ForegroundColor Green
    exit 0
}
catch {
    Write-Error $_
    exit 2
}
