# unbloat-windows: read-only scan. Changes nothing.
# Works in Windows PowerShell 5.1 and PowerShell 7. Some sections need admin rights; without them they say so.

$ErrorActionPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'

function Write-Section($title) { ''; "=== $title ===" }
function Get-RegValue($path, $name) {
    try { (Get-ItemProperty -Path $path -Name $name -ErrorAction Stop).$name } catch { '(not set)' }
}

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)

Write-Section 'SYSTEM'
$cv = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
# ProductName still says "Windows 10" on Windows 11, so go by the build.
$product = if ([int]$cv.CurrentBuild -ge 22000) { $cv.ProductName -replace 'Windows 10', 'Windows 11' } else { $cv.ProductName }
"Windows: $product $($cv.DisplayVersion), build $($cv.CurrentBuild).$($cv.UBR)"
"Maker: $((Get-CimInstance Win32_ComputerSystem).Manufacturer) $((Get-CimInstance Win32_ComputerSystem).Model)"
"Admin: $isAdmin"
if (-not $isAdmin) { 'Not admin: PROVISIONED, STAGED and admin-only scheduled tasks are skipped or incomplete.' }
'Latest updates:'
Get-HotFix | Where-Object InstalledOn | Sort-Object InstalledOn -Descending | Select-Object -First 3 |
    ForEach-Object { "  $($_.HotFixID) $($_.InstalledOn.ToString('yyyy-MM-dd'))" }

Write-Section 'STORE APPS (this account)'
Get-AppxPackage | Where-Object { -not $_.IsFramework -and $_.SignatureKind -ne 'System' } |
    Sort-Object Name | ForEach-Object { "  $($_.Name)  $($_.Version)  [$($_.SignatureKind)]" }
'System-signed packages worth knowing about:'
Get-AppxPackage | Where-Object { $_.SignatureKind -eq 'System' -and $_.Name -match 'Copilot|AIX|Recall|WebExperience|CrossDevice' } |
    ForEach-Object { "  $($_.Name)  $($_.Version)" }

