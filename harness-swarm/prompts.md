# Harness swarm: every prompt and command from the video

Tested on: Windows 11, Claude desktop app (Code tab, Local), Codex 0.172.0, Gemini CLI 0.74.1, 24 Dec 2026. Demo data only (an invented family trip).

## 1. The job
Download `swarm-kit.zip` from this repo folder and unzip it into `C:\demo` so you have `C:\demo\swarm-kit`. Then, in PowerShell, make two copies:

```powershell
Copy-Item C:\demo\swarm-kit C:\demo\single-run -Recurse
Copy-Item C:\demo\swarm-kit C:\demo\swarm-run -Recurse
```
`BRIEF.md` is the job (an itinerary page, a packing list and a review). `check.ps1` is the referee: ten PASS/FAIL checks.

## 2. One agent on its own
Claude app, **Code**, **Local**, open `C:\demo\single-run`. Paste:

```
Read BRIEF.md and do the whole job yourself, one step after another: site\index.html, then site\packing.html, then REVIEW.md. When all three exist, run: powershell -ExecutionPolicy Bypass -File check.ps1 and fix anything that says FAIL.
```
When it finishes, type `/usage` and note the time and the estimated cost (an estimate, not a bill).

## 3. The swarm
Before you start, you need the Codex CLI (sign in with ChatGPT) and the Gemini CLI with a free Google AI Studio key stored as the user variable `GEMINI_API_KEY`. Open `C:\demo\swarm-run` in the Code tab (Local) and paste:

```
Read BRIEF.md. You are the lead of a small team of three AI tools. Do not do all of it yourself.
1. You write site\index.html yourself.
2. Hand site\packing.html to Codex by running this command in PowerShell (wait for it to finish):
   codex exec --sandbox workspace-write --skip-git-repo-check "Read data\trip.json. Write site\packing.html: a plain HTML packing checklist with tick boxes (input type=checkbox), grouped under each family member's name, at least 8 items each, suited to their age and the trip activities. Write only that file."
3. Once index.html exists, hand REVIEW.md to Gemini by running this command in PowerShell (wait for it to finish; if Google says the model is busy it retries by itself, so be patient):
   $env:GEMINI_CLI_TRUST_WORKSPACE='true'; gemini -m gemini-3.5-flash --approval-mode yolo -p "Review site\index.html against data\trip.json: wrong dates, wrong totals, missing activities, anything misleading. Write REVIEW.md. First line must be 'Verdict: PASS' or 'Verdict: FAIL', then a bullet list of findings. Write only REVIEW.md."
   Start the Codex and Gemini commands together if you can (Gemini only needs index.html). If REVIEW.md exists and starts with a Verdict line but the Gemini command is still running 30 seconds later, stop that Gemini process and carry on.
4. Then run: powershell -ExecutionPolicy Bypass -File check.ps1 and fix anything that says FAIL. If the Gemini verdict is FAIL, fix index.html and say what changed.
```
Choose "always allow" when Claude asks about running Codex and Gemini, or the team waits. Then type `/usage`.

## 4. Compare
In each folder run:
```powershell
powershell -ExecutionPolicy Bypass -File check.ps1
```
Open `site\index.html` and `site\packing.html` in both folders and read `REVIEW.md`.

## 5-6. Was it worth it? When to use what
In this test the swarm tied with one agent on quality, and took longer and cost more. Its one real win was a different AI checking the work, because no tool should grade its own. Use a swarm when the pieces are big and independent, or when you want a second opinion from a different AI. Use one agent for small jobs.

Not a bill, and not a benchmark: one small job, run once each.
