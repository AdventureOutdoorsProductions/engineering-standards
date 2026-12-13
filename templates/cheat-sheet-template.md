<!--
Cheat sheet template. Copy to <repo>/cheat-sheets/<capability>.md and add a
row to engineering-standards/cheat-sheets/README.md in the same change.
Standard: engineering-standards/cheat-sheets.md
Keep it to one page. Delete this comment and every <placeholder>, but never a
section: an empty one says "None yet." or "Not applicable: <reason>."
(Documentation standard, rule 1).
-->

# <Capability, process or troubleshooting topic> cheat sheet

<One line: what this capability is.>

| | |
|---|---|
| Preflight | <link> |
| Procedure | <link> |
| Decisions | <links to ADRs> |
| Language | <link to its approved language in engineering-standards/languages/, or "None yet."> |
| Last verified | <YYYY-MM-DD>, <what it was used for> |

## Key facts

| | |
|---|---|
| <Version> | <pinned value> |
| <Pin, port, channel> | <value> |

## Common tasks

| Task | Where | Command or action |
|---|---|---|
| <Build> | <VS Code, ESP-IDF terminal> | `<command>` |

## Gotchas

- <Mistake that cost time before, and how to avoid it> (<LL-NNNN link>)

## If stuck

- <How to get back to known-good>
- <Where to look next>

<!--
Troubleshooting cheat sheet (troubleshoot-<topic>.md): replace "Common tasks"
and "Gotchas" with this table, most common symptom first.

| Symptom | Likely cause | Check | Fix |
|---|---|---|---|
| <what you see> | <cause> | <how to confirm, and where> | <fix> (<LL-NNNN link>) |
-->
