# Ep 1 — Build a YouTube Upload Robot with Claude Code (No Coding)
Every prompt and command from the video, numbered like the steps on screen.
No fluff. Every click shown. Tested before you watch.

## Step 1 — Install Claude Code
1.1 Open PowerShell (Start → type "PowerShell" → Enter) and paste the official Windows install command from
https://code.claude.com/docs/en/setup
At the time of recording it was:
```powershell
irm https://claude.ai/install.ps1 | iex
```
1.2 Close PowerShell, open a new one, then:
```powershell
claude
```
Sign in in the browser window that opens, then come back.

## Step 2 — Folder + safety rules
2.1 Leave Claude (`/exit`), then:
```powershell
mkdir youtube-robot
cd youtube-robot
claude
```
2.2 Paste this into Claude:
```text
Create a CLAUDE.md file in this folder with the rules for a YouTube upload robot:
1. Write everything in Python 3.10+ using Google's official google-api-python-client library.
2. Every upload is "unlisted" by default. Never make a video public unless I pass --public myself.
3. Never print, copy or commit client_secret.json or token.json. Put both in .gitignore.
4. Log every upload (time, file, video ID, privacy) to upload_log.txt.
5. Only work inside this folder.
6. Explain each step in plain words. I'm not a programmer.
```

## Step 3 — Google Cloud key (done in the browser, no prompt)
3.1 https://console.cloud.google.com → project picker → **New project** (any name) → Create. Check the picker shows it.
3.2 Search **YouTube Data API v3** → **Enable**.
3.3 Search **Google Auth Platform** → **Get started**: app name (e.g. My Upload Robot), support email → Next → Audience **External** → contact email → tick the agreement → **Create**.
3.4 **Audience** → Test users → **Add users** → the Gmail that owns your channel → Save.
3.5 **Data access** → **Add or remove scopes** → tick `.../auth/youtube` ("Manage your YouTube account") → Update → **Save**.
3.6 **Clients** → **Create client** → Application type **Desktop app** (not Web) → Create → **Download JSON**.
3.7 Rename the file to `client_secret.json` and move it into `youtube-robot`. Never share it or put it on GitHub.

## Step 4 — The prompt that builds the robot
```text
Build a YouTube upload robot in this folder, following CLAUDE.md.

1. Create uploader.py. It signs in with client_secret.json (Desktop app OAuth, opens my browser),
   requests the scope https://www.googleapis.com/auth/youtube, and saves the sign-in to token.json.
2. Options:
   --file      video file to upload
   --title     video title
   --description  (optional)
   --tags      comma-separated (optional)
   --thumbnail image file (optional)
   --playlist-id  add the video to this playlist (optional)
   --schedule  publish time, like 2026-12-01T15:00:00Z (optional; uploads as private with publishAt)
   --public    make it public now (optional; default is unlisted)
   --dry-run   sign in, print my channel name and ID, upload nothing
3. Upload in chunks and show the progress in percent.
4. After uploading, print the video ID and the Studio link.
5. Create requirements.txt and .gitignore, install the requirements, and tell me the exact commands to run.
```

## Step 5 — Dry run
Use the exact command Claude printed at the end of step 4. In our test Claude made a small Python environment (.venv), so it was:
```powershell
.\.venv\Scripts\python.exe uploader.py --dry-run
```
If Claude didn't make a .venv, it is `python uploader.py --dry-run` (or `py uploader.py --dry-run`).

## Step 6 — Real upload
6.1 Unlisted upload with a thumbnail (put test.mp4 and thumb.jpg in the folder first):
```powershell
.\.venv\Scripts\python.exe uploader.py --file test.mp4 --title "Upload robot test" --description "Uploaded by my robot" --tags "test,robot" --thumbnail thumb.jpg
```
If you see "doesn't have permissions to upload and set custom video thumbnails": verify your channel by phone at https://www.youtube.com/verify, then run 6.1 again and delete the copy without a thumbnail.

6.2 Bonus — schedule a video (it uploads as private and YouTube makes it public at that time; the time is UTC, pick one tomorrow):
```powershell
.\.venv\Scripts\python.exe uploader.py --file test.mp4 --title "Scheduled robot test" --schedule 2026-12-01T15:00:00Z
```
Delete your test videos in YouTube Studio afterwards (Content → tick → More actions → Delete forever).

## If you get stuck
Comment the step number under the video ("Stuck at step 3"). We answer and pin fixes.
