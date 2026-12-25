# Troubleshooting

**The Code tab is missing or the session cannot run PowerShell, Codex or Gemini.** You are in a Chat or Cowork tab, which runs in a Linux sandbox. Use the **Code** tab and choose **Local**.

**Claude says it cannot find `codex` or `gemini`.** Install them first and open a new PowerShell window. Codex: `npm install -g @openai/codex` then `codex login` (ChatGPT). Gemini: `npm install -g @google/gemini-cli`. Check with `codex --version` and `gemini --version`.

**Gemini hangs or says "fetch failed".** Older Gemini CLI versions default to a model that has been retired. Update the CLI and pin a current model: `gemini -m gemini-3.5-flash`. The prompt in this repo already does.

**Gemini says quota or "daily limit".** The free key allows about 20 requests a day. Wait for the reset (the video shows Claude retrying on a different Gemini model) or use another key.

**Gemini asks for credits (402).** The key's project is on prepaid billing with no credit. Create a free AI Studio key in a project without billing, store it as the user variable `GEMINI_API_KEY`, and open a new window.

**The team just waits.** A permission prompt is open. Choose "always allow" for the Codex and Gemini commands.

**The Gemini window never closes after REVIEW.md is written.** The swarm prompt tells Claude to stop it 30 seconds after the Verdict line appears. You can also close it yourself.

**check.ps1 says FAIL.** Read the line: it names the file and the rule. Tell the agent to fix exactly that line and run the check again.
