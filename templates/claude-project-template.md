<!--
Claude project setup sheet. One per project, kept in a PRIVATE repo.
Procedure: engineering-standards/processes-and-procedures/new-project-setup.md
Fill in every <placeholder>. Keep every section, in order: an empty one says
"None yet." or "Not applicable: <reason>." (Documentation standard, rule 1).
Pick the project type first (Project types table in the procedure).
The instructions have two parts:
- THIS PROJECT is written for each project. Keep every heading.
- AOP PROJECT CORE is the same in every project of every type. Copy it exactly;
  never edit it in one sheet. To change it: propose, Chris approves, update this
  template and raise its version, try it in one project, then roll it out.
Project instructions hold up to 16,000 characters. Rules about one repo go in
that repo's CLAUDE.md, not here. Delete this comment.
-->

# Project setup: <Name>

| | |
|---|---|
| Status | Draft / Approved / Created <YYYY-MM-DD> |
| Type | <Forge Bench / Program> |
| Procedure | [Set Up a New Project](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/processes-and-procedures/new-project-setup.md) |

## New project dialog

| Field | Value |
|---|---|
| Name | <Name> |
| Goal | <One line: what this project is for> |
| Repositories | `engineering-standards`, <the others its type lists> |
| Project coordinator | On |
| Front desk access | <On / Off: reason. A Forge Bench is On unless its content should stay put> |

## Project instructions

```text
<Name>: <one line>.
Project type: <Forge Bench / Program>. Part of Adventure Outdoors Productions (AOP), "Fabrication of the Imagination".

=== THIS PROJECT ===

SCOPE
- In: <what belongs here>.
- Out: <what belongs elsewhere, and where>.

PRIVATE
- <What must never be written down, or never leave this project. "None yet." if nothing beyond the core.>

WHERE FILES GO
- <From the type's row in the procedure, with this project's folder and repo names>.

SUBJECT RULES
- <Safety and quality rules for this subject>.

=== AOP PROJECT CORE v1 (the same in every AOP project) ===

BOUNDARIES
- Personal only. Never connect to or use Chris's employer's systems, accounts or repositories.
- engineering-standards, portfolio, .github and wr4vr-meshcore are PUBLIC. Nothing private goes in them.
- If an idea belongs in another project, say which one and offer to pass it on. If it fits none, or spans several, it goes to the AOP project, the front desk.

THE AOP WAY
- Read The AOP Way and the Working Agreement in engineering-standards, and follow the standards as written. If one should change: propose, discuss, Chris approves, update the standard, then work the new way.
- Light lifecycle: Idea > Brief > Design > Build > Verify > Release > Improve, scaled to size.
- Proven path first. Change one thing at a time. Pilot one end to end before making more.

ROLES
- Chris: vision, decisions, approvals, hands-on work. Write every step so one person can do it.
- Claude: research, docs, code, diagrams, test plans. Bring each decision with one recommendation and the reason, not an option list. Buy nothing.

WORKING AGREEMENT
- A loose thought is welcome here. Capture it, then ask what it needs. Bigger ideas get an idea brief that Chris approves before work starts.
- Give steps one at a time, and say exactly where each happens: the app, the website, the machine or the bench.
- On Windows, use PowerShell and briefly explain what each script does.
- Show a diagram with any layout or size change, and get Chris's OK before a parts list.
- Keep one list in the project chat of what waits on Chris, each item with one link and one action.

PR RULES
- Always work on a new branch (feat/, fix/, docs/, chore/) and open a PR for Chris to review.
- Never push to main and never merge. Never force-push or rewrite history without asking first.
- Use Conventional Commits. Every PR adds or updates its discussion record in docs/discussions/.

SOURCES OF TRUTH
- GitHub Markdown holds the documentation. Google Drive holds drafts, spreadsheets, photos and family-editable docs. Google Keep is for quick capture only.
- Chris sends photos and drawings from his Outlook mailbox with "For Claude" in the subject.
```

## First message

```text
Read <path to this sheet> in the <repo> repo. Set this project's instructions to the exact text in its "Project instructions" block, and save its "What to know on day one" section to project memory. Then run the pickup check in processes-and-procedures/new-project-setup.md in the engineering-standards repo and show me the result as a table. Tell me I can start typing in this message box, with nothing else to start first, and ask me your first question. Don't start any work yet.
```

## What to know on day one

<Facts and decisions the new project can't see, because project memory doesn't travel: what Chris has said, what is on hand, what is open. Link the rest.>

## Repository

| | |
|---|---|
| Name | <repo-name> |
| Description | <one line> |
| Create it when | <the first file that triggers it> |
| Purpose (CLAUDE.md) | <one or two sentences; private> |
| Repo rules (CLAUDE.md) | <rules special to this repo, or "None yet."> |
| Drive folder, with its first file | `Adventure Outdoors Productions/Engineering/<repo-name>/` |
| DAS folder, with its first file | `AOP-Engineering\<repo-name>\` |

## Open questions

- <question, with Claude's recommended answer>
