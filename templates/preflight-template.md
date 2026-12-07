<!--
Preflight template. Copy the "## Preflight" section below to the top of a
process document or project README, directly after its status table.
Standard: engineering-standards/preflights.md
Delete this comment and every <placeholder> when you use it. Keep every row
and section; one that cannot apply says "Not applicable: <reason>."
(Documentation standard, rule 1).
-->

## Preflight

<One sentence: what this preflight protects, for example "Confirms the toolchain, board and repo are in the state this procedure was written for, so the first flash works.">

| | |
|---|---|
| When to run | <Every session / before every job / after any tool upgrade / when away more than N weeks> |
| Time | About <N> minutes |
| Safety-critical | <Yes: run every time, never shortened / No> |
| Last verified | <YYYY-MM-DD>, <what the run was for, for example "v1.1 bench flash"> |

Look, don't touch: a check observes and changes nothing. Do not start until every **STOP** item passes.

| # | Check (what, and exactly where) | Expected | If not |
|---|---|---|---|
| 1 | <Safety: PPE, guards, e-stop, power off, antenna attached> | <exact state> | **STOP.** <how to fix> |
| 2 | <Hardware and materials: board, cable, bit, stock, workholding> | <exact state> | **STOP** or **Fix.** <how> |
| 3 | <Tools and versions, and where to read them (read only, do not click)> | <exact pinned version> | **Fix.** <how> |
| 4 | <Repository and config: branch, pulled, `git status` clean, local config present> | <exact state> | **Fix.** <how> |
| 5 | <Target system: Home Assistant, coordinator, machine homed> | <exact state> | **Fix.** <how> |

**Recovery:** <how to get back to a known-good state if the process goes wrong partway, for example the download-mode button sequence, or the e-stop and how to resume>.

**After the run:** if this preflight missed something or said something wrong, fix it in the next PR and update **Last verified**. If the gap cost time, material or a tool, also add a lessons-learned entry.
