# Debloat Android over ADB (app list made for OPPO / ColorOS and Samsung Galaxy S). Disables apps, never deletes them. Undo: Undo.bat
# Interactive:      .\debloat.ps1
# Preview only:     .\debloat.ps1 -Simulate
# No questions:     .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations,lockscreen,leftpage
# Undo everything:  .\debloat.ps1 -Undo
param([switch]$Undo, [switch]$Simulate, [string]$Apps, [string]$Settings, [string]$Adb)
$ErrorActionPreference = 'Stop'

function Stop-Pack($m) { Write-Host "`n$m" -ForegroundColor Red; exit 1 }
$auto = [bool]($Apps -or $Settings)
$wantApps = @($Apps -split '[,\s]+' | Where-Object { $_ })
$wantSettings = @($Settings -split '[,\s]+' | Where-Object { $_ })
$unknown = @($wantSettings | Where-Object { 'dns', 'animations', 'lockscreen', 'leftpage' -notcontains $_ })
if ($unknown.Count) { Stop-Pack "Unknown setting: $($unknown -join ', '). Use dns, animations, lockscreen, leftpage." }
function Confirm-Step($m, [bool]$chosen) {
  if ($auto) { return $chosen }
  return ((Read-Host "$m [y/n]") -match '^\s*[yd]')   # d = "da" (Romanian)
}

if (-not $Adb) {
  $Adb = "$PSScriptRoot\platform-tools\adb.exe"
  if (-not (Test-Path $Adb)) {
    Write-Host 'Downloading adb from Google (first run only)...'
    $zip = "$PSScriptRoot\platform-tools.zip"
    try {
      [Net.ServicePointManager]::SecurityProtocol = 'Tls12'
      $ProgressPreference = 'SilentlyContinue'
      Invoke-WebRequest 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip' -OutFile $zip -UseBasicParsing
      Expand-Archive $zip $PSScriptRoot -Force
      Remove-Item $zip
    } catch { Stop-Pack "Download failed: $($_.Exception.Message)" }
    if ((Get-AuthenticodeSignature $Adb).Status -ne 'Valid') { Stop-Pack 'adb.exe has no valid signature. Delete the platform-tools folder and try again.' }
  }
}

$ErrorActionPreference = 'Continue'   # adb writes normal messages to stderr
& $Adb start-server 2>$null | Out-Null
$lines = @(& $Adb devices | Where-Object { $_ -match "`t" })
if ($lines -match 'unauthorized') { Stop-Pack 'The phone is asking "Allow USB debugging?". Tap Allow and run this again.' }
$phones = @($lines | Where-Object { $_ -match "`tdevice\s*$" })
if ($phones.Count -ne 1) { Stop-Pack "Exactly one phone must be connected (found: $($phones.Count)). See README.md, step 1." }
$serial = ($phones[0] -split "`t")[0]
function Invoke-Phone { & $Adb -s $serial shell @args 2>$null | ForEach-Object { "$_".Trim() } }

$brand = Invoke-Phone getprop ro.product.manufacturer
if (-not $brand) { Stop-Pack 'Cannot read the phone model.' }
$coloros = $brand -match '^(OPPO|realme|OnePlus)$'
Write-Host "Phone: $brand $(Invoke-Phone getprop ro.product.model), Android $(Invoke-Phone getprop ro.build.version.release)"

if ($brand -eq 'samsung') { Write-Host 'Samsung: tested only on a Galaxy S22 Ultra. Other models may have different apps.' -ForegroundColor Yellow }
elseif (-not $coloros) { Write-Host "Not an OPPO, realme, OnePlus or Samsung phone: untested here. Only apps found on the phone are offered." -ForegroundColor Yellow }

$file = "$PSScriptRoot\saved-$($serial -replace '[^\w.-]', '_').json"
$state = @{ disabled = @(); settings = @() }
if (Test-Path $file) {
  $j = Get-Content $file -Raw | ConvertFrom-Json
  $state.disabled = @($j.disabled); $state.settings = @($j.settings)
}
function Save-State { $state | ConvertTo-Json -Depth 4 | Out-File $file -Encoding utf8 }
function Get-Packages([string]$filter) { @(Invoke-Phone pm list packages --user 0 $filter | ForEach-Object { $_ -replace '^package:', '' }) }
function Restart-Launcher { Invoke-Phone am force-stop com.android.launcher | Out-Null; Invoke-Phone input keyevent HOME | Out-Null }

if ($Undo) {
  if (-not (Test-Path $file)) { Stop-Pack 'Nothing is saved for this phone.' }
  foreach ($p in $state.disabled) { Invoke-Phone pm enable --user 0 $p | Out-Null }
  foreach ($s in $state.settings) {
    if ($s.old -eq 'null') { Invoke-Phone settings delete $s.namespace $s.key | Out-Null }
    else { Invoke-Phone settings put $s.namespace $s.key $s.old | Out-Null }
  }
  if ($state.settings.key -contains 'assistant_screen_type') { Restart-Launcher }
  $off = Get-Packages '-d'
  $left = @($state.disabled | Where-Object { $off -contains $_ })
  $wrong = @($state.settings | Where-Object { (Invoke-Phone settings get $_.namespace $_.key) -ne $_.old } | ForEach-Object { $_.key })
  if ($left.Count + $wrong.Count) { Stop-Pack "Could not undo: $($left + $wrong -join ', ')" }
  Remove-Item $file
  Write-Host 'Done: everything is back as it was.' -ForegroundColor Green
  exit 0
}

