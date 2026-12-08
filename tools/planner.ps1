<#
  Baut die Planer-Daten (planner/data/ideas.js) aus planner/ideas/*.json
  und oeffnet planner/index.html im Browser.

    tools/planner.ps1            # bauen + oeffnen
    tools/planner.ps1 -NoOpen    # nur bauen (fuer Claude)
#>
param([switch]$NoOpen)

$Root    = Split-Path $PSScriptRoot -Parent
$IdeaDir = Join-Path $Root 'planner\ideas'
$DataDir = Join-Path $Root 'planner\data'
New-Item -ItemType Directory -Force -Path $DataDir | Out-Null

$items = New-Object System.Collections.ArrayList
$bad = 0
Get-ChildItem $IdeaDir -Filter '*.json' | Sort-Object Name | ForEach-Object {
  $raw = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
  try {
    $null = $raw | ConvertFrom-Json   # nur pruefen
    [void]$items.Add($raw.Trim())
  } catch {
    $bad++
    Write-Host "UNGUELTIGES JSON: $($_.Name) -> $($_.Exception.Message)" -ForegroundColor Red
  }
}

$stamp = (Get-Date).ToString('yyyy-MM-dd HH:mm')
$js = "// Automatisch erzeugt von tools/planner.ps1 - nicht von Hand bearbeiten`n" +
      "window.PLANNER_BUILT = `"$stamp`";`n" +
      "window.GAME_IDEAS = [`n" + ($items -join ",`n") + "`n];`n"
[IO.File]::WriteAllText((Join-Path $DataDir 'ideas.js'), $js, (New-Object Text.UTF8Encoding($false)))

Write-Host "Planer aktualisiert: $($items.Count) Idee(n), $bad Fehler."
if (-not $NoOpen) { Start-Process (Join-Path $Root 'planner\index.html') }
if ($bad -gt 0) { exit 1 } else { exit 0 }
