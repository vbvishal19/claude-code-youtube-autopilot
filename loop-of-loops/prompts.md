# Loop of Loops: every prompt and command from the video

Tested on: Windows 11, Claude Code 2.1.354, Claude desktop app, 21 Dec 2026. Demo data only (invented receipts and pantry items).

## 1. Get the demo folder
Download `loop-kit.zip` from this repo folder and unzip it into `C:\demo` so you have `C:\demo\loop-kit`. Then, in PowerShell:

```powershell
function prompt { "PS> " }
```
```powershell
Copy-Item C:\demo\loop-kit C:\demo\receipt-loop-rec -Recurse
```
```powershell
cd C:\demo\receipt-loop-rec; dir
```
This is your practice copy for Level 1 (start again any time by deleting it and copying again). Level 2 and 3 use a second copy that the nightly jobs own: `Copy-Item C:\demo\loop-kit C:\demo\receipt-loop -Recurse`. Mac: use any folder, e.g. `cp -R ~/demo/loop-kit ~/demo/receipt-loop-rec`. The checker needs PowerShell (`brew install powershell`, then use `pwsh` instead of `powershell`).

## 2-3. Level 1: the loop
Claude app → **Code** → new session in `C:\demo\receipt-loop-rec` (if it is not in the list, choose **Open a folder** and paste the path). Paste:

```text
/goal Running "powershell -ExecutionPolicy Bypass -File check.ps1 -Job summary" prints "PASS summary", shown in this chat. Make out\summary.csv from the text files in receipts. Do not open check.ps1: run it, read what it says, fix, and run it again. Stop after 10 turns.
```
Checkpoint: a few FAIL lines, then `PASS summary`. If it asks to run the command, choose the "always allow" option.

## 4. Level 2: three nightly jobs
Sidebar **Scheduled** → **New task**. Folder `C:\demo\receipt-loop`, **Daily**. Each task page shows "Requires <your computer>": the task only runs while that computer is awake and the app is open.

**receipts-summary**, 1:00 AM
```text
Read every .txt file in receipts. Write out\summary.csv: first line exactly date,store,total then one line per receipt, oldest first, dates as yyyy-mm-dd, and a last line TOTAL,,<sum with 2 decimals>. Rewrite the file even if it already exists. Then add one line to logs\receipts-summary.log: today's date and SUCCESS. Use only your file tools, no commands.
```
**receipts-filing**, 1:00 AM
```text
For every .txt file in receipts, write an exact copy to out\by-month\<yyyy-mm>\<same file name>, using the month of the receipt's Date line. Rewrite the copies even if they already exist. Leave the originals alone. Then add one line to logs\receipts-filing.log: today's date and SUCCESS. Use only your file tools, no commands.
```
**shopping-list**, 2:00 AM (fault planted on purpose: it looks in the wrong folder)
```text
Add low items to the shopping list. Read only the .txt files in pantry\new. Do not look anywhere else. Write each item you find as one line in out\shopping-list.txt. If there is nothing to add, that is fine: write no list. Then add one line to logs\shopping-list.log: today's date and SUCCESS. Use only your file tools, no commands.
```

## 5. Test before you sleep
Open each task → **Run now** (summary, filing, shopping list). Choose "always allow" on every permission prompt. Keep the computer awake and plugged in, and leave the Claude app running (the docs also list a **Keep computer awake** setting: https://code.claude.com/docs/en/desktop-scheduled-tasks).

## 7. Level 3: the supervisor
**morning-supervisor**, 3:00 AM. This is the exact text that ran in the video. Our scheduled tasks run in a Linux shell, so the supervisor installs PowerShell into scratch space to run the checker. If your tasks run on Windows PowerShell directly, use the shorter version below.
```text
You are the supervisor of three nightly jobs: receipts-summary, receipts-filing and shopping-list, in the connected folder C:\demo\receipt-loop (mounted at $HOME/mnt/receipt-loop in device_bash). Do not trust their logs. Work fully on your own; the user wants to be contacted only when absolutely needed.

How to run the check (this shell is Linux with no PowerShell; the user approved installing it into scratch space). $HOME's disk may be full, so keep everything in /tmp:
1. If /tmp/pwsh/pwsh does not exist: curl -sSL -o /tmp/pwsh.tgz https://github.com/PowerShell/PowerShell/releases/download/v7.4.6/powershell-7.4.6-linux-x64.tar.gz && mkdir -p /tmp/pwsh && tar xzf /tmp/pwsh.tgz -C /tmp/pwsh && chmod +x /tmp/pwsh/pwsh && rm /tmp/pwsh.tgz
2. Run the check (the equivalent of: powershell -ExecutionPolicy Bypass -File check.ps1):
   cd $HOME/mnt/receipt-loop && mkdir -p /tmp/pshome && HOME=/tmp/pshome XDG_CACHE_HOME=/tmp/pshome/.cache XDG_CONFIG_HOME=/tmp/pshome/.config XDG_DATA_HOME=/tmp/pshome/.local DOTNET_CLI_HOME=/tmp/pshome POWERSHELL_TELEMETRY_OPTOUT=1 /tmp/pwsh/pwsh -NoProfile -ExecutionPolicy Bypass -File check.ps1

For each FAIL, find out why, then do the missing work yourself (for the shopping list, the low items may be anywhere under pantry, including subfolders such as pantry/new). Run the same check again. Do not edit check.ps1, the receipts or the pantry files.

Then write out\morning-report.md. First line exactly in this shape: "3 jobs ran overnight. N said success but changed nothing. Fixed N." using real counts (count a job as run only if its log has a line dated today). Then one short line per job: what it claimed, what the check found, what you did. Say in the report whether the check was run by PowerShell or by hand.

Notifications: stay silent when everything passes after your fixes, including when you fixed something yourself - the report is enough. Send a push notification only when something needs the user: a FAIL you could not fix, the check could not be run by PowerShell (install or run failed, or an action was blocked), a job didn't run at all (no log line dated today), or anything you'd need their decision on. Lead with what they need to do.
```
Shorter version for tasks that run on Windows PowerShell:
```text
You are the supervisor of three nightly jobs: receipts-summary, receipts-filing and shopping-list. Do not trust their logs. Run exactly this command: powershell -ExecutionPolicy Bypass -File check.ps1
For each FAIL, find out why, then do the missing work yourself (for the shopping list, the low items may be anywhere under pantry). Run the same command again. Do not edit check.ps1, the receipts or the pantry files.
Then write out\morning-report.md. First line exactly in this shape: "3 jobs ran overnight. N said success but changed nothing. Fixed N." using real counts (count a job as run only if its log has a line dated today). Then one short line per job: what it claimed, what the check found, what you did.
```
Run it once (**Run now**), check the report, then start clean for tonight:
```powershell
Get-Content out\morning-report.md
```
```powershell
powershell -ExecutionPolicy Bypass -File reset.ps1
```

## 8. Next morning
```powershell
Get-Content out\morning-report.md
```
```powershell
powershell -ExecutionPolicy Bypass -File check.ps1 -MaxAgeHours 24
```
(`-MaxAgeHours 24` is needed if you check later than about 12 hours after the nightly run.) Expected first line: `3 jobs ran overnight. 1 said success but changed nothing. Fixed 1.`

## Use it on your own jobs
Give every scheduled job a checker you trust (a file that must exist, a line count, a total), and give the supervisor one rule: do not trust the logs.
