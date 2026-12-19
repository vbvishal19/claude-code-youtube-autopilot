# Build and Launch Your First Website with Claude Code (No Coding) — prompts

Every prompt and command from the video, by step number. Copy, paste, change the details to your own.
Tested on Windows 11 with Claude Code 2.1.334, 6 Dec 2026. Mac lines are marked.

## Step 1 — A folder for your site
**1.1 (PowerShell, Windows)**
```
mkdir $HOME\Documents\holiday-site; cd $HOME\Documents\holiday-site
```
**1.1 (Terminal, Mac)**
```
mkdir -p ~/Documents/holiday-site && cd ~/Documents/holiday-site
```
Then type `claude` and press Enter.

## Step 2 — Describe the page in one prompt
**2.1** Change the details in the middle to your own event.
```
Make a one-page website for our family holiday get-together.

Details:
- Name: The Rivera Family Holiday Get-Together
- Date: Saturday 19 December 2026, 4 PM to 9 PM (Eastern Time)
- Where: Grandma's house. Do not show an address; say "Address by text".
- Schedule: 4 PM hot cocoa and hellos, 5:30 PM potluck dinner, 7 PM gift swap ($20 limit), 8 PM carols
- What to bring: one dish to share, one wrapped gift for the swap, a warm sweater
- Message at the top: "Can't wait to see everyone!"

Rules:
- One file called index.html, with the styles inside it. No other files.
- A countdown to the start time.
- Looks good on a phone first, then on a computer.
- Warm holiday colours, big easy-to-read text.
- Nothing private: no address, phone numbers, emails or last names other than the family name above. No forms that collect information.
```

## Step 3 — Build it
If Claude asks to create index.html, choose yes.
If Claude made more than one file: `put everything in one index.html file`

## Step 4 — Open it and check it
**4.1** Open the page in your browser (type it in Claude Code; the `!` runs it as a command):
```
!start index.html
```
Mac: `!open index.html`

**4.2** Let Claude check its own work:
```
Check index.html against the details I gave you: dates, times, time zone, spelling, and the countdown target. Then check it works on a narrow phone screen. Fix anything wrong and tell me what you changed.
```

## Step 5 — Change it by talking
**5.1**
```
Make it more festive, and add gentle falling snow with a button to turn it off.
```
Then refresh the browser (F5, or Cmd+R on a Mac).

## Step 6 — Your free GitHub space
1. Go to https://github.com and sign in (or Sign up, free).
2. Click **+** (top right) → **New repository**.
3. Repository name: `YOUR-USERNAME.github.io` (your exact GitHub username).
4. Visibility: choose **Public** (free accounts need a public repository for a site).
5. Turn **Add README** on → **Create repository**.

## Step 7 — Upload your page
**Add file** → **Upload files** → **choose your files** → Documents\holiday-site\index.html → **Commit changes**.

## Step 8 — Switch on your website
**Settings** → **Pages** → Build and deployment: check Source says **Deploy from a branch** and Branch says **main**, **/(root)**. If Branch says None, pick **main** and click **Save**. (GitHub usually switches this on by itself for a YOUR-USERNAME.github.io repository.)
Wait 1–10 minutes, refresh, click **Visit site**. Your address: `https://YOUR-USERNAME.github.io`

To change the site later: ask Claude, then upload index.html again (it replaces the old one) and commit.

Official docs: https://docs.github.com/en/pages/quickstart
