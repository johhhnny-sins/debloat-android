# Instructions for AI coding agents

This repo disables Android bloatware over ADB from a Windows PC. It was made for OPPO / ColorOS and Samsung Galaxy S. You are working on someone's real phone.

## Requirements

- Windows 10/11 with Windows PowerShell 5.1 (`powershell`, not `pwsh`)
- One phone connected, unlocked, with USB debugging allowed
- ADB: `debloat.ps1` downloads it from Google into `platform-tools/` on first run
- On macOS or Linux, use the manual commands in `README.md`

## Workflow

1. Run the simulation. It changes nothing on the phone:
   `powershell -NoProfile -ExecutionPolicy Bypass -File debloat.ps1 -Simulate`
2. Explain the listed apps in plain words, in the user's language. For each `ask` app, ask whether they use it.
3. Ask which settings they want: `dns`, `animations`, `lockscreen`, `leftpage` (`leftpage` is for OPPO, realme and OnePlus only).
4. After the user confirms, run it with only their choices:
   `powershell -NoProfile -ExecutionPolicy Bypass -File debloat.ps1 -Apps recommended,com.heytap.browser -Settings dns,animations`
5. Report what was disabled and what was refused. Ask the user to restart the phone and check calls, internet and their banking app.
6. Remind them to turn off USB debugging.

Do not run `debloat.ps1` without parameters: it waits for keyboard answers.

Undo: `powershell -NoProfile -ExecutionPolicy Bypass -File debloat.ps1 -Undo`

## Rules

- Never change the phone before the user confirms.
- Never use `pm uninstall`, `pm clear`, a factory reset, root or a bootloader unlock. Use `disable-user` only.
- Do not disable packages that are not in `apps.txt` unless the user asks and you have checked what they do. Leave the launcher, System UI, phone, messaging, keyboard, Google Play services and banking apps alone.
- Do not disable a browser, music, gallery or file app unless another one is installed.
- If the phone refuses a change, report it. Do not look for a bypass.
- Do not delete `saved-*.json`: undo needs it. Do not commit or share it: its name contains the phone's serial number.
- Do not read messages, photos, contacts or accounts on the phone.

## Editing this repo

- `apps.txt`: `mode|package|description`, where mode is `recommended` or `ask`. Use `ask` if anyone might use the app.
- Keep `debloat.ps1` ASCII-only and compatible with PowerShell 5.1.
- Every change made to the phone must be saved before or as it happens, so that `-Undo` can revert it.
- Test with `-Simulate` first.
- `images/demo.gif` is a 10 to 15 second recording of real output. Record it again when the output changes.
- “More free tools” lists the author’s other public tools. When a new one is published, add it here, in all 9 languages.
