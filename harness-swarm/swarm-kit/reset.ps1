# Puts the project back to the start (no site, no review, no logs).
Remove-Item -Recurse -Force site, REVIEW.md, logs\* -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force logs | Out-Null
"Reset done"
