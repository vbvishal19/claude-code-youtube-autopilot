# Episode 1: FAQ and troubleshooting

Companion to the video **"I Built a YouTube Upload Bot With Claude Code (Full Automation, No Coding)"**: https://youtu.be/B4s0DY1giag

Find your step below. Each step lists what you should see when it worked, then the errors people hit and the fix. Step numbers match the video and [prompts.md](prompts.md).

Still stuck? Comment on the video with the step number and the exact error text (for example "Stuck at step 3: Error 403 access_denied"). We answer every one and add new fixes here.

> **Never paste client_secret.json, token.json or any key into a comment, a chat, an issue or a screenshot.** If you did, delete that client in Google Cloud (Clients > your client > Delete) and make a new one.

## Quick fixes for the top 5 errors

| You see | Step | Fix |
|---|---|---|
| `claude` is not recognized | 1 | Close PowerShell, open a new window, type `claude` again |
| Error 403: access_denied / "has not completed the Google verification process" | 3, 5 | Add your channel's exact Gmail under Audience > Test users |
| Error 400: redirect_uri_mismatch | 3, 5 | Your key is a Web application. Make a new client as **Desktop app** |
| client_secret.json not found | 5 | File is in the wrong folder or named `client_secret.json.json` (see Step 3) |
| Thumbnail failed, video uploaded | 6 | Verify your phone at https://www.youtube.com/verify, then run 6.1 again |

## Step 1: Install Claude Code

**You should see:** after typing `claude` in a new PowerShell window, your browser opens to sign in, then PowerShell shows the Claude prompt.

- **"claude is not recognized".** The window you installed in doesn't know about the new program yet. Close every PowerShell window, open a new one, type `claude`. Still failing? Run the install command again from https://code.claude.com/docs/en/setup
- **Claude Code says your plan doesn't include it.** It needs a paid Claude plan (Pro or Max) or an Anthropic Console account. The free plan doesn't include it.
- **The browser didn't open.** PowerShell prints a sign-in link. Copy it into your browser, sign in, go back to PowerShell.
- **Something else odd.** Run `claude doctor` and paste the result (it contains no keys) into your comment.

## Step 2: Folder and safety rules

**You should see:** a `youtube-robot` folder, Claude started inside it, and a `CLAUDE.md` file there after you paste prompt 2.2.

- **Claude asks whether you trust this folder.** Choose yes.
- **No CLAUDE.md appeared.** You probably answered no when Claude asked to create it. Paste prompt 2.2 again and choose yes.
- **Claude started in the wrong folder.** Type `/exit`, then `cd youtube-robot`, then `claude`. Everything after this step happens in that folder.

## Step 3: Google Cloud key

The longest step. Go slowly.

**You should see:** your new project selected, YouTube Data API v3 Enabled, your Gmail under Test users, the scope ending in `auth/youtube` saved, and `client_secret.json` inside `youtube-robot`.

- **Wrong Google account.** Use the account that owns your channel. For a Brand Account channel, use the Gmail that owns or manages it.
- **Settings went into the wrong project.** Check the project picker at the top before each click.
- **Can't find "Google Auth Platform".** It's the page Google used to call "OAuth consent screen". Search either name.
- **The `auth/youtube` scope isn't in the list.** YouTube Data API v3 isn't enabled in this project yet. Enable it, reload Data access, then Add or remove scopes again.
- **Forgot the test user.** Audience > Test users > Add users > the exact Gmail that owns the channel > Save.
- **Chose Web application.** Make a new client with Application type **Desktop app**. Delete the web one.
- **File became `client_secret.json.json`.** Windows hides extensions. In File Explorer: View > Show > File name extensions, then rename to exactly `client_secret.json`.

## Step 4: The prompt that builds the robot

**You should see:** Claude reads CLAUDE.md, shows a plan, asks before creating files or running commands, installs what it needs, and prints the commands to run the robot.

- **Python missing, or `python` opens the Microsoft Store.** Ask Claude: "Install Python 3.12 for me and tell me when to restart PowerShell." Then open a new PowerShell window, `cd youtube-robot`, start `claude` again.
- **An install step failed (red text, pip error).** Tell Claude: "Fix the error above and try again."
- **Your commands look different from the video.** Normal: Claude writes the robot fresh each time. Use the commands Claude printed. Compare with our [uploader.py](uploader.py) if you want.
- **Claude stopped halfway (usage limit or closed window).** Start `claude` in the same folder and type: "Continue building the upload robot from where you stopped. Check what files already exist first."

## Step 5: Dry run (nothing uploaded)

**You should see:** browser opens, you pick your channel's account, allow access, and PowerShell shows your channel name and "Nothing uploaded".

- **"Google hasn't verified this app".** Normal: you made this app. Click Advanced > Go to (your app name) > Allow.
- **Error 403: access_denied.** Your Gmail isn't a test user, or you signed in with another account. Fix the test user (Step 3) and run again.
- **Error 400: redirect_uri_mismatch.** Key made as Web application. Make a Desktop app client (Step 3), save as `client_secret.json`, run again.
- **client_secret.json not found.** Not in `youtube-robot`, or named `client_secret.json.json`, or PowerShell isn't in that folder.
- **`.venv` command not found.** Claude didn't make a .venv on your PC. Use `python uploader.py --dry-run` (or `py uploader.py --dry-run`).
- **Connected to the wrong channel.** Delete `token.json`, run the dry run again and pick the right channel on the account screen.
- **"localhost refused to connect", or nothing after Allow.** Keep PowerShell open while you sign in. Run the dry run again and finish within a couple of minutes.
- **"insufficient permissions" or a 403 about scopes.** The `auth/youtube` scope wasn't saved. Add it (Step 3), delete `token.json`, run again.

## Step 6: Real upload

**You should see:** progress to 100%, "Thumbnail set.", a video ID and a Studio link. The video is Unlisted in Studio > Content.

- **"Video uploaded, but the thumbnail failed".** Custom thumbnails need a verified channel. Verify at https://www.youtube.com/verify, run 6.1 again, delete the copy without a thumbnail.
- **"Video not found".** Names in the command must match your files exactly, extension included. Put `test.mp4` and `thumb.jpg` in `youtube-robot` or change the names in 6.1.
- **quotaExceeded or uploadLimitExceeded.** Google gives each project a daily allowance, and YouTube limits uploads per channel per day. Try again tomorrow. Usage: Cloud Console > APIs and Services > Quotas.
- **Stuck on "Processing".** Normal for a few minutes. The robot's job ends at 100%.
- **Studio shows the video as Private (locked).** Comment with the step number and Studio's exact message.
- **Scheduling (6.2).** The time is UTC and must be in the future. It uploads as private; YouTube makes it public at that time.
- **Clean up.** Studio > Content, tick the test videos, More actions > Delete forever.

## Later

- **A week later the robot asks you to sign in again.** While your Google app is in Testing mode, Google expires the sign-in after 7 days. Sign in again; nothing is broken.
- **More than one channel.** Pick the right channel at the account screen each time. Ask Claude to keep one token file per channel.
- **Does Claude need to stay open?** No. Once built, the robot is a small program in your folder. Run it with the command Claude printed.
- **Cost.** The Google Cloud project is free (no card, no billing). Claude Code needs your paid Claude plan or Console account while it builds or changes the robot.
- **Safety.** It runs only on your PC, uses a key you created, and keeps uploads unlisted unless you pass `--public`. Keep `client_secret.json` and `token.json` private (they are in `.gitignore`).

Tested on Windows 11, Claude Code 2.1.331, Python 3.12, 24 Nov 2026.
