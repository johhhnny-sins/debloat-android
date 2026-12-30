# Debloat Android: Remove Bloatware with ADB, No Root, Reversible

![Two hands holding a phone: ads and trackers off, calls on](images/banner.png)

**English** · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Remove bloatware from your Android phone from a Windows PC: preinstalled apps, lock screen ads, trackers and part of the telemetry. It uses ADB, needs **no root**, **deletes nothing**, and has a one-click undo.

**Phones used:**

- **OPPO Reno 13** (Android 16, ColorOS 16)
- **Samsung Galaxy S22 Ultra** (Android 16, One UI)

It also starts on other **Galaxy S** models, **realme**, **OnePlus** and other Android phones. It only offers apps it finds on the phone.

**[Download ZIP](../../archive/refs/heads/main.zip)** · **[Instructions for AI agents](AGENTS.md)**

<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" width="266"></a>

**Why this one**

- **Nothing to set up on the PC**: it downloads ADB from Google by itself
- **Your app data stays**: apps are disabled, not deleted
- **Preview and undo with a double-click**: undo also covers settings such as DNS, animations and the lock screen

![Demo: Debloat Android](images/demo.gif)

## What has been tested

| Phone | Status |
|---|---|
| OPPO Reno 13, Android 16, ColorOS 16 | The same changes were applied by hand over ADB. The script itself was run on it in simulation mode only. |
| Samsung Galaxy S22 Ultra (SM-S908B), Android 16 | The script disabled 18 apps and the phone refused none. Settings and undo were not run on it. |
| Simulated phone | Full run and full undo |
| Other Samsung Galaxy S models | Not tested. Apps differ by model and region. |
| Other OPPO, realme, OnePlus | Not tested |
| Other Android phones (Xiaomi, Pixel and so on) | Not tested. The app list targets OPPO and Samsung, so expect fewer apps to be offered. |

## What it does

| Step | Change |
|---|---|
| Recommended apps, one question | Lock screen magazine, OPPO and Samsung statistics and diagnostics, hidden Facebook and Amazon services, OPPO Store, karaoke |
| Optional apps, one question each | OPPO: browser, search, music, kids space. Samsung: Bixby, AR Emoji, Samsung Free, Gaming Hub, Customization Service. Also Link to Windows, OneDrive, Google Meet, Files by Google, CapCut and others |
| AdGuard private DNS | Blocks many ads and trackers in apps and on websites, but not the ads in YouTube or Facebook |
| Animations | Twice as fast |
| Lock screen | Hides notification content until you unlock |
| Left page (OPPO, realme, OnePlus) | Removes the page left of the home screen |

The full app list is in [`apps.txt`](apps.txt). Delete a line to skip that app.

## Prerequisites and dependencies