Write-Section 'DESKTOP PROGRAMS'
$uninstallKeys = @(
    @('HKLM', 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'),
    @('HKLM32', 'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'),
    @('HKCU', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*')
)
$programs = foreach ($k in $uninstallKeys) {
    Get-ItemProperty $k[1] | Where-Object { $_.DisplayName -and -not $_.SystemComponent } |
        ForEach-Object { [pscustomobject]@{ Name = $_.DisplayName; Publisher = $_.Publisher; Version = $_.DisplayVersion; Scope = $k[0] } }
}
$programs | Sort-Object Name -Unique | ForEach-Object { "  $($_.Name) | $($_.Publisher) | $($_.Version) | $($_.Scope)" }

Write-Section 'START MENU WEB LINKS (.url)'
$startMenus = @("$env:ProgramData\Microsoft\Windows\Start Menu\Programs", "$env:APPDATA\Microsoft\Windows\Start Menu\Programs")
Get-ChildItem $startMenus -Filter *.url -Recurse -Force | ForEach-Object {
    $url = (Select-String -Path $_.FullName -Pattern '^URL=(.+)$' | Select-Object -First 1).Matches.Groups[1].Value
    "  $($_.FullName)  ->  $url"
}

Write-Section 'MAKER (OEM) FOLDERS'
if (Test-Path 'C:\OEM') {
    Get-ChildItem 'C:\OEM' -Directory | ForEach-Object {
        $files = @(Get-ChildItem $_.FullName -Recurse -File -Force)
        "  {0}  ({1} files, {2:N0} MB)" -f $_.FullName, $files.Count, (($files | Measure-Object Length -Sum).Sum / 1MB)
    }
    'Installers and links under C:\OEM:'
    Get-ChildItem 'C:\OEM' -Recurse -File -Force -Include *.msi, *.exe, *.lnk, *.url |
        Select-Object -First 60 | ForEach-Object { "  $($_.FullName)" }
} else { '  No C:\OEM folder.' }

Write-Section 'STARTUP'
$runKeys = @(
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run',
    'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run',
    'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run'
)
foreach ($k in $runKeys) {
    $props = (Get-ItemProperty $k).PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' }
    foreach ($p in $props) { "  [$($k.Split(':')[0])] $($p.Name) -> $($p.Value)" }
}
Get-ChildItem "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup", "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\Startup" |
    ForEach-Object { "  [Startup folder] $($_.Name)" }
'Store apps allowed to start with Windows:'
$appData = 'HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppModel\SystemAppData'
Get-ChildItem $appData | ForEach-Object {
    $pkg = $_.PSChildName
    Get-ChildItem $_.PSPath | Where-Object { (Get-ItemProperty $_.PSPath).State -eq 2 } |
        ForEach-Object { "  $pkg / $($_.PSChildName)" }
}

Write-Section 'SERVICES (not from Windows or Microsoft)'
Get-CimInstance Win32_Service |
    Where-Object { $_.PathName -and ($_.State -eq 'Running' -or $_.StartMode -eq 'Auto') -and $_.PathName -notmatch '\\(svchost|lsass|services)\.exe' } |
    Sort-Object Name | ForEach-Object {
        $exe = ($_.PathName -replace '^"([^"]+)".*$', '$1' -replace '^(\S+\.exe).*$', '$1')
        $company = if (Test-Path $exe) { (Get-Item $exe).VersionInfo.CompanyName } else { 'FILE MISSING' }
        # Paths don't say who made a service; the file's publisher does.
        if ($company -notmatch '^Microsoft') { "  $($_.Name) | $($_.State) | $($_.StartMode) | $company | $($_.PathName)" }
    }

Write-Section 'SCHEDULED TASKS (outside \Microsoft\, enabled)'
if (-not $isAdmin) { '  Not admin: tasks that run as administrators are not shown.' }
Get-ScheduledTask | Where-Object { $_.State -ne 'Disabled' -and $_.TaskPath -notmatch '^\\Microsoft\\' } | ForEach-Object {
    $task = $_
    $notes = @()
    $actions = foreach ($a in $task.Actions) {
        if ($a.Execute) {
            $exe = [Environment]::ExpandEnvironmentVariables(($a.Execute -replace '^\\\\\?\\', '').Trim('"'))
            if ([IO.Path]::IsPathRooted($exe) -and -not (Test-Path $exe)) { $notes += 'ORPHAN: program missing' }
            $exe
        } elseif ($a.ClassId) {
            $registered = (Test-Path "Registry::HKEY_CLASSES_ROOT\CLSID\$($a.ClassId)") -or (Test-Path "Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Classes\CLSID\$($a.ClassId)")
            if (-not $registered) { $notes += 'ORPHAN: COM handler not registered' }
            "COM $($a.ClassId)"
        }
    }
    $last = (Get-ScheduledTaskInfo $task).LastTaskResult
    # Task names can hold braces, so no -f here.
    '  ' + $task.TaskPath + $task.TaskName + ' -> ' + ($actions -join '; ') + ' | last result 0x' + ('{0:X}' -f $last) + ' ' + ($notes -join ', ')
}

Write-Section 'ADS, TIPS AND SUGGESTIONS (0 = off, unless noted)'
$cdm = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager'
$adv = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
$settings = @(
    @('Silent sponsored app installs', $cdm, 'SilentInstalledAppsEnabled'),
    @('Pre-installed sponsored apps', $cdm, 'PreInstalledAppsEnabled'),
    @('Maker pre-installed apps', $cdm, 'OemPreInstalledAppsEnabled'),
    @('Tips notifications', $cdm, 'SubscribedContent-338389Enabled'),
    @('Tips (SoftLanding)', $cdm, 'SoftLandingEnabled'),
    @('Lock screen tips', $cdm, 'RotatingLockScreenOverlayEnabled'),
    @('Start suggestions', $cdm, 'SubscribedContent-338388Enabled'),
    @('Settings suggestions', $cdm, 'SubscribedContent-338393Enabled'),
    @('Start recommendations', $adv, 'Start_IrisRecommendations'),
    @('Advertising ID', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo', 'Enabled'),
    @('Tailored experiences', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy', 'TailoredExperiencesWithDiagnosticDataEnabled'),
    @('Bing in Start search', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search', 'BingSearchEnabled'),
    @('Web results policy (1 = off)', 'HKCU:\Software\Policies\Microsoft\Windows\Explorer', 'DisableSearchBoxSuggestions'),
    @('Consumer features policy (1 = off)', 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent', 'DisableWindowsConsumerFeatures'),
    @('Copilot button', $adv, 'ShowCopilotButton'),
    @('Widgets button', $adv, 'TaskbarDa')
)
foreach ($s in $settings) { "  {0,-38} {1}" -f $s[0], (Get-RegValue $s[1] $s[2]) }
'(not set) means the Windows default, which is usually on.'

Write-Section 'ONEDRIVE'
"Running: $([bool](Get-Process OneDrive))"
"Signed-in accounts: $(@(Get-ChildItem 'HKCU:\Software\Microsoft\OneDrive\Accounts' | Where-Object { (Get-ItemProperty $_.PSPath).UserEmail }).Count)"
"Policy DisableFileSyncNGSC: $(Get-RegValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\OneDrive' 'DisableFileSyncNGSC')"
$shell = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders'
$known = @(@('Desktop', 'Desktop'), @('Documents', 'Personal'), @('Pictures', 'My Pictures'), @('Music', 'My Music'), @('Videos', 'My Video'), @('Downloads', '{374DE290-123F-4565-9164-39C4925E467B}'))
foreach ($f in $known) {
    $path = $shell.($f[1])
    $flag = if ($path -match 'OneDrive') { '  <- MOVED INTO ONEDRIVE' } else { '' }
    "  {0,-10} {1}{2}" -f $f[0], $path, $flag
}
Get-ChildItem $env:USERPROFILE -Directory -Filter 'OneDrive*' | ForEach-Object {
    $files = @(Get-ChildItem $_.FullName -Recurse -File -Force)
    $cloudOnly = @($files | Where-Object { ($_.Attributes -band 0x400000) -or ($_.Attributes -band 0x40000) -or ($_.Attributes -band 0x1000) })
    "  {0}: {1} files ({2:N1} MB on disk), {3} cloud-only" -f $_.FullName, $files.Count, (($files | Measure-Object Length -Sum).Sum / 1MB), $cloudOnly.Count
}

Write-Section 'PROVISIONED (installed for every new account)'
if ($isAdmin) {
    dism /online /get-provisionedappxpackages | Select-String '^DisplayName : (.+)$' |
        ForEach-Object { "  $($_.Matches[0].Groups[1].Value.Trim())" } | Where-Object { $_ -notmatch 'WindowsWorkload\.' }
    '  (WindowsWorkload.* packages are Windows AI parts and are left out of this list.)'
} else { '  Skipped: needs admin.' }

Write-Section 'STAGED (files kept, no account uses them)'
if ($isAdmin) {
    Get-AppxPackage -AllUsers | Where-Object {
        -not $_.IsFramework -and $_.SignatureKind -ne 'System' -and
        @($_.PackageUserInformation | Where-Object { $_.InstallState -eq 'Installed' }).Count -eq 0
    } | ForEach-Object { "  $($_.Name)  $($_.Version)" }
} else { '  Skipped: needs admin.' }

Write-Section 'ANTIVIRUS'
Get-CimInstance -Namespace root/SecurityCenter2 -ClassName AntivirusProduct |
    ForEach-Object { "  $($_.displayName) (state 0x{0:X})" -f $_.productState }
'Leftover antivirus folders:'
Get-ChildItem 'C:\Program Files', 'C:\Program Files (x86)', 'C:\ProgramData' -Directory |
    Where-Object Name -match 'McAfee|Norton|Avast|AVG|Kaspersky|Bitdefender|WebAdvisor' | ForEach-Object { "  $($_.FullName)" }

''
'Scan finished. Nothing was changed.'
