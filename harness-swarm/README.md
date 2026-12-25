# Harness swarm: one agent vs a team of three

Companion repo folder for the video "One AI vs a Team of Three: Is a Claude Code Swarm Worth It?".

- `prompts.md`: every prompt and command from the video, in order
- `swarm-kit/` and `swarm-kit.zip`: the demo folder (an invented family trip, plus `check.ps1`, the referee)
- `TROUBLESHOOTING.md`: the errors you are most likely to hit

## The idea
The same small job, done twice: once by one Claude Code agent, once by a swarm (Claude Code as lead, Codex writes the packing list, Gemini writes the review). A script checks both results, so the comparison is not opinion.

## Quick start (Windows)
```powershell
Copy-Item swarm-kit C:\demo\single-run -Recurse
cd C:\demo\single-run
powershell -ExecutionPolicy Bypass -File check.ps1
```
Then open the Claude app, Code, Local, start a session in that folder and paste the prompt from `prompts.md`.

All data is invented demo data. Times and costs in the video are estimates from the usage screen.
