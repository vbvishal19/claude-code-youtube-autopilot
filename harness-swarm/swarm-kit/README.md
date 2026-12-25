# swarm-kit (demo)

Purpose: one small job (a family trip planner page) that can be built by one agent or by a swarm, so the two runs can be compared.

Files
- BRIEF.md: the job, identical for both runs
- data\trip.json: trip data with two planted faults (an activity dated after the trip, a total over budget)
- check.ps1: prints PASS/FAIL lines; run it from the project folder
- reset.ps1: removes site\, REVIEW.md and logs
- PROMPT-SINGLE.txt / PROMPT-SWARM.txt: the two prompts pasted into Claude Code

Use: copy this folder to a new name (C:\demo\single-run or C:\demo\swarm-run), open that copy in Claude Code in the Code tab (Local), paste a prompt.
Design: the check is objective so "who finished and was it right" is not opinion. Swarm split: Claude writes index.html, Codex writes packing.html, Gemini reviews. Gemini needs its own API key (GEMINI_API_KEY user variable).
Extend: add activities to trip.json and matching checks to check.ps1.

