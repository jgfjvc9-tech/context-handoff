param(
  [string]$Content,
  [string]$OutputDir = ".\handoffs"
)

if (-not (Test-Path -LiteralPath $OutputDir)) {
  New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

if ([string]::IsNullOrWhiteSpace($Content)) {
  $Content = [Console]::In.ReadToEnd()
}

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$path = Join-Path $OutputDir "handoff-$timestamp.md"
$latest = Join-Path $OutputDir "latest.md"

Set-Content -LiteralPath $path -Value $Content -Encoding UTF8
Set-Content -LiteralPath $latest -Value $Content -Encoding UTF8

Write-Output $path
