# Troubleshooting

**A job did not run at all.** The computer was asleep or the Claude app was closed. Scheduled tasks only run while the computer is awake and the app is open; a missed run is skipped. Wake the computer, open the app, and run the task once by hand (Scheduled, open the task, Run now).

**A job stalled.** It hit a permission prompt in the middle of the night and nobody was there. Run it once by hand and choose "always allow" for each prompt.

**The supervisor says it cannot find the report.** It has not finished a run yet. Wait a few minutes, then read `out\morning-report.md` again.

**The checker says FAIL for a job that logged SUCCESS.** That is the point of the supervisor: the log is the job's own word, the checker looks at the files. Read the FAIL message, then see what the job actually produced.

**The check says a file is too old.** The checker only accepts files from the last 12 hours. Run it with `-MaxAgeHours 24` (or more).

**"Cannot remove item ... because it is being used by another process" when deleting the practice folder.** A terminal or the Claude session still has it open. Close them (or restart) and delete again. Never delete `receipt-loop`, the nightly jobs use it.

**Mac.** The checker needs PowerShell (`brew install powershell`, then use `pwsh` instead of `powershell`).
