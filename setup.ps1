<#
  Godot Master Engine - Setup
  Installiert alles Noetige und kann gefahrlos mehrmals gestartet werden.
  Aufruf normalerweise ueber start.bat.

  Parameter:
    -Force        Godot und Addons neu herunterladen
    -SkipImport   Ersten Godot-Import ueberspringen
#>
param(
  [switch]$Force,
  [switch]$SkipImport
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # macht Invoke-WebRequest viel schneller
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Root      = $PSScriptRoot
$GameDir   = Join-Path $Root 'game'
$ToolsDir  = Join-Path $Root 'tools'
$DlDir     = Join-Path $ToolsDir 'downloads'
$GodotDir  = Join-Path $ToolsDir 'godot'
$StateFile = Join-Path $ToolsDir 'setup-state.json'
$Config    = Get-Content (Join-Path $Root 'addons.json') -Raw | ConvertFrom-Json

New-Item -ItemType Directory -Force -Path $DlDir, $GodotDir | Out-Null

$Warnings = New-Object System.Collections.ArrayList

function Step($text)  { Write-Host ""; Write-Host "==> $text" -ForegroundColor Cyan }
function Ok($text)    { Write-Host "    OK  $text" -ForegroundColor Green }
function Info($text)  { Write-Host "    ..  $text" -ForegroundColor Gray }
function Warn($text)  { Write-Host "    !!  $text" -ForegroundColor Yellow; [void]$Warnings.Add($text) }

function Refresh-Path {
  $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
  $user    = [Environment]::GetEnvironmentVariable('Path', 'User')
  $extra   = Join-Path $env:USERPROFILE '.local\bin'
  $env:Path = "$machine;$user;$extra"
}

function Has-Command($name) { return [bool](Get-Command $name -ErrorAction SilentlyContinue) }

function Winget-Install($id, $label) {
  if (-not (Has-Command 'winget')) {
    Warn "winget fehlt. Bitte $label manuell installieren."
    return $false
  }
  Info "Installiere $label ueber winget ..."
  winget install --id $id -e --silent --accept-source-agreements --accept-package-agreements | Out-Host
  Refresh-Path
  return $true
}

function Get-LatestRelease($repo) {
  $headers = @{ 'User-Agent' = 'godot-master-engine-setup'; 'Accept' = 'application/vnd.github+json' }
  if ($env:GITHUB_TOKEN) { $headers['Authorization'] = "Bearer $($env:GITHUB_TOKEN)" }
  # Erst "latest" (stabile Version), sonst neuestes Release inkl. Pre-Release
  try {
    return Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers $headers
  } catch {
    $all = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases?per_page=5" -Headers $headers
    if ($all -and $all.Count -gt 0) { return $all[0] }
    throw "Kein Release fuer $repo gefunden."
  }
}

function Download($url, $target) {
  Info "Lade $(Split-Path $target -Leaf) ..."
  Invoke-WebRequest -Uri $url -OutFile $target -UseBasicParsing -Headers @{ 'User-Agent' = 'godot-master-engine-setup' }
}

function Extract-Fresh($zip, $dest) {
  if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
  Expand-Archive -Path $zip -DestinationPath $dest -Force
}

function Find-AddonDir($searchRoot, $relPath) {
  # Sucht z. B. "addons/terrain_3d" irgendwo im entpackten Ordner
  $leaf = Split-Path $relPath -Leaf
  $parentName = Split-Path (Split-Path $relPath -Parent) -Leaf
  Get-ChildItem -Path $searchRoot -Directory -Recurse -Filter $leaf |
    Where-Object { $_.Parent.Name -eq $parentName } |
    Sort-Object { $_.FullName.Length } |
    Select-Object -First 1
}

function Enable-Plugins($cfgPaths) {
  $projFile = Join-Path $GameDir 'project.godot'
  $text = Get-Content $projFile -Raw
  $quoted = ($cfgPaths | ForEach-Object { '"' + $_ + '"' }) -join ', '
  $line = "enabled=PackedStringArray($quoted)"
  if ($text -match '(?m)^\[editor_plugins\]') {
    $text = [regex]::Replace($text, '(?ms)(^\[editor_plugins\]\s*\r?\n)(enabled=PackedStringArray\([^\)]*\)\r?\n)?', "`$1$line`r`n")
  } else {
    $text = $text.TrimEnd() + "`r`n`r`n[editor_plugins]`r`n`r`n$line`r`n"
  }
  Set-Content -Path $projFile -Value $text -Encoding UTF8
}

$State = @{}
if (Test-Path $StateFile) {
  (Get-Content $StateFile -Raw | ConvertFrom-Json).psobject.Properties | ForEach-Object { $State[$_.Name] = $_.Value }
}

Write-Host ""
Write-Host "  ============================================" -ForegroundColor Magenta
Write-Host "     GODOT MASTER ENGINE  -  Setup" -ForegroundColor Magenta
Write-Host "  ============================================" -ForegroundColor Magenta

# ---------------------------------------------------------------- 1. Git
Step "Git pruefen"
Refresh-Path
if (Has-Command 'git') { Ok (git --version) }
else { [void](Winget-Install 'Git.Git' 'Git for Windows'); if (Has-Command 'git') { Ok 'Git installiert' } else { Warn 'Git fehlt (Claude Code nutzt dann PowerShell statt Bash).' } }

# ---------------------------------------------------------------- 2. Node.js (fuer Godot-MCP)
Step "Node.js pruefen (fuer den Godot-MCP-Server)"
if (Has-Command 'node') { Ok "Node $(node --version)" }
else { [void](Winget-Install 'OpenJS.NodeJS.LTS' 'Node.js LTS'); if (Has-Command 'node') { Ok 'Node.js installiert' } else { Warn 'Node.js fehlt. Claude kann Godot dann nicht selbst starten (MCP).' } }

# ---------------------------------------------------------------- 3. Godot + Voxel Tools
Step "Godot mit Voxel Tools"
$godotExe = $null
if (-not $Force) {
  $godotExe = Get-ChildItem $GodotDir -Recurse -Filter '*.exe' -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -notmatch '(?i)console' } | Select-Object -First 1
}
if (-not $godotExe) {
  try {
    $rel = Get-LatestRelease $Config.engine.repo
    $asset = $rel.assets | Where-Object { $_.name -match $Config.engine.asset_pattern } | Select-Object -First 1
    if (-not $asset) { $asset = $rel.assets | Where-Object { $_.name -match $Config.engine.asset_fallback_pattern } | Select-Object -First 1 }
    if (-not $asset) { throw "Kein Windows-Editor im Release $($rel.tag_name) gefunden." }
    $zip = Join-Path $DlDir $asset.name
    Download $asset.browser_download_url $zip
    Extract-Fresh $zip $GodotDir
    $godotExe = Get-ChildItem $GodotDir -Recurse -Filter '*.exe' | Where-Object { $_.Name -notmatch '(?i)console' } | Select-Object -First 1
    $State['godot_release'] = $rel.tag_name
    Ok "Godot + Voxel Tools $($rel.tag_name)"
  } catch {
    Warn "Voxel-Build konnte nicht geladen werden: $($_.Exception.Message)"
    Warn "Fallback: offizielles Godot (OHNE Voxel Tools). Voxel-Features sind dann nicht verfuegbar."
    Warn "Manuell: https://github.com/Zylann/godot_voxel/releases -> Windows-Editor nach tools\godot entpacken."
    [void](Winget-Install 'GodotEngine.GodotEngine' 'Godot Engine')
    $cmd = Get-Command 'godot*' -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) { $godotExe = Get-Item $cmd.Source }
  }
} else { Ok "Bereits vorhanden: $($godotExe.Name)" }

