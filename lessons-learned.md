# Lessons Learned

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-17 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org |

## Purpose

Write down what surprised us, so the fix outlives the bench session and the next project starts from it. This is the **Improve** step of [The AOP Way](the-aop-way.md).

## Rules

### 1. When to write one

Write a lesson when something behaved differently from what the docs, a standard or our own assumption said, and it cost time or could have leaked something. A lesson is short; if it needs a decision, also write an ADR.

### 2. Where it goes

- **Applies to one repo:** that repo's `lessons-learned/` folder, listed in its `lessons-learned/README.md`.
- **Applies to every repo** (tools, Git, VS Code, standards): the log below, plus a one-line row in each affected repo's `lessons-learned/README.md` that links here.

### 3. Format

Number lessons `LL-NNNN` in order. Each entry has:

| Field | What it says |
|---|---|
| Date, where | When, and which repo, device or tool version |
| What happened | The observed behavior, facts only |
| Expected | What we thought would happen, and why |
| Fix | What was done on the bench, step by step |
| Prevention | The standard, doc, check or ADR changed so it does not happen again, with links |

### 4. Close the loop

A lesson is done when its prevention is merged: the doc or standard is corrected and, where possible, a check (CI or pre-commit) catches a repeat. If the lesson came from a repeatable process, its preflight gains a check for it ([Preflights](preflights.md) rule 6).

## Log

### LL-0001: `idf.saveScope` does not keep `idf.currentSetup` out of the repo

| Field | |
|---|---|
| Date, where | 2026-12-05, greenhouse, `zigbee-devices/xiao-c5-temp-sensor/fw`. Windows, VS Code ESP-IDF extension, ESP-IDF v6.1.1. |
| What happened | Running **ESP-IDF: Select Current ESP-IDF Version** wrote `"idf.currentSetup": "D:\\..."` into the project's committed `fw/.vscode/settings.json`, even though `"idf.saveScope": 1` (Global, user settings) was set in VS Code user settings. Clicking the extension's status-bar items (port, version) rewrites the same file too, and the port picker wrote `"idf.port": "COM6"` there. The committed `"idf.port": "detect"` also overrode the user setting. |
| Expected | The greenhouse README and [Configuration and Paths](configuration-and-paths.md) v0.1 said `idf.saveScope: 1` makes the extension save its settings to user settings, so the repo file would not change. |
| Fix | Moved the `idf.currentSetup` line to VS Code user settings (**Preferences: Open User Settings (JSON)**), then `git restore` on the project's `.vscode/settings.json`. Stopped using the status-bar pickers; flash and monitor with `idf.py` in the ESP-IDF terminal, and check `git status` after any extension change. **Final fix (2026-12-06, greenhouse PR #10):** restoring by hand after every load was not workable, so each project's `.vscode/settings.json` is now git-ignored and a portable `settings.example.json` is committed. |
| Prevention | [Configuration and Paths](configuration-and-paths.md) v0.3: git-ignore project `.vscode/settings.json`, commit `settings.example.json`, never commit `idf.currentSetup` or `idf.port`, do not rely on `idf.saveScope`, and rule 7 requires a settings guard. greenhouse: PR #10 (ignore + examples) and PR #7 (`tools/Test-CommittedSettings.ps1` in the **Settings guard** CI check and an optional pre-commit hook, blocking `idf.currentSetup`, `idf.port`, drive-letter paths and COM ports in committed VS Code files). |

### LL-0002: A decision made in one Claude chat never reached the other Claude

| Field | |
|---|---|
| Date, where | 2026-12-12, greenhouse climate battery probe prep. Project thread on claude.ai, and Claude Code in VS Code on Chris's laptop. |
| What happened | Chris and the project Claude agreed that a probe label is the bench sheet's Code column only (no `T###` serial, no length), and that the standards are followed as written, with changes going through a proposal path. Claude Code, working the same task, still expected `T###` labels and knew nothing of the rule. The merged greenhouse docs still described `T###` labels, so Claude Code was following the repo. Chris had to explain both again, mid-bench. |
| Expected | That what Chris tells one Claude is known to every Claude. It isn't: chat history and project memory stay on the surface where they were said. Only the repo is shared. |
| Fix | The project Claude wrote a paste-ready handover block for Claude Code the same morning. The probe label docs got their own fix PR. |
| Prevention | [AI Sessions and Handover](ai-sessions-and-handover.md) v0.1: a `CLAUDE.md` in every repo (rule 1), decisions merged in the same thread's PR (rule 2), handover blocks from the [handover template](templates/handover-template.md) (rule 3). [Working Agreement](working-agreement.md) section 7 and a Definition of Done check. |

### LL-0003: A joint that passed a small pilot failed under real install conditions

| Field | |
|---|---|
| Date, where | 2026-12-16, greenhouse climate battery (CB1), in the pit on install day, with the excavator and helpers on site. |
| What happened | The 4" lateral to 8" header joint (press-fit plus screws) failed in the pit. The cold 4" pipe was under real tension between two placed 8" headers, which the bench pilot never had. |
| Expected | The joint had passed a small bench pilot (greenhouse PR 39), so it was expected to work at full scale. A full-scale pilot wasn't practical: the 8" pipe is about $200 a stick. Universal adapters that would work had been ruled out on price ($400 for parts that get buried). |
| Fix | Chris drove to 4 stores that night for NDS H1241 universal adapters (about $10 each) and fitted them late into the night, so the crew was ready the next morning. About 2 minutes per lateral, against 30 to 40 for the press-fit. It saved an extra day of excavator and labor. |
| Prevention | [Pilot and Production Runs](pilot-and-production-runs.md) v0.2: rule 8 (compare total cost: time per item times count, quality and performance, price) and rule 9 (when the pilot can't match the install, plan 1 or 2 backups, have them bought and on hand when timing, rentals or labor are involved, test early on site and decide fast). [The AOP Way](the-aop-way.md) principle 12. [Build sheet template](templates/build-sheet-template.md) preflight row 5. |
