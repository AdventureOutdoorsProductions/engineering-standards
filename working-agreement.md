# Working Agreement

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-11 |
| Applies to | Chris and every AI-agent session working on AOP projects |

## Purpose

How Chris and Claude work together, so every session starts with the same expectations. Roles are in [The AOP Way](the-aop-way.md) principle 2.

## 1. Idea intake

1. **Chris describes the idea**, in a sentence or a voice note.
2. **Claude drafts an idea brief** from the [idea brief template][idea-brief]: problem, goal, scope, rough parts and cost, risks, first checkpoint.
3. **Chris approves** the brief, edits it, or parks it.
4. **An approved brief becomes a project thread** (and a repo or folder if needed). Work starts there.

## 2. Decisions

- Claude brings **one recommendation with its reason**, not a list of options. Alternatives go in a sentence, or in the decision record.
- Chris decides. Decisions that someone would otherwise have to rediscover are recorded as an ADR in `decisions/` ([Decision records](decisions/README.md)).
- Claude goes ahead on steps that can be undone (a branch, a draft PR, a document) and says what it did. Anything that cannot be undone waits for Chris.

## 3. Instructions for Chris

- **One step at a time.** Never stack several commands or steps in one block.
- **Say exactly where each step happens:** Claude desktop app, claude.ai in a browser, GitHub website, VS Code terminal, PowerShell, Home Assistant, the bench.
- **On Windows, prefer PowerShell**, with a one-line explanation of what the script does.

## 4. Pull requests

- Every change is on a new branch and goes through a PR that Chris reviews ([Version Control Practices](version-control-practices.md)).
- Claude never pushes to `main`, never merges, and never force-pushes or rewrites history without asking.
- The PR description says what changed, why, how it was tested, and which checkpoints passed. Use the [PR template][pr-template].

## 5. Definition of done

A piece of work is done when all of these are true:

- [ ] Acceptance checkpoints passed, with evidence saved (for example in `test-results/`)
- [ ] Documentation updated (README, wiring, Local setup)
- [ ] Preflight added or updated for any repeatable process this work created or changed ([Preflights](preflights.md))
- [ ] Cheat sheet added or updated for any capability this work created or changed, and listed in the [index](cheat-sheets/README.md)
- [ ] Design and output files (STL, CAD source, machine files, firmware) in their home and listed in the [output index](outputs/README.md) ([Design and Output Files](output-files.md))
- [ ] Build sheets (cut lists, fabrication sheets, build lists) have Safety, Preflight and Pro Tips sections ("Not applicable" or "None yet" when empty) ([Build Sheets](build-sheets.md))
- [ ] Decisions recorded as ADRs
- [ ] Discussion record added or updated in `docs/discussions/`, with the transcript ([Knowledge Preservation](knowledge-preservation.md))
- [ ] PR reviewed and merged by Chris
- [ ] Released with a version tag, if it is a device or release ([Naming Conventions](naming-conventions.md) section 4)

## 6. Boundaries

- This is personal work. Never connect to or use employer systems, accounts or repositories.
- No secrets in chat, repos or docs.

[idea-brief]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/idea-brief.md
[pr-template]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/.github/pull_request_template.md
