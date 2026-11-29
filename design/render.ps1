# РџРµСЂРµСЃР±РѕСЂРєР° РєР°СЂС‚РёРЅРѕРє РїСЂРѕС„РёР»СЏ: HTML/CSS -> PNG (2x) РґР»СЏ СЃРІРµС‚Р»РѕР№ Рё С‚С‘РјРЅРѕР№ С‚РµРјС‹.
# Р—Р°РїСѓСЃРє РёР· РїР°РїРєРё design:  powershell -ExecutionPolicy Bypass -File render.ps1
$ErrorActionPreference = 'Stop'

$edge = @(
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $edge) { throw 'РќРµ РЅР°Р№РґРµРЅ Edge РёР»Рё Chrome РґР»СЏ СЂРµРЅРґРµСЂР°.' }

$design = $PSScriptRoot
$assets = Join-Path (Split-Path $design -Parent) 'assets'
New-Item -ItemType Directory -Force -Path $assets | Out-Null

$shots = @(
  @{ page = 'hero.html';         name = 'hero';         w = 1200; h = 380 },
  @{ page = 'card-globcve.html'; name = 'card-globcve'; w = 1200; h = 320 },
  @{ page = 'card-watcher.html'; name = 'card-watcher'; w = 1200; h = 320 }
)

foreach ($shot in $shots) {
  foreach ($theme in 'dark', 'light') {
    $target = Join-Path $assets ("{0}-{1}.png" -f $shot.name, $theme)
    $url = 'file:///' + ((Join-Path $design $shot.page) -replace '\\', '/') + '#' + $theme
    # Start-Process: РІС‹РІРѕРґ Р±СЂР°СѓР·РµСЂР° СѓС…РѕРґРёС‚ РІ РєРѕРЅСЃРѕР»СЊ РїСЂРѕС†РµСЃСЃР° Рё РЅРµ РїСЂРµРІСЂР°С‰Р°РµС‚СЃСЏ РІ РѕС€РёР±РєСѓ PowerShell.
    Start-Process -FilePath $edge -Wait -NoNewWindow -ArgumentList @(
      '--headless=new',
      '--disable-gpu',
      '--hide-scrollbars',
      '--no-first-run',
      '--log-level=3',
      "--user-data-dir=$env:TEMP\edge-shots",
      '--force-device-scale-factor=2',
      "--window-size=$($shot.w),$($shot.h)",
      '--virtual-time-budget=2500',
      "--screenshot=$target",
      $url
    ) | Out-Null
    if (-not (Test-Path $target)) { throw "РќРµ РѕС‚СЂРµРЅРґРµСЂРёР»РѕСЃСЊ: $target" }
    Write-Host ("ok  {0}  {1} bytes" -f (Split-Path $target -Leaf), (Get-Item $target).Length)
  }
}

