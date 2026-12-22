# Receipt loop (demo data)

Invented receipts and pantry list for a demo of nightly Claude Code jobs.

- receipts/, pantry/ : inputs
- out/, logs/ : written by the jobs
- check.ps1 : PASS or FAIL for each job's promise (-Job summary|filing|shopping|all)
- reset.ps1 : deletes out/ and logs/

To add a job, add its Test- function to check.ps1 and a line for it in the supervisor task.
The check is a script so that no job grades its own work.