if ($godotExe) {
  $consoleExe = Get-ChildItem $godotExe.DirectoryName -Filter '*console*.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
  $State['godot_path'] = $godotExe.FullName
  $State['godot_console_path'] = if ($consoleExe) { $consoleExe.FullName } else { $godotExe.FullName }
  [Environment]::SetEnvironmentVariable('GODOT_PATH', $godotExe.FullName, 'User')
  $env:GODOT_PATH = $godotExe.FullName
  try { $ver = & $State['godot_console_path'] --version 2>$null; if ($ver) { $State['godot_version'] = "$ver".Trim(); Info "Version: $($State['godot_version'])" } } catch {}
} else {
  Warn 'Kein Godot gefunden. Bitte manuell installieren und setup erneut starten.'
}

# ---------------------------------------------------------------- 4. Addons
Step "Godot-Addons"
$enabled = New-Object System.Collections.ArrayList
foreach ($a in $Config.addons) {
  if ($a.mode -ne 'auto') { continue }
  $target = Join-Path $Root $a.copy_to
  if ((Test-Path $target) -and -not $Force) {
    Ok "$($a.name) bereits installiert"
    [void]$enabled.Add($a.plugin_cfg)
    continue
  }
  try {
    $rel = Get-LatestRelease $a.repo
    $asset = $rel.assets | Where-Object { $_.name -match $a.asset_pattern } | Select-Object -First 1
    $zip = Join-Path $DlDir "$($a.id).zip"
    if ($asset) { Download $asset.browser_download_url $zip }
    elseif ($a.use_source_zip_if_no_asset) { Download $rel.zipball_url $zip }
    else { throw "Kein passendes Download-Paket in $($rel.tag_name)." }
    $tmp = Join-Path $DlDir "$($a.id)_x"
    Extract-Fresh $zip $tmp
    $src = Find-AddonDir $tmp $a.copy_from
    if (-not $src) { throw "Ordner $($a.copy_from) nicht im Paket gefunden." }
    if (Test-Path $target) { Remove-Item $target -Recurse -Force }
    New-Item -ItemType Directory -Force -Path (Split-Path $target -Parent) | Out-Null
    Copy-Item $src.FullName $target -Recurse -Force
    Remove-Item $tmp -Recurse -Force
    $State["addon_$($a.id)"] = $rel.tag_name
    [void]$enabled.Add($a.plugin_cfg)
    Ok "$($a.name) $($rel.tag_name)"
  } catch {
    Warn "$($a.name) fehlgeschlagen: $($_.Exception.Message)  ->  https://github.com/$($a.repo)/releases"
  }
}
# Nur Plugins aktivieren, deren plugin.cfg wirklich existiert (GDExtensions ohne plugin.cfg laufen trotzdem)
$valid = @($enabled | Where-Object { Test-Path (Join-Path $GameDir ($_ -replace '^res://', '')) })
Enable-Plugins $valid
Ok "Plugins aktiviert: $($valid.Count)"
Info 'Jolt Physics: in project.godot aktiviert (eingebaut).'
Info 'Recast Navigation: steckt in Godots Navigation (eingebaut).'

