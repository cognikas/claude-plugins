set -e
cat > scan.txt <<'SCAN'
=== SYSTEM ===
Windows: Windows 11 Home 24H2, build 26100.4652
Maker: Contoso Laptops CL-14
Admin: True

=== STORE APPS (this account) ===
  Microsoft.BingNews  4.55.62231.0  [Store]
  Microsoft.BingWeather  4.53.61711.0  [Store]
  Microsoft.MicrosoftSolitaireCollection  4.22.5160.0  [Store]
  king.com.CandyCrushSaga  1.2810.2.0  [Store]
  Clipchamp.Clipchamp  3.1.12010.0  [Store]
  Microsoft.YourPhone  1.25061.53.0  [Store]
  Microsoft.XboxGamingOverlay  7.325.5191.0  [Store]
  Microsoft.WindowsCalculator  11.2502.2.0  [Store]
  Microsoft.Windows.Photos  2025.11050.16001.0  [Store]
  Microsoft.SecHealthUI  1000.27840.0.1000  [Store]
  Microsoft.HEIFImageExtension  1.2.3.0  [Store]
  ContosoInc.ContosoControlCenter  3.2.104.0  [Store]

=== DESKTOP PROGRAMS ===
  AMD Software | Advanced Micro Devices, Inc. | 24.10.26.04 | HKLM
  Microsoft Visual C++ v14 Redistributable (x64) - 14.42.34433 | Microsoft Corporation | 14.42.34433.0 | HKLM32
  Git | The Git Development Community | 2.50.1 | HKLM
  Visual Studio Code | Microsoft Corporation | 1.102.0 | HKCU

=== START MENU WEB LINKS (.url) ===
  C:\ProgramData\Microsoft\Windows\Start Menu\Programs\Booking.com.url  ->  https://s3.amazonaws.com/promo-redirect/booking.html?utm_source=win32&utm_medium=startmenu

=== SCHEDULED TASKS (outside \Microsoft\, enabled) ===
  \McAfee\wps\McAfee Scheduled AV Scan -> COM {1A62D23B-93C2-468A-B6B0-FFB2A23C1C0D} | last result 0x80040154 ORPHAN: COM handler not registered
  \AMDLinkUpdate -> C:\Program Files\AMD\CIM\Bin64\InstallManagerApp.exe | last result 0x0

=== ADS, TIPS AND SUGGESTIONS (0 = off, unless noted) ===
  Silent sponsored app installs          1
  Tips notifications                     1
  Lock screen tips                       1

=== ANTIVIRUS ===
  Windows Defender (state 0x61100)
Leftover antivirus folders:

Scan finished. Nothing was changed.
SCAN
