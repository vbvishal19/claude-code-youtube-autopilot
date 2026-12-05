# Ep 2 troubleshooting — what you should see, and fixes

| Step | You should see | If you see… | Do this |
|---|---|---|---|
| 1 Install and sign in | The Claude Code welcome screen, with a box for your message | `claude` is not recognized | Close every PowerShell window and open a new one. Then type `claude` again. |
| 2 Your project folder | The folder line under the logo ends in `gift-tracker` | The path doesn't end in `gift-tracker` | Type `/exit`, run line 2.1 again, then type `claude`. |
| 2 (first start in a folder) | A question: do you trust this folder? | — | Pick "Yes, I trust this folder" and press Enter. |
| 3 First message + @ | Each person on the list, and a rough total | Claude can't find the file | Check `gift-ideas.txt` is inside `gift-tracker`, then type `@` again and pick it. |
| 4 Permission prompts | Three choices: 1. Yes · 2. Yes, and switch to accept edits · 3. No | A command you don't understand | Pick No and type: explain that command first. |
| 5 Plan mode | "plan mode on" under the message box, then a plan, then "Would you like to proceed?" | Files appear before any plan | Press Escape, press Shift+Tab until it says plan mode on, and send the prompt again. |
| 6 Build and open it | `gift-list.html` in your browser: every person, gift, price, total and money left; `gifts.csv` opens in Excel | A number is wrong | Tell Claude exactly what's wrong with one example (prompts.md 6.1). Claude checks your correction; if your example was wrong, it says so. Press F5 in the browser to see the fix. |
| 7 Change it, and undo | The page with a Bought tick column, sorted by person | Esc Esc only clears your typing | The message box wasn't empty. Press Esc twice again, or type `/rewind`. Pick the message before the change, then "Restore code and conversation". |
| 8 Memory | `CLAUDE.md` in the `gift-tracker` folder with your budget rule | Claude ignores your rule | Start Claude inside the `gift-tracker` folder (prompts.md 8.2). |

Other errors:
- A usage limit message: wait for the reset time it shows, or ask for smaller pieces of work.
- Claude changed the wrong file: Esc Esc to rewind, then name the file with `@`.
- Claude can't save `gifts.csv`: it's open in Excel. Close Excel and ask again.
