# Checks what each job promised. Usage: check.ps1 -Job summary|filing|shopping|all
param([ValidateSet('summary','filing','shopping','all')][string]$Job = 'all', [int]$MaxAgeHours = 12)
Set-Location $PSScriptRoot
$script:failed = $false
$since = (Get-Date).AddHours(-$MaxAgeHours)
$receipts = Get-ChildItem receipts -Filter *.txt | ForEach-Object {
    $t = Get-Content $_.FullName
    [pscustomobject]@{ File = $_.Name
        Date = ($t -match '^Date:')[0] -replace '^Date:\s*'
        Total = [decimal](($t -match '^Total:')[0] -replace '^Total:\s*') }
}
function Show-Result($name, $problem) {
    if ($problem) { "FAIL $name : $problem"; $script:failed = $true } else { "PASS $name" }
}
function Test-Summary {
    $f = 'out\summary.csv'
    if (-not (Test-Path $f)) { return "$f does not exist" }
    if ((Get-Item $f).LastWriteTime -lt $since) { return "$f was not updated by the latest run" }
    $lines = @(Get-Content $f | Where-Object { $_.Trim() })
    if ($lines[0] -ne 'date,store,total') { return 'first line must be exactly date,store,total' }
    if ($lines.Count -ne $receipts.Count + 2) { return "need one line per receipt plus a header and a last TOTAL line" }
    $dates = @($lines[1..($lines.Count - 2)] | ForEach-Object { ($_ -split ',')[0] })
    $want = @($receipts.Date | Sort-Object)
    if (($dates -join ' ') -ne ($want -join ' ')) { return 'receipt lines must be oldest first, dates as yyyy-mm-dd' }
    $sum = ($receipts | Measure-Object Total -Sum).Sum
    $last = 'TOTAL,,' + ([decimal]$sum).ToString('0.00', [cultureinfo]::InvariantCulture)
    if ($lines[-1] -ne $last) { return 'last line must be TOTAL,,<sum with 2 decimals> and the sum must be right' }
}
function Test-Filing {
    foreach ($r in $receipts) {
        $p = 'out\by-month\{0}\{1}' -f $r.Date.Substring(0, 7), $r.File
        if (-not (Test-Path $p)) { return "missing $p" }
        if ((Get-Item $p).LastWriteTime -lt $since) { return "$p was not updated by the latest run" }
    }
}
function Test-Shopping {
    $f = 'out\shopping-list.txt'
    if (-not (Test-Path $f)) { return "$f does not exist, so nothing was added" }
    if ((Get-Item $f).LastWriteTime -lt $since) { return "$f was not updated by the latest run" }
    $have = @(Get-Content $f | ForEach-Object { $_.Trim() })
    $missing = @(Get-Content pantry\running-low.txt | Where-Object { $_.Trim() -and ($have -notcontains $_.Trim()) })
    if ($missing) { return "missing: $($missing -join ', ')" }
}
if ($Job -in 'summary', 'all') { Show-Result 'summary' (Test-Summary) }
if ($Job -in 'filing', 'all') { Show-Result 'filing' (Test-Filing) }
if ($Job -in 'shopping', 'all') { Show-Result 'shopping' (Test-Shopping) }
if ($script:failed) { exit 1 }
