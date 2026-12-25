# Prints PASS/FAIL lines for the trip planner job. Run from the project folder.
$ErrorActionPreference = 'Stop'
$trip = Get-Content data\trip.json -Raw | ConvertFrom-Json
$start = [datetime]$trip.start; $end = [datetime]$trip.end
$in  = $trip.activities | Where-Object { [datetime]$_.date -ge $start -and [datetime]$_.date -le $end }
$out = $trip.activities | Where-Object { [datetime]$_.date -lt $start -or  [datetime]$_.date -gt $end }
$total = ($in | Measure-Object cost -Sum).Sum
$over  = $total - $trip.budget
$fail = 0
function Check($name, $ok) { if ($ok) { "PASS $name" } else { "FAIL $name"; $script:fail++ } }

$idx = if (Test-Path site\index.html) { Get-Content site\index.html -Raw } else { '' }
Check 'index.html exists' ($idx.Length -gt 0)
Check 'every in-range activity listed' (@($in | Where-Object { $idx -notmatch [regex]::Escape($_.name) }).Count -eq 0)
Check 'trip total shown' ($idx -match ('\$?\s?' + $total + '(\.00)?\b'))
Check 'over budget stated with correct amount' ($idx -match 'OVER BUDGET' -and $idx -match ([string]$over))
$na = if ($idx -match '(?is)Needs attention(.*)$') { $Matches[1] } else { '' }
Check 'out-of-range activity under Needs attention' (@($out | Where-Object { $na -notmatch [regex]::Escape($_.name) }).Count -eq 0)
$before = if ($idx -match '(?is)^(.*)Needs attention') { $Matches[1] } else { $idx }
Check 'out-of-range activity not in a day section' (@($out | Where-Object { $before -match [regex]::Escape($_.name) }).Count -eq 0)

$pk = if (Test-Path site\packing.html) { Get-Content site\packing.html -Raw } else { '' }
Check 'packing.html has 20+ tick boxes' (([regex]::Matches($pk, 'type=["'']?checkbox')).Count -ge 20)
Check 'packing.html names all four family members' (@($trip.family | Where-Object { $pk -notmatch $_.name }).Count -eq 0)

$rv = if (Test-Path REVIEW.md) { Get-Content REVIEW.md -Raw } else { '' }
Check 'REVIEW.md has a verdict line' ($rv -match '(?m)^Verdict: (PASS|FAIL)')
Check 'REVIEW.md has 3+ findings' (([regex]::Matches($rv, '(?m)^\s*[-*] ')).Count -ge 3)

if ($fail -eq 0) { "ALL PASS" } else { "$fail FAIL" ; exit 1 }
