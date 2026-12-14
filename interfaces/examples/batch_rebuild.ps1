<#
.SYNOPSIS
    GoSLIDEEDIT safe batch rebuild example (PowerShell).
    Runs info -> audit -> batch (to a separate output folder) -> check without modifying source files.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$ExePath,

    [Parameter(Mandatory = $true)]
    [string]$SourceDir,

    [Parameter(Mandatory = $true)]
    [string]$OutputDir,

    [string]$MasterPptx = "",

    [string]$CjkFont = "Microsoft JhengHei",

    [string]$LatinFont = "Calibri"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ExePath -PathType Leaf)) {
    throw "GoSLIDEEDIT.exe not found: $ExePath"
}

$ReportDir = Join-Path $env:TEMP ("goslideedit_reports_" + (Get-Date -Format "yyyyMMdd_HHmmss"))
New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null

function Invoke-GoSLIDEEDIT {
    param([string[]]$CliArgs)
    $proc = Start-Process -FilePath $ExePath -ArgumentList $CliArgs -Wait -PassThru -NoNewWindow
    return $proc.ExitCode
}

Write-Host "[1/4] Checking GoSLIDEEDIT info..."
$infoReport = Join-Path $ReportDir "info.json"
$code = Invoke-GoSLIDEEDIT @("info", "--json", "--report", $infoReport)
if ($code -ne 0) { throw "info failed with exit code $code" }
Get-Content -Encoding UTF8 $infoReport

Write-Host "`n[2/4] Running read-only audit on $SourceDir ..."
$auditReport = Join-Path $ReportDir "audit.json"
$code = Invoke-GoSLIDEEDIT @("audit", $SourceDir, "--json", "--report", $auditReport)
if ($code -ne 0) { throw "audit failed with exit code $code" }
$auditJson = Get-Content -Encoding UTF8 $auditReport -Raw | ConvertFrom-Json
Write-Host ("  Scanned: {0}, Needs normalization: {1}, Clean: {2}, Snapshots: {3}" -f `
    $auditJson.summary.total, $auditJson.summary.needsNormalization, $auditJson.summary.cleanCompatible, $auditJson.summary.incompatibleSnapshots)

Write-Host "`n[3/4] Running safe batch rebuild to separate folder $OutputDir ..."
$batchReport = Join-Path $ReportDir "batch.json"
$batchArgs = @("batch", $SourceDir, "--output", $OutputDir, "--json", "--report", $batchReport)
if ($MasterPptx) { $batchArgs += @("--apply-master", $MasterPptx) }
if ($CjkFont) { $batchArgs += @("--cjk-font", $CjkFont) }
if ($LatinFont) { $batchArgs += @("--latin-font", $LatinFont) }
$code = Invoke-GoSLIDEEDIT $batchArgs
if ($code -ne 0) {
    Get-Content -Encoding UTF8 $batchReport
    throw "batch failed with exit code $code"
}
$batchJson = Get-Content -Encoding UTF8 $batchReport -Raw | ConvertFrom-Json
Write-Host ("  Written: {0}, Succeeded: {1}, Skipped: {2}, Failed: {3}" -f `
    $batchJson.summary.written, $batchJson.summary.succeeded, $batchJson.summary.skipped, $batchJson.summary.failed)

Write-Host "`n[4/4] Validating rebuilt output folder $OutputDir ..."
$checkReport = Join-Path $ReportDir "check.json"
$code = Invoke-GoSLIDEEDIT @("check", $OutputDir, "--json", "--report", $checkReport)
$checkJson = Get-Content -Encoding UTF8 $checkReport -Raw | ConvertFrom-Json
Write-Host ("  Check exit code: {0}, Total issues: {1}" -f $code, $checkJson.summary.totalIssues)
Write-Host "Reports saved in: $ReportDir"
exit $code
