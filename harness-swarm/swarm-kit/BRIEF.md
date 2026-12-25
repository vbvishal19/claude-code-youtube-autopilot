# The job (same text for the single agent and the swarm)

Build a family trip planner from data\trip.json. Everything goes in the folder site\. Use plain HTML, no frameworks, no internet.

1. site\index.html - the itinerary. One section per day of the trip, in date order, listing each activity with its cost. Show the trip total, the budget, and whether the trip is over or under budget (say "OVER BUDGET by $X" or "Under budget by $X"). Any activity whose date falls outside the trip dates must NOT be in a day section; list it in a section headed "Needs attention" with the reason.
2. site\packing.html - a packing checklist with tick boxes, grouped by family member, at least 5 items each, suited to the ages and to the activities.
3. REVIEW.md - an independent review of site\index.html against data\trip.json: wrong dates, wrong totals, missing activities, anything misleading. First line must be "Verdict: PASS" or "Verdict: FAIL". Then a bullet list of findings.

Do not edit data\trip.json or check.ps1. Finish by running: powershell -ExecutionPolicy Bypass -File check.ps1
