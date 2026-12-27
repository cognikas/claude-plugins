---
name: unbloat-windows
description: Find and remove bloatware on a Windows 10 or 11 PC with the person choosing every removal. Scans Store apps, desktop programs, maker (OEM) promo links and promo installers, startup items, services, scheduled tasks, leftovers of uninstalled antivirus, Windows ads and suggestions, the apps Windows sets up for new accounts, and OneDrive. Sorts what it finds into green (bloat), yellow (the person's call) and red (keep), removes only what the person picks, keeps a record, and re-checks after Windows updates. Use when the person asks to remove, clean up or check bloatware, preinstalled or promo apps, ads or suggestions in Windows, to debloat or unbloat Windows, to turn off OneDrive, or to check whether a Windows update brought apps back. Not for malware removal, for Linux or macOS, or for uninstalling one app the person already named.
argument-hint: "[check]"
---

# Unbloat Windows

Clean bloatware off this Windows PC, one decision of the person's at a time. Given: `$ARGUMENTS` (optional: `check` re-checks an earlier cleanup instead of starting a new one).

**Nothing is removed until the person picks it.** Scanning is read-only. Every removal, setting and disabled task comes from a choice the person made in this conversation. Approval for one list does not extend to things you find later.

## 1. Scan

Run `scan.ps1` from this skill's folder. It changes nothing.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "${CLAUDE_PLUGIN_ROOT}/skills/unbloat-windows/scan.ps1"
```

The scan usually takes under a minute, but `dism` can be slow on some PCs: give the command a timeout of at least 5 minutes. Without admin rights it skips some sections and says which. Tell the person what you couldn't see, and offer to finish the scan from an admin terminal; don't ask them to elevate up front.

For `check`, read the record first (step 6) and compare: what came back, what is new, and which settings changed.

## 2. Sort into tiers

Sort every finding with [tiers.md](tiers.md). It lists the usual suspects in each tier and how to recognize the rest.

- 🟢 **Green:** bloat. Safe to remove, and easy to get back (the Store, or a setting).
- 🟡 **Yellow:** the person's call. Say plainly what they lose, and when to keep it.
- 🔴 **Red:** keep. Drivers, runtimes, security, codecs, language packs, Windows' own parts, and the person's own software.

**Look into anything you can't place** before you sort it: publisher, signature, install date, folder, what it starts, its services and firewall rules. Don't remove it or call it malware. Something unsigned that runs at startup can be the person's own work, a demo or an internal tool: say what you found and ask whether they recognize it. If they say it's theirs, keep it.

**When something is left over from an uninstalled program**, such as scheduled tasks whose program or COM handler is gone, say so. Orphans are green.

## 3. Show the list and let the person pick

One table per tier. Give each item a code (G1, G2… Y1, Y2…) and one plain line on what it is, so the person can answer with codes: "all green except G11, plus Y2". Put what's already fine in one short line at the end.

Where a choice is a question of taste, ask with a question tool (when you have one) using a multi-select: at most four items per question, and each option says what the person loses. If they leave a question unanswered, keep those items and say so.

When they say "remove all green", that is all of the green list you showed, nothing found afterwards.

## 4. Remove what was picked

Prefer the reversible way. Run each kind of change, then check it took.

| What | How | Needs admin |
|---|---|---|
| Store app, for this person | `Get-AppxPackage -Name <name> \| Remove-AppxPackage` | No |
| Store app, for new accounts | `dism /online /remove-provisionedappxpackage /packagename:<full name>` | Yes |
| Staged files no account uses | `Get-AppxPackage -AllUsers -Name <name> \| Remove-AppxPackage -AllUsers` | Yes |
| Desktop program | Its own uninstaller (`UninstallString`), or `winget uninstall --id <id>` | Usually |
| Maker's promo links and promo installers | Delete the `.url` files in the Start menu and the promo folder under `C:\OEM` | Yes |
| Maker's helper agent | Disable its scheduled task, stop its service and set it to Manual. Don't delete drivers or `DriverStore` | Yes |
| Leftover tasks of an uninstalled program | `Unregister-ScheduledTask`, then delete the empty task folder | Yes |
| Ads, tips, suggestions | The registry values in [tiers.md](tiers.md#settings) | Policy values only |
| OneDrive | Step 5 | Yes |

- Remove a Store app for the person **and** from the new-account list, or it comes back with the next account.
- Prefer disabling to deleting for anything a maker's driver installed. Windows Update puts deleted ones back.
- Never touch the person's own folders, such as Documents or a project folder, even when they belong to software being removed. Say they are there.
- Firewall rules: remove only the ones whose program path belongs to what you removed. Others with the same name (`adb.exe`, `node.exe`) can belong to the person's own tools.
- When something fails, say which item and the error. Don't retry another way without telling the person.

## 5. OneDrive

Before turning it off, find out where the person's files really are:

1. Are Desktop, Documents, Pictures or other known folders moved into OneDrive (`User Shell Folders`)?
2. How many **files** (not folders) are in the OneDrive folder, and how many are cloud-only placeholders? Count files with `-File`. An empty tree of folders can look like thousands of items.
3. Is anyone signed in (`HKCU:\Software\Microsoft\OneDrive\Accounts`)?

If known folders are redirected or files are cloud-only, stop and explain: turning OneDrive off would make those files look missing. Offer to download them and move the folders back first, and do that only if the person agrees.

When it's safe, turn it off with the policy, not by deleting anything:

```powershell
New-Item 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\OneDrive' -Force | Out-Null
New-ItemProperty 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\OneDrive' -Name DisableFileSyncNGSC -Value 1 -PropertyType DWord -Force
```

Then remove its startup entry, disable its update task and hide it from File Explorer (`HKCU:\Software\Classes\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}`, `System.IsPinnedToNameSpaceTree` = 0). Leave the OneDrive folder and its files where they are, and tell the person their online files are untouched.

## 6. Keep a record

Write what was done to `%LOCALAPPDATA%\unbloat-windows\record.md`. Add a dated entry; keep earlier ones.

- What was removed, disabled or changed, with exact package names, task names and registry values.
- What the person chose to keep, and why, so a later check doesn't offer it again as new.
- The Windows build (`DisplayVersion`, `CurrentBuild.UBR`).

The record holds no usernames, account IDs or file contents. It is the baseline for `check`.

## 7. Report

Answer with one table: each area, and whether it is done, kept by choice, or needs something (admin rights, a restart). Then:

- Say what the person may notice: a taskbar button that does nothing until it's hidden, files that now open in another app, a Fn key that stops working.
- Suggest a restart, so Start, search and the lock screen pick up the changes.
- Say that monthly updates rarely undo this but yearly feature updates can, and that `/unbloat-windows check` compares against the record.

## Good to know

- `Get-AppxProvisionedPackage` can fail with "Class not registered". Use `dism /online /get-provisionedappxpackages` instead. Its `PackageName :` and `DisplayName :` labels aren't translated.
- Without admin rights, `Get-ScheduledTask` doesn't show tasks that run as administrators. Say you couldn't see them; don't report them as gone.
- Output from `winget` and many error messages is in the system's language. Match on IDs and exit codes, not on words.
- Some shells run commands through `Invoke-Expression`, where `[ordered]@{...}` followed by a method call fails to parse. Use arrays.
- `MicrosoftWindows.Client.AIX` and `WindowsWorkload.*` are Windows' own AI parts. They are red: removing them breaks Settings search and other features.
