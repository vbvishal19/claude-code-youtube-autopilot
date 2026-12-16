# Ep 4 prompts: Turn a Claude Artifact Into a Desktop App (No Coding)
Tested on: Windows 11, Claude desktop app, 16 Dec 2026. Needs the Claude desktop app (Windows or Mac), version 6.28899.0 or later. "Install as app" is in beta on every plan. Not on the website or phone app.

## Prompt 1 (Step 2): describe the app
```
Build me a small desktop app as an artifact called "Gift Tracker".
- I type a person's name, a gift idea and a budget in dollars, then press Add.
- Each row has a "Bought" checkbox and a Delete button.
- At the bottom: total budget, total of the gifts already bought, and how many gifts are left to buy.
- Save the list so it is still there next time I open the app.
- When installed as an app, show a system tray icon (menu bar item on Mac) with the number of gifts left.
- Big, friendly buttons, a festive but simple look, readable at a glance.
```

## Fix-up (Step 4): what we typed when the button did nothing
Say what's wrong in plain words. In the video:
```
install as app button is not really working
```

## Prompt 2 (Step 7): update by talking
```
Update Gift Tracker:
- Add a bar that shows money spent versus total budget, green under budget and red over budget.
- Every evening at 7 PM, if any gifts are not bought yet, send me a desktop notification that says how many are left.
Keep everything else the same and keep my saved list.
```
