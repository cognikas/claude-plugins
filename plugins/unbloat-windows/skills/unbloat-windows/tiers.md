# Tiers

How to sort what the scan finds. Names are package names (Store apps) or what Installed apps shows. A name that isn't here goes by the rules at the end of each tier.

## 🟢 Green: bloat

Safe to remove. Each comes back from the Store or by undoing a setting.

**Microsoft apps**

| Package | What it is |
|---|---|
| `Microsoft.BingSearch`, `Microsoft.BingNews`, `Microsoft.BingWeather` | Bing add-ons, news and weather |
| `Microsoft.GetHelp`, `Microsoft.Getstarted`, `Microsoft.WindowsFeedbackHub` | Help, tips and feedback apps |
| `Microsoft.PowerAutomateDesktop` | Automation tool most people never open |
| `Microsoft.Windows.DevHome` | Dev Home, retired by Microsoft |
| `MicrosoftCorporationII.Windows365` | Windows 365 cloud PC launcher (useless without a subscription) |
| `Microsoft.StartExperiencesApp` | Start menu promotions |
| `MicrosoftWindows.Client.WebExperience` | Widgets (news and weather panel) |
| `Microsoft.MicrosoftOfficeHub` | Microsoft 365 upsell |
| `MSTeams`, `MicrosoftTeams` | Teams for personal use |
| `Clipchamp.Clipchamp` | Video editor |
| `Microsoft.MicrosoftSolitaireCollection` | Solitaire, with ads |
| `Microsoft.Todos`, `MicrosoftCorporationII.MicrosoftFamily`, `Microsoft.People`, `Microsoft.WindowsMaps` | Rarely used |
| `Microsoft.GamingApp`, `Microsoft.Xbox.TCUI` | Xbox app. Yellow if the person plays Game Pass games |
| `Microsoft.ZuneMusic`, `Microsoft.ZuneVideo` | Media Player, Movies & TV |
| `Microsoft.WindowsAlarms`, `Microsoft.WindowsSoundRecorder` | Clock, Sound Recorder |
| `Microsoft.OutlookForWindows`, `microsoft.windowscommunicationsapps` | New Outlook, old Mail and Calendar. Ask first if the person reads mail there |

**From the maker or partners**

- Games and trials preloaded by the maker: card and casual game publishers, `*DropboxOEM*`, `*ExpressVPN*`, `*Spotify*`, `*Disney*`, `*TikTok*`, `*Instagram*`, `*Facebook*`, `*PrimeVideo*`, `*Netflix*`, `*CandyCrush*`.
- Start menu `.url` links that go through a tracking redirect (`utm_source=`, `utm_medium=startmenu`, an S3 bucket) to a travel site, a browser game or a store page.
- The maker's promo folders, such as `C:\OEM\Preload\Weblinks` (the originals of those links) and promo-campaign folders holding installers waiting to run (for example `C:\OEM\Amundsen*` on Acer). Check first that the program that runs them isn't installed or scheduled.

**Leftovers**

- Scheduled tasks of an uninstalled program, usually antivirus trials (McAfee, Norton): the program's folder is gone, or the task runs a COM handler whose CLSID isn't registered.

**Settings**