# ---------------------------------------------------------------- 5. Claude Code
Step "Claude Code"
Refresh-Path
if (Has-Command 'claude') { Ok "Claude Code gefunden" }
else {
  Info 'Installiere Claude Code (offizieller Installer) ...'
  try {
    Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
    Refresh-Path
    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    $bin = Join-Path $env:USERPROFILE '.local\bin'
    if ($userPath -notlike "*$bin*") { [Environment]::SetEnvironmentVariable('Path', "$userPath;$bin", 'User') }
    if (Has-Command 'claude') { Ok 'Claude Code installiert' } else { Warn 'Claude Code installiert, aber nicht im PATH. Konsole neu oeffnen.' }
  } catch { Warn "Claude-Code-Installation fehlgeschlagen: $($_.Exception.Message)" }
}

# ---------------------------------------------------------------- 6. Erster Godot-Import
if ($godotExe -and -not $SkipImport -and -not (Test-Path (Join-Path $GameDir '.godot'))) {
  Step "Erster Godot-Import (kann 1-3 Minuten dauern)"
  try {
    $p = Start-Process -FilePath $State['godot_console_path'] -ArgumentList '--headless', '--editor', '--quit', '--path', "`"$GameDir`"" -PassThru -NoNewWindow
    if (-not $p.WaitForExit(300000)) { $p.Kill(); Warn 'Import abgebrochen (Timeout). Beim ersten Oeffnen im Editor laeuft er erneut.' }
    else { Ok 'Projekt importiert' }
  } catch { Warn "Import fehlgeschlagen: $($_.Exception.Message)" }
}

# ---------------------------------------------------------------- 7. Status speichern
$State['setup_date'] = (Get-Date).ToString('s')
$State | ConvertTo-Json | Set-Content $StateFile -Encoding UTF8

Write-Host ""
if ($Warnings.Count -gt 0) {
  Write-Host "  Fertig, mit $($Warnings.Count) Hinweis(en):" -ForegroundColor Yellow
  $Warnings | ForEach-Object { Write-Host "   - $_" -ForegroundColor Yellow }
} else {
  Write-Host "  Alles bereit." -ForegroundColor Green
}
exit 0
