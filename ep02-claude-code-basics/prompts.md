# Ep 2 — Full Claude Code Tutorial for Non-Technical Beginners — prompts and commands
Numbered like the steps in the video. Copy, paste, press Enter.

## Step 1 — Install and sign in
1.1 Install command (PowerShell) — copy it from the official page so it is always current: https://code.claude.com/docs/en/setup
    Windows PowerShell (checked 30 Nov 2026): `irm https://claude.ai/install.ps1 | iex`
    Mac/Linux: `curl -fsSL https://claude.ai/install.sh | bash`
    It shows no progress while downloading. Then open a NEW window and type `claude --version` to check.
    You need a paid Claude plan (Pro, Max) or a Console account; the free plan doesn't include Claude Code.
1.2 `claude`

## Step 2 — Your project folder
2.1 `mkdir $HOME\Documents\gift-tracker; cd $HOME\Documents\gift-tracker`
    Mac: `mkdir -p ~/Documents/gift-tracker && cd ~/Documents/gift-tracker`
2.2 Download gift-ideas.txt from this folder of the repo, then copy it in:
    Windows: `Copy-Item $HOME\Downloads\gift-ideas.txt .`
    Mac: `cp ~/Downloads/gift-ideas.txt .`
2.3 Type `claude`

## Step 3 — First message and the @ sign
3.0 `what is in this folder?`
3.1 `@gift-ideas.txt who is on this list, and what's the rough total?`

## Step 5 — Plan mode (press Shift+Tab, one press at a time, until the line under the box says plan mode on)
5.1
```
Turn @gift-ideas.txt into a tidy holiday gift list.
Make two files in this folder:
1. gift-list.html - a simple page I can open in my browser. One row per gift: person, gift, price, bought (yes/no). Show the total spent, and the money left from a 300 dollar budget, at the top. Large, easy-to-read text.
2. gifts.csv - the same rows, so I can open it in Excel.
If a price in my note is unclear, use your best guess and mark it with a question mark.
Don't use the internet and don't install anything.
```

## Step 6 — If a number is wrong
6.1 `Mom's scarf is 25 dollars, not 52. Fix it in both files.`   (change it to your own example)

## Step 7 — Change it by talking
7.1 `Add a "Bought" tick column I can see at a glance, and sort the list by person. Update both files.`

**Tip, not part of the prompt:** to undo, with the message box EMPTY, press Escape twice (or type `/rewind`) → pick the message before the change → "Restore code and conversation".

## Step 8 — Memory
8.0 `/init`
8.1 `Add this rule to CLAUDE.md: the gift budget is 300 dollars. Always show the money left whenever you change the list.`
8.2 Next day (new conversation, reads CLAUDE.md): `cd $HOME\Documents\gift-tracker; claude "what's left to buy?"`
    Mac: `cd ~/Documents/gift-tracker && claude "what's left to buy?"`
8.3 To continue yesterday's conversation instead: `claude --continue` (inside the same folder)
Fresh conversation for a new task: `/clear`
