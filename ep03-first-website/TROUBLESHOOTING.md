# Troubleshooting: Build and Launch Your First Website with Claude Code

Find your step, then the message you see. Still stuck? Comment the step number and the exact message under the video.

## Step 1: A folder for your site
- **"claude is not recognized"**: close every PowerShell window, open a new one, and type `claude` again. Still not found? Redo the install from last week's video.
- **The path under the Claude logo doesn't end in `holiday-site`**: type `/exit`, run line 1.1 from prompts.md again, then `claude`.

## Step 3: Build it
- **Claude made more than one file**: type `put everything in one index.html file` and press Enter.
- **Claude asks before it creates a file**: choose Yes. (If your session is in auto mode it won't ask.)

## Step 4: Open it and check it
- **`!start index.html` does nothing**: make sure you typed the `!` first. On a Mac use `!open index.html`.
- **The countdown shows the wrong day**: tell Claude the exact date, time and time zone, for example `the party starts Saturday 19 December 2026 at 4 PM Eastern Time`.

## Step 5: Change it by talking
- **Nothing changed after F5**: you're looking at an old tab. Close it and run the start line from step 4 again.

## Step 6: Your free GitHub space
- **"The repository already exists"**: check the spelling of your username. You can only have one `YOUR-USERNAME.github.io` repository.
- **Visibility is Private by default**: pick Public. Free accounts need a public repository for a Pages site.

## Step 7: Upload your page
- **`index.html` ended up inside a folder**: delete it and upload the file itself, not the folder.

## Step 8: Switch on your website
- **Branch says None**: pick `main`, leave `/(root)`, click Save.
- **404 page**: wait two minutes and refresh. Still 404? The file must be called `index.html`, all small letters, at the top level of the repository.
- **The page shows your README instead**: the upload didn't finish. Upload `index.html` again and commit.
- **Your phone shows the old version**: pull down to refresh, or wait a few minutes.

Official docs: https://docs.github.com/en/pages/quickstart
