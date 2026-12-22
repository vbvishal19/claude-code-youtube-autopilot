# Clears everything the jobs produced, so the next run starts from nothing.
Set-Location $PSScriptRoot
foreach ($d in 'out', 'logs') { if (Test-Path $d) { Remove-Item $d -Recurse -Force } }
'Reset done. out and logs are empty.'
