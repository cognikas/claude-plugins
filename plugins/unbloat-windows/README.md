# unbloat-windows

A Claude Code plugin that cleans bloatware off a Windows 10 or 11 PC, with you choosing every removal.

It scans first and changes nothing. You get what it found in three lists, then pick by code ("all green except G11, plus Y2"). After a Windows update, `check` compares the PC against what was done.

## Install

```text
/plugin marketplace add cognikas/claude-plugins
/plugin install unbloat-windows@cognikas
```

In sessions that are already open, run `/reload-plugins`.

## Use

```text
/unbloat-windows:unbloat-windows
```

Or just say "remove the bloatware from my PC", "turn off OneDrive" or "did the Windows update bring anything back?". To re-check an earlier cleanup:

```text
/unbloat-windows:unbloat-windows check
```

Run Claude Code from an **admin terminal** for the full job. Without admin rights it still removes Store apps from your account and changes your own settings, and it says what it couldn't see or change.

## What it looks at

| Area | Examples |
|---|---|
| Store apps | Bing apps, Clipchamp, Solitaire, Dev Home, Widgets, Teams for personal use |
| Maker (OEM) extras | Start menu links to travel sites and browser games, promo installers waiting in `C:\OEM`, control centers, audio enhancers, helper agents |
| Leftovers | Scheduled tasks of an antivirus trial that was uninstalled long ago |
| Startup, services, tasks | What starts with Windows and who made it |
| Ads and suggestions | Sponsored app installs, tips, lock screen ads, Start and Settings suggestions, web results in Start search |
| New accounts | Apps Windows installs for every new account, and staged files no account uses |
| OneDrive | Whether your folders were moved into it before it's turned off |

## Green, yellow, red

| Tier | Means | What happens |
|---|---|---|
| 🟢 Green | Bloat | Offered for removal. All of it comes back from the Store or a setting |
| 🟡 Yellow | Your call | Each item says what you lose and when to keep it: Phone Link, Game Bar, the maker's fan and battery tool, audio enhancers |
| 🔴 Red | Keep | Drivers, runtimes, security, codecs, language packs, Windows' own parts and your own software. Never offered |

Software it can't place is looked into and shown to you, not removed: an unsigned program that starts with Windows can be your own tool.

## The record

What was removed, changed and kept on purpose goes to `%LOCALAPPDATA%\unbloat-windows\record.md`, with the Windows build. `check` uses it to tell what came back from what you chose to keep. It holds no usernames, account IDs or file contents.

## Good to know

- Store apps are removed for your account **and** from the list for new accounts, so they don't come back with the next account.
- Monthly updates rarely undo the cleanup. Yearly feature updates can: run `check` afterwards.
- Maker helpers that came with a driver are disabled, not deleted, because Windows Update puts deleted ones back.
- OneDrive is turned off with Windows' own policy. Your files, local and online, stay where they are.
- Nothing is sent anywhere. The scan only reads this PC.

## Files

| File | What it is |
|---|---|
| `skills/unbloat-windows/SKILL.md` | The skill |
| `skills/unbloat-windows/tiers.md` | What goes in each tier, and the exact settings |
| `skills/unbloat-windows/scan.ps1` | The read-only scan (Windows PowerShell 5.1 and PowerShell 7) |
| `evals/` | Test cases. Run them with `claude plugin eval .` |

## License

MIT, as for the rest of this repository.