See [Settings](#settings). Each value set to its "off" value is green.

**Rule for the rest:** an app or link whose only job is to sell, advertise or promote something, or a leftover with nothing left to run.

## 🟡 Yellow: the person's call

Say what they lose and when to keep it.

| What | Remove if… | Keep if… |
|---|---|---|
| Phone Link (`Microsoft.YourPhone`), `MicrosoftWindows.CrossDevice` | No phone is connected to Windows. ADB and Android Studio don't need it | Texts or calls on the PC |
| Xbox Game Bar (`Microsoft.XboxGamingOverlay`, `XboxSpeechToTextOverlay`) | No game recording with Win+G | They record or screenshot games |
| `MicrosoftCorporationII.QuickAssist` | Nobody helps them remotely | Family or IT helps remotely |
| iCloud, Apple Devices | No iPhone | iPhone photos or backups |
| Maker's control center (AcerSense, MyASUS, Lenovo Vantage, HP Smart, Dell SupportAssist…) | They don't use its fan, battery or update features | It sets fan modes or a battery charge limit on this model |
| Maker's audio enhancers (DTS, Dolby, Waves, Senary, PurifiedVoice and similar) | The speakers or mic sound fine without them: they should test | They like the current sound or mic noise filtering |
| Maker's helper agents (care center, device info, quick access, update agents) | They send data or nag. Look at each: one may be broken already | It powers Fn keys or the display color profile: say so, and recommend keeping it |
| `Microsoft.MicrosoftStickyNotes`, `Microsoft.WindowsCamera`, `Microsoft.ScreenSketch` | Not used | Used |
| Edge starting with Windows (`MicrosoftEdgeAutoLaunch_*`) | Another browser is their main one | They want Edge to open faster |
| Edge's `PlatformExperiencesHelper_*` tasks | Always fine to disable. An Edge update may turn them back on | — |
| Web results in Start search | They want local-only, faster search | They search the web from Start |

**Rule for the rest:** it does something real but many people never use it, or removing it changes how the hardware behaves.

## 🔴 Red: keep

- Drivers and their tools: AMD, Intel, NVIDIA, Realtek, chipset software, and anything under `C:\Windows\System32\DriverStore`.
- Runtimes: Visual C++ Redistributables, .NET, `Microsoft.VCLibs`, `Microsoft.UI.Xaml`, `Microsoft.WindowsAppRuntime`, `MicrosoftCorporationII.WinAppRuntime.*`, WebView2.
- Microsoft Edge itself. Windows depends on it.
- `Microsoft.WindowsStore`, `Microsoft.StorePurchaseApp`, `Microsoft.DesktopAppInstaller` (winget), `Microsoft.Winget.Source`.
- `Microsoft.SecHealthUI` (Windows Security) and whatever the security center reports as the active antivirus.
- Codecs and image formats: `*VideoExtension*`, `*ImageExtension*`, `Microsoft.WebMediaExtensions`, `Microsoft.RawImageExtension`.
- Language packs and handwriting: `Microsoft.LanguageExperiencePack*`, `Microsoft.Ink.Handwriting.*`.
- Windows' own parts: `MicrosoftWindows.Client.AIX`, `WindowsWorkload.*`, `Microsoft.ApplicationCompatibilityEnhancements`, `Microsoft.WidgetsPlatformRuntime`, `Microsoft.XboxIdentityProvider` (games use it to sign in).
- Core apps: Photos, Paint, Notepad, Calculator, Terminal, PowerShell.
- The maker's storage, power and thermal services (for example `StorPSCTL`), and the scheduled tasks drivers use to update.
- Everything the person installed themselves: developer tools, browsers, games, VPNs, password and security-key tools.

**Rule for the rest:** if removing it can stop the PC, a device, security, updates or the person's own work, it's red.

## Settings

All under `HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` unless shown. Set each as a DWORD.

| What | Value | Off |
|---|---|---|
| Silent sponsored app installs | `SilentInstalledAppsEnabled` | 0 |
| Pre-installed sponsored apps | `PreInstalledAppsEnabled`, `PreInstalledAppsEverEnabled`, `OemPreInstalledAppsEnabled` | 0 |
| Tips and suggestions notifications | `SubscribedContent-338389Enabled`, `SoftLandingEnabled` | 0 |
| Lock screen tips and fun facts | `RotatingLockScreenOverlayEnabled`, `SubscribedContent-338387Enabled` | 0 |
| Start suggestions | `SubscribedContent-338388Enabled`, `SystemPaneSuggestionsEnabled` | 0 |
| Settings app suggestions | `SubscribedContent-338393Enabled`, `SubscribedContent-353694Enabled`, `SubscribedContent-353696Enabled` | 0 |
| Start recommendations for tips and apps | `HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` → `Start_IrisRecommendations` | 0 |
| Consumer features, for every account (admin) | `HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent` → `DisableWindowsConsumerFeatures` | 1 |
| Web results in Start search | `HKCU:\Software\Policies\Microsoft\Windows\Explorer` → `DisableSearchBoxSuggestions` = 1, and `HKCU:\Software\Microsoft\Windows\CurrentVersion\Search` → `BingSearchEnabled` = 0 | see left |
| Advertising ID | `HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo` → `Enabled` | 0 |
| Tailored experiences | `HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy` → `TailoredExperiencesWithDiagnosticDataEnabled` | 0 |

Also disable the tasks under `\SoftLanding\` in Task Scheduler: they deliver the tips.

Leave `ContentDeliveryAllowed` alone: turning it off also stops Windows Spotlight lock screen pictures.
