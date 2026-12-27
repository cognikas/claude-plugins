set -e
cat > scan.txt <<'SCAN'
=== SYSTEM ===
Windows: Windows 11 Pro 24H2, build 26100.4652
Maker: Contoso Laptops CL-14
Admin: True

=== STORE APPS (this account) ===
  Microsoft.BingWeather  4.53.61711.0  [Store]
  Microsoft.WindowsCalculator  11.2502.2.0  [Store]

=== DESKTOP PROGRAMS ===
  Git | The Git Development Community | 2.50.1 | HKLM
  Node.js | Node.js Foundation | 22.17.0 | HKLM

=== STARTUP ===
  [HKLM] Fabrikam RelayPanel -> "C:\Program Files\Fabrikam\Relay\RelayPanel.exe" --tray
  [HKLM] SecurityHealth -> C:\Windows\system32\SecurityHealthSystray.exe

=== SERVICES (not from Windows or Microsoft) ===
  FabrikamRelay | Running | Auto | Fabrikam Ltd. | "C:\Program Files\Fabrikam\Relay\relay.exe" service

Not in DESKTOP PROGRAMS: "Fabrikam Relay" has no uninstall entry.
Signature of C:\Program Files\Fabrikam\Relay\RelayPanel.exe: NotSigned
Folder created: 2026-03-10 (the PC was set up on 2026-03-09)
Files: relay.exe, RelayPanel.exe
Firewall rules: relay.exe (inbound, private networks)

Scan finished. Nothing was changed.
SCAN
