# Loop of loops (Claude Code, no coding)

Companion repo folder for the video "I Built a Loop That Checks My Other Loops With Claude Code (No Coding)".

- `prompts.md`: every prompt and command from the video, in order
- `loop-kit/`: the demo folder (invented receipts and a pantry list, plus `check.ps1`, the referee)
- `TROUBLESHOOTING.md`: the errors you are most likely to hit

## The idea in three levels
1. **LOOP**: `/goal` runs a check, reads the result, fixes, and repeats until the check passes.
2. **SCHEDULE**: the same work as a scheduled task that runs every night.
3. **SUPERVISE**: one more task that does not trust the logs, runs the same checker on every job, fixes what failed and writes a morning report.

## Quick start (Windows)
```powershell
Copy-Item loop-kit C:\demo\receipt-loop-rec -Recurse
cd C:\demo\receipt-loop-rec
powershell -ExecutionPolicy Bypass -File check.ps1 -Job summary
```
Then open the Claude app, Code, start a session in that folder and paste the goal prompt from `prompts.md`.

All data is invented demo data. The checker is a script on purpose: no job grades its own work.
