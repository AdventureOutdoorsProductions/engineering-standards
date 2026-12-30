# Working Agreement

| | |
|---|---|
| Status | Draft v0.6 |
| Last reviewed | 2026-12-30 |
| Applies to | Chris and every AI-agent session working on AOP projects |

## Purpose

How Chris and Claude work together, so every session starts with the same expectations. Roles are in [The AOP Way](the-aop-way.md) principle 2.

## 1. Idea intake

1. **Chris describes the idea**, in a sentence or a voice note.
2. **Claude drafts an idea brief** from the [idea brief template][idea-brief]: problem, goal, scope, rough parts and cost, risks, first checkpoint, and whether it needs [lifecycle governance](lifecycle-governance.md).
3. **Chris approves** the brief, edits it, or parks it.
4. **An approved brief becomes a project thread** (and a repo or folder if needed). Work starts there.

### Write a detailed brief on a page, not in the chat box

*(Added 2026-12-29. Problem it solves: on a computer, Enter sends a chat message. A long brief went to Claude half written, and work started on it.)*

A **brief page** is a shared document that Chris and Claude can both edit. Today's tool is in [What's connected](ai-sessions-and-handover.md#whats-connected).

- **Chris starts one** by saying "start a brief for ..." in any project. Claude replies with a link to a page that saves as Chris types and already has headings: the [idea brief template][idea-brief] for a new idea, or a few that suit the topic.
- **Claude offers one** when a message is turning into a brief: it covers several parts, it stops mid-thought, Chris says there is more to come, or Claude needs more than about three answers. Claude moves what Chris already wrote onto the page, word for word.
- **Claude waits.** No work starts from the page until Chris says it is ready. A long chat message that looks unfinished gets one question first: "Is there more coming?"
- **Chris's words stay as written.** Claude's proposals go in their own sections, marked as proposals.
- **The repo is still the home.** Once Chris approves the brief, Claude saves it to the repo in a PR. The page is where it gets written, not where it is kept.

Short requests stay in chat. Where Claude can't make a shared page, a Markdown file in the repo does the same job.

## 2. Decisions

- Claude brings **one recommendation with its reason**, not a list of options. Alternatives go in a sentence, or in the decision record.
- Chris decides. Decisions that someone would otherwise have to rediscover are recorded as an ADR in `decisions/` ([Decision records](decisions/README.md)).
- Claude goes ahead on steps that can be undone (a branch, a draft PR, a document) and says what it did. Anything that cannot be undone waits for Chris.
- Which Claude gets the work: everyday things go to the everyday assistant, and anything that changes a repo or follows a standard stays in its project or a code session. Roles and today's tools: [AI Sessions and Handover](ai-sessions-and-handover.md) rule 5.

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
- [ ] Printed and posted copies of anything this work changed: file updated, row marked, and Chris reminded what to replace ([Printed and Posted Copies](printed-and-posted-copies.md))
- [ ] If this work added, changed or retired things in a [governed system](lifecycle-governance.md#governed-systems): its process was followed and its records match. If it created a system that needs governance, its page exists ([Lifecycle Governance](lifecycle-governance.md))
- [ ] Design and output files (STL, CAD source, machine files, firmware) in their home and listed in the [output index](outputs/README.md) ([Design and Output Files](output-files.md))
- [ ] Build sheets (cut lists, fabrication sheets, build lists) have Safety, Preflight and Pro Tips sections ("Not applicable" or "None yet" when empty) ([Build Sheets](build-sheets.md))
- [ ] Decisions recorded as ADRs
- [ ] Any new way of working Chris decided is merged into the standard or repo doc it changes (section 7)
- [ ] Discussion record added or updated in `docs/discussions/`, with the transcript ([Knowledge Preservation](knowledge-preservation.md))
- [ ] PR reviewed and merged by Chris
- [ ] Released with a version tag, if it is a device or release ([Naming Conventions](naming-conventions.md) section 4)

## 6. Boundaries

- This is personal work. Never connect to or use employer systems, accounts or repositories.
- No secrets in chat, repos or docs.

## 7. Following the standards, and changing them

In Chris's words (2026-12-12): "Without adhering to the standards, what is the point of doing them." And: "I don't want to snuff out potential good ideas or better ways to do something."

- **Follow the standards as written.** Every session, every repo, every Claude surface. Don't improvise outside a standard, and don't invent a format that a standard already defines.
- **Challenge them freely, in a set way.** Anyone (Chris or any Claude) can raise an idea or challenge to how something is done. The path is: **propose > discuss > Chris reviews and approves > the standard or SOP is updated and merged > the new way is used.** Until the update is merged, the old way stands.
- **No time now? Table it.** Write the idea down (in the discussion record's "Open questions and parked ideas", or as an issue) and carry on the current way.
- **A decision isn't real to other Claudes until it's merged.** Chat and memory don't travel between Claude surfaces; the repo does. See [AI Sessions and Handover](ai-sessions-and-handover.md).

[idea-brief]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/idea-brief.md
[pr-template]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/.github/pull_request_template.md
