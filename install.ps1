# Installe un kit de skills Claude Code (Windows PowerShell).
#   $env:KIT='android'; irm https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.ps1 | iex
# KIT : android, site, idees ou tout. $env:GLOBAL='1' pour installer dans ~\.claude\skills.
$ErrorActionPreference = 'Stop'
$kit = if ($env:KIT) { $env:KIT } else { 'tout' }
$kits = switch ($kit) {
  'android' { @('appli-android') }
  'site'    { @('site-eco') }
  'idees'   { @('idees') }
  'tout'    { @('site-eco', 'appli-android', 'idees') }
  default   { throw "Kit inconnu : $kit (android, site, idees ou tout)" }
}
$cible = if ($env:GLOBAL -eq '1') { Join-Path $HOME '.claude\skills' } else { '.claude\skills' }
$tmp = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
  $zip = Join-Path $tmp 'kit.zip'
  Invoke-WebRequest 'https://codeload.github.com/scalariapp-byte/Skills-Claude-/zip/refs/heads/main' -OutFile $zip -UseBasicParsing
  Expand-Archive $zip $tmp
  $src = Get-ChildItem $tmp -Directory | Select-Object -First 1
  New-Item -ItemType Directory $cible -Force | Out-Null
  foreach ($k in $kits) {
    Get-ChildItem (Join-Path $src.FullName "kits\$k\skills") -Directory | ForEach-Object {
      $dest = Join-Path $cible $_.Name
      if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
      Copy-Item $_.FullName $dest -Recurse
      Write-Host "  /$($_.Name)"
    }
  }
  Write-Host "Installé dans $cible. Relance Claude Code puis tape / pour voir les commandes."
} finally { Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue; Remove-Item Env:KIT, Env:GLOBAL -ErrorAction SilentlyContinue }