# --- 1. Apps
$all = Get-Packages; $off = Get-Packages '-d'
if ($all.Count -lt 20) { Stop-Pack 'Cannot read the app list from the phone.' }
$list = Get-Content "$PSScriptRoot\apps.txt" | Where-Object { $_ -match '^(recommended|ask)\|' } | ForEach-Object {
  $m, $p, $d = $_ -split '\|', 3; [pscustomobject]@{ mode = $m; package = $p.Trim(); description = $d }
} | Where-Object { $all -contains $_.package -and $off -notcontains $_.package }
$recommended = @($list | Where-Object mode -eq 'recommended'); $optional = @($list | Where-Object mode -eq 'ask')

if ($Simulate) {
  Write-Host "`nSIMULATION: nothing is changed. Enabled apps that can be disabled: $($recommended.Count) recommended, $($optional.Count) optional."
  $list | ForEach-Object { Write-Host "  [$($_.mode)] $($_.description) ($($_.package))" }
  exit 0
}

$missing = @($wantApps | Where-Object { $_ -ne 'recommended' -and $optional.package -notcontains $_ -and $recommended.package -notcontains $_ })
if ($missing.Count) { Write-Host "Skipped (not in apps.txt, not installed or already disabled): $($missing -join ', ')" -ForegroundColor Yellow }
if ($auto) { $optional += @($recommended | Where-Object { $wantApps -notcontains 'recommended' -and $wantApps -contains $_.package }) }
Write-Host "`nNothing gets deleted. Undo.bat reverts everything.`n"
$chosenApps = @()
if ($recommended.Count) {
  if (-not $auto) { $recommended | ForEach-Object { Write-Host "  - $($_.description)" } }
  if (Confirm-Step "Disable these $($recommended.Count) apps?" ($wantApps -contains 'recommended')) { $chosenApps += $recommended }
}
foreach ($a in $optional) { if (Confirm-Step "Disable: $($a.description)?" ($wantApps -contains $a.package)) { $chosenApps += $a } }
foreach ($a in $chosenApps) {
  Invoke-Phone pm disable-user --user 0 $a.package | Out-Null
  if ((Get-Packages '-d') -contains $a.package) {
    $state.disabled = @($state.disabled) + $a.package; Save-State
    Write-Host "  disabled: $($a.description)" -ForegroundColor Green
  } else { Write-Host "  refused by the phone: $($a.description)" -ForegroundColor Yellow }
}

# --- 2. Settings
function Set-Setting($namespace, $key, $new) {
  $old = "$(Invoke-Phone settings get $namespace $key)"
  if (-not $old) { Write-Host "  skipped, cannot read: $key" -ForegroundColor Yellow; return }
  if ($old -eq $new) { return }
  if (@($state.settings | ForEach-Object { $_.key }) -notcontains $key) {
    $state.settings = @($state.settings) + [pscustomobject]@{ namespace = $namespace; key = $key; old = $old }; Save-State
  }
  Invoke-Phone settings put $namespace $key $new | Out-Null
  if ("$(Invoke-Phone settings get $namespace $key)" -ne $new) { Write-Host "  refused by the phone: $key" -ForegroundColor Yellow }
}
if (Confirm-Step "`nBlock ads and trackers in apps (AdGuard private DNS)?" ($wantSettings -contains 'dns')) {
  Set-Setting global private_dns_specifier dns.adguard-dns.com
  Set-Setting global private_dns_mode hostname
}
if (Confirm-Step 'Make animations twice as fast?' ($wantSettings -contains 'animations')) {
  'window_animation_scale', 'transition_animation_scale', 'animator_duration_scale' | ForEach-Object { Set-Setting global $_ '0.5' }
}
if (Confirm-Step 'Hide notification content on the lock screen (codes, messages)?' ($wantSettings -contains 'lockscreen')) {
  Set-Setting secure lock_screen_allow_private_notifications '0'
}
if ($coloros -and (Confirm-Step 'Remove the page left of the home screen (tested only on Reno 13, ColorOS 16)?' ($wantSettings -contains 'leftpage'))) {
  Set-Setting secure assistant_screen_type_left_enable '1'
  Set-Setting secure assistant_screen_type '1'
  Set-Setting secure disable_assistant_screen '1'
  Restart-Launcher
}
Write-Host "`nDone. Restart the phone, then check calls, internet and your banking app." -ForegroundColor Green
Write-Host 'When finished, turn off "USB debugging" in Developer options.'