| What | Needed? | How you get it |
|---|---|---|
| Windows 10 or 11 | Yes | |
| Windows PowerShell 5.1 | Yes | Included in Windows |
| ADB (Android SDK Platform-Tools) | Yes | Downloaded from Google on first run into `platform-tools` |
| Android phone with USB debugging on | Yes | See [Quick start](#quick-start) |
| USB data cable | Yes | A charge-only cable does not work |
| Internet connection | First run | For the ADB download |
| [scrcpy](https://github.com/Genymobile/scrcpy) | Optional | `PC-Extras.bat`, or `winget install --id Genymobile.scrcpy -e` |
| [LocalSend](https://localsend.org) | Optional | `PC-Extras.bat`, or `winget install --id LocalSend.LocalSend -e` |

You do not need Python, Node.js, Java or root. On macOS or Linux, use the [manual commands](#manual-adb-commands).

## Quick start

![Four steps: connect the phone, simulate, start, undo](images/steps.png)

**Prepare the phone** (menu names vary by model)

1. Back up your important photos.
2. Settings → About device → Version → tap **Build number** 7 times. On Samsung: Settings → About phone → Software information → **Build number**.
3. Settings → System & updates → **Developer options** → turn on **USB debugging**. On Samsung, Developer options is at the bottom of Settings. If USB debugging is greyed out, turn off Auto Blocker in Security and privacy, then turn it back on when you finish.
4. Connect the phone, unlock it and tap **Allow**.

**Run the script**

1. Extract the whole ZIP. Do not run it from inside the archive.
2. Open **Simulate.bat** to see what could be disabled. It changes nothing.
3. Open **Start.bat** and answer `y` or `n`. Answer `n` for any app you use.
4. Restart the phone. Check calls, internet and your banking app.
5. Turn off **USB debugging**.

If Windows warns about a downloaded file, you can read `debloat.ps1` in Notepad first, then choose More info → Run anyway.

Example output of `Simulate.bat`, shortened, from a simulated OPPO phone:

![Simulate.bat listing recommended and optional apps that can be disabled](images/simulation.png)

## Undo

Connect the phone and open **Undo.bat**. Apps disabled by the script are enabled again, and settings return to their previous values.

Keep the `saved-….json` file, because it stores what was changed on your phone.

## Command line

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations
powershell -ExecutionPolicy Bypass -File .\debloat.ps1 -Undo
```

- `-Apps`: `recommended`, package names from `apps.txt`, or both
- `-Settings`: `dns`, `animations`, `lockscreen`, `leftpage`

With `-Apps` or `-Settings`, the script asks no questions and changes only what you list.

## Use it with Claude Code, Codex or another AI CLI

[`AGENTS.md`](AGENTS.md) tells the agent how to run the script safely. Codex reads it automatically, and Claude Code loads it through `CLAUDE.md`. In Gemini CLI or any other tool, ask it to read `AGENTS.md` first.

```
git clone https://github.com/johhhnny-sins/debloat-android
cd debloat-android
```

Start `claude`, `codex` or your own tool in that folder, then paste:

> Read AGENTS.md. My Android phone is connected over USB. Run the simulation, explain what each app does, and ask me before you change anything.

## Manual ADB commands

These work on Windows, macOS and Linux with `adb` installed:

```
adb devices
adb shell pm list packages
adb shell pm disable-user --user 0 com.heytap.pictorial
adb shell pm enable --user 0 com.heytap.pictorial

adb shell settings get global private_dns_mode
adb shell settings put global private_dns_specifier dns.adguard-dns.com
adb shell settings put global private_dns_mode hostname
adb shell settings put global window_animation_scale 0.5
```

`disable-user` turns an app off and `enable` turns it back on. Write down the old value of a setting (`settings get`) before you change it.

## How it compares

| Tool | Download for Windows | Runs on |
|---|---|---|
| **Debloat Android** | **1.2 MB** | PC, over ADB |
| [UAD-ng 1.3.1](https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation) | 20 MB | PC, over ADB |
| [Canta 4.3.1](https://github.com/samolego/Canta) | 5.9 MB (APK) | Phone, with Shizuku, or a Chromium browser on the PC |

Checked on 30 December 2026. ADB from Google is a separate download for the first two; this tool fetches it for you. UAD-ng and Canta cover more apps and brands.

This tool has 47 apps in its list; UAD-ng has more than 5,400.

## FAQ

**Do I need root or an unlocked bootloader?** No.

**Does it uninstall apps?** No. It disables them for the current user, and their data stays on the phone.

**It says "found: 0".** Try another cable or USB port, unlock the phone, set the USB mode to file transfer and check USB debugging.

**A hotel or office Wi-Fi stopped working.** Set Private DNS to Automatic in the connection settings.

**"Refused by the phone"?** The system protects some apps, such as App Market on the OPPO Reno 13. The script continues with the rest.

**Apps came back after a system update.** Run `Start.bat` again.

**Can it change app permissions?** No. ColorOS blocked that over ADB on the OPPO Reno 13, so the script does not try. In Settings → Apps, consider removing location and contacts from social apps, and turning off "Install unknown apps" for Chrome.

## More free tools

- [SD Archive](https://github.com/johhhnny-sins/sd-archive): Copy SD cards to two drives and verify every file
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure): Batch exposure and white balance in Lightroom Classic, learned from your own edits
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup): Find the RAW photos you never exported and move them aside
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker): Make delivered JPG photos about three times smaller, with undo
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup): Copy photos from an Android phone to a PC over USB, verified
- [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv): Free up memory on a rooted LG webOS TV
- [Remap LG Remote](https://github.com/johhhnny-sins/remap-lg-remote): Make any button of an LG Magic Remote work as another one, on a rooted webOS TV
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator): Turn foreign radio into text on your PC, with an MCP server for Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup): Keep the history of your WordPress pages and posts in Git

## Contributing

Open an [issue](../../issues) with your phone model, Android and ColorOS or One UI versions, what worked, what was refused and what broke. To add an app, send a pull request with one line in `apps.txt` and the phone you tested it on.

Do not post your `saved-….json` file: its name contains your phone's serial number.

Questions or ideas? Ask in [Discussions](../../discussions).

## License

[PolyForm Noncommercial 1.0.0](LICENSE). Free for noncommercial use. For commercial use, ask first in an [issue](../../issues). Independent project, not affiliated with OPPO, Samsung, Google or AdGuard. ADB is not included; it is downloaded from Google under its own license. Use at your own risk.

The banner uses two photos from Pixabay ([main photo](https://pixabay.com/photos/smartphone-phone-typing-key-in-431231/), [thumbs-up](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), which stay under the [Pixabay Content License](https://pixabay.com/service/license-summary/).
