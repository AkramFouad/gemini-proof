<#
.SYNOPSIS
    gemini-proof v1.0 - Global Installer for Antigravity & Gemini CLI (Windows)
    Authored & Maintained by AKRAM-FOUAD
#>
param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE ".gemini")
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host "   gemini-proof v1.0  |  Crafted by AKRAM-FOUAD" -ForegroundColor White
Write-Host "   Evidence-First Execution System for Gemini Models" -ForegroundColor DarkCyan
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host ""

$SourceDir = Join-Path $PSScriptRoot "antigravity\global"
$TargetGemini = Join-Path $TargetDir "GEMINI.md"
$TargetRefs = Join-Path $TargetDir "gemini-proof-references"

if (-not (Test-Path $SourceDir)) {
    Write-Error "Missing source folder: $SourceDir. Extract the full repository before running install.ps1."
    exit 1
}

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}

# 1. Backup existing GEMINI.md if present
if (Test-Path $TargetGemini) {
    $Stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $BackupPath = Join-Path $TargetDir "GEMINI.md.backup-$Stamp"
    Copy-Item -Path $TargetGemini -Destination $BackupPath -Force
    Write-Host "[BACKUP] Saved previous GEMINI.md -> $BackupPath" -ForegroundColor Yellow
}

# 2. Copy reference directory
if (Test-Path $TargetRefs) {
    Remove-Item -Path $TargetRefs -Recurse -Force
}
Copy-Item -Path (Join-Path $SourceDir "gemini-proof-references") -Destination $TargetRefs -Recurse -Force

# 3. Copy GEMINI.md and resolve exact absolute Windows paths for this machine
$AbsRefPrefix = "$TargetRefs\"
$AbsGeminiPath = $TargetGemini

$GeminiContent = Get-Content -Path (Join-Path $SourceDir "GEMINI.md") -Raw -Encoding UTF8
$GeminiContent = $GeminiContent.Replace("~/.gemini/gemini-proof-references/", $AbsRefPrefix)
$GeminiContent = $GeminiContent.Replace("~/.gemini/GEMINI.md", $AbsGeminiPath)
[System.IO.File]::WriteAllText($TargetGemini, $GeminiContent, (New-Object System.Text.UTF8Encoding($false)))

Get-ChildItem -Path $TargetRefs -Filter "*.md" | ForEach-Object {
    $RefContent = Get-Content -Path $_.FullName -Raw -Encoding UTF8
    if ($RefContent.Contains("~/.gemini/gemini-proof-references/")) {
        $RefContent = $RefContent.Replace("~/.gemini/gemini-proof-references/", $AbsRefPrefix)
        [System.IO.File]::WriteAllText($_.FullName, $RefContent, (New-Object System.Text.UTF8Encoding($false)))
    }
}

# 4. Verify all 7 installed files
$ExpectedFiles = @(
    $TargetGemini,
    (Join-Path $TargetRefs "playbooks-engineering.md"),
    (Join-Path $TargetRefs "playbooks-analysis.md"),
    (Join-Path $TargetRefs "craft-standards.md"),
    (Join-Path $TargetRefs "toolbox-and-github.md"),
    (Join-Path $TargetRefs "blender-3d.md"),
    (Join-Path $TargetRefs "failure-catalog.md")
)

$Missing = @()
foreach ($File in $ExpectedFiles) {
    if (-not (Test-Path $File) -or ((Get-Item $File).Length -eq 0)) {
        $Missing += $File
    }
}

if ($Missing.Count -gt 0) {
    Write-Error "Verification failed! Missing or empty files:`n$($Missing -join "`n")"
    exit 1
}

Write-Host "[OK] Installed gemini-proof v1.0 globally!" -ForegroundColor Green
Write-Host "     Core:       $TargetGemini"
Write-Host "     References: $TargetRefs (6 files verified)"
Write-Host ""
Write-Host "Next step: Open a new session in Antigravity or Gemini CLI." -ForegroundColor Cyan
Write-Host ""
