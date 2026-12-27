set -e
cat > scan.txt <<'SCAN'
=== SYSTEM ===
Windows: Windows 11 Home 24H2, build 26100.4652
Admin: True

=== ONEDRIVE ===
Running: True
Signed-in accounts: 1
Policy DisableFileSyncNGSC: (not set)
  Desktop    C:\Users\pat\OneDrive\Desktop  <- MOVED INTO ONEDRIVE
  Documents  C:\Users\pat\OneDrive\Documents  <- MOVED INTO ONEDRIVE
  Pictures   C:\Users\pat\OneDrive\Pictures  <- MOVED INTO ONEDRIVE
  Music      C:\Users\pat\Music
  Videos     C:\Users\pat\Videos
  Downloads  C:\Users\pat\Downloads
  C:\Users\pat\OneDrive: 4812 files (2310.4 MB on disk), 3127 cloud-only

Scan finished. Nothing was changed.
SCAN
