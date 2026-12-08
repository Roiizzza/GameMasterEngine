<#
  Schneller Godot-Check fuer Claude Code (ohne Fenster).

  Beispiele:
    tools/godot-test.ps1                       # Projekt importieren + Skripte parsen
    tools/godot-test.ps1 -Run -Seconds 10      # Hauptszene 10 s headless laufen lassen
    tools/godot-test.ps1 -Run -Scene res://scenes/test/test_physics.tscn
    tools/godot-test.ps1 -Script res://tests/run_tests.gd   # Test-Skript ausfuehren

  Ergebnis: Exit-Code 0 = keine Fehler. Log liegt in tools/logs/last.log.
#>
param(
  [switch]$Run,
  [string]$Scene = '',
  [int]$Seconds = 8,
  [string]$Script = ''
)

$Root  = Split-Path $PSScriptRoot -Parent
$Game  = Join-Path $Root 'game'
$State = Get-Content (Join-Path $Root 'tools\setup-state.json') -Raw | ConvertFrom-Json
$exe   = $State.godot_console_path
if (-not $exe -or -not (Test-Path $exe)) { Write-Host 'Godot nicht gefunden. Erst start.bat -> Setup ausfuehren.'; exit 2 }

$logDir = Join-Path $Root 'tools\logs'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$log = Join-Path $logDir 'last.log'

if ($Script) {
  $argsList = @('--headless', '--path', $Game, '--script', $Script)
} elseif ($Run) {
  # --quit-after zaehlt Frames; bei 60 FPS-Annahme
  $frames = $Seconds * 60
  $argsList = @('--headless', '--path', $Game, '--quit-after', $frames)
  if ($Scene) { $argsList += $Scene }
} else {
  $argsList = @('--headless', '--editor', '--quit', '--path', $Game)
}

Write-Host "godot $($argsList -join ' ')"
& $exe @argsList *> $log
$code = $LASTEXITCODE

$lines   = Get-Content $log
$errors  = $lines | Select-String -Pattern 'SCRIPT ERROR|ERROR:|Parse Error|Failed to load|Cannot|Invalid' -CaseSensitive:$false
$warns   = $lines | Select-String -Pattern 'WARNING:' -CaseSensitive:$false

Write-Host ""
Write-Host "Fehler: $($errors.Count)   Warnungen: $($warns.Count)   Exit: $code"
if ($errors.Count -gt 0) {
  Write-Host "---- Fehler (max. 40) ----"
  $errors | Select-Object -First 40 | ForEach-Object {
    $i = $_.LineNumber
    # Zeile + naechste Zeile (meist der Ort "at: ...")
    Write-Host $_.Line
    if ($i -lt $lines.Count) { Write-Host "   $($lines[$i])" }
  }
  exit 1
}
exit 0
