# Knowledge Preservation

| | |
|---|---|
| Status | Draft v0.1 (first rule: discussion records) |
| Last reviewed | 2026-12-11 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org, and every Claude thread that changes one |
| Works with | [Decision records](decisions/README.md), [Lessons learned](lessons-learned.md), [Photos and drawings from Chris](photo-intake.md), [Design and output files](output-files.md), [Documentation](documentation.md) rule 1 |

## Purpose

The repo shows **what** we built. An ADR shows **what we decided**. Neither shows the conversation that got us there: the question as it was first asked, what we knew and didn't know, what we had on the bench, the limits at the time, the ideas we tried on and dropped, and how the thinking moved. That conversation is what you need when you ask "what was I thinking?" or "that worked really well; what led to it?".

So every repo keeps a **discussion record**: the whole discussion, Chris's messages and Claude's replies, kept next to the work they produced.

The records are also the raw material for **retrospectives**. After several projects, and again a year or many years later, we read back through them to find what really works and why: which practices to keep, which principle needs refining or a higher priority, and where a choice was shaped by a tool or feature that wasn't available yet. They also answer any later "why was this done, or not done, or not thought of?". That only works if the record is complete, so the transcript is never a highlight reel: it keeps what we considered and dropped as well as what we chose.

| Record | Answers | Written |
|---|---|---|
| Discussion record (this standard) | How did we get here? What did we say, consider and set aside? | Every thread that changes the repo |
| [Decision record (ADR)](decisions/README.md) | What did we decide, and why? | When a choice would otherwise be rediscovered |
| [Lesson learned](lessons-learned.md) | What surprised us, and what stops it happening again? | When reality differed from what we expected |
| [Photos and drawings](photo-intake.md) | What did it look like on the bench or site? | Each "for Claude" email |

A discussion record links to the ADRs, lessons, photos, PRs and files it produced. They link back to it.

## Rules

### 1. Where it lives

```
<repo>/docs/discussions/
    README.md                          index, newest first
    <YYYY-MM-DD>-<topic>.md            one record per discussion
```

- One record per **discussion** (one Claude thread, or one topic in the project chat), per repo. The date is the day the discussion started.
- `<topic>` is lowercase kebab-case, in Chris's words, not code names: `2026-12-11-sensor-well-caps`, not `2026-12-11-w1-v2`.
- `docs/discussions/` is at the repo root even when the work is in a sub-project folder, so there is one place to look per repo. The index row names the part path.
- A discussion that changes several repos keeps its **full** record in the repo where most of the work landed. Each other repo gets a short record (summary sections only, transcript replaced by a link to the full one), and every record lists the others under "Related records".

### 2. What a record holds

Start from the [discussion record template](templates/discussion-record-template.md). It is a patterned document: every section stays, in order, with "None yet." or "Not applicable: reason." when empty ([Documentation](documentation.md) rule 1).

1. **Header table:** dates, repo and part path, status (`Open`, `Concluded`, `Parked`), and the PRs.
2. **What started it:** the question or idea, in one or two sentences.
3. **Context at the time:** what we had (parts on hand, versions, tools), the limits, and what we didn't know yet. This is the part that is hardest to remember later.
4. **What we considered:** each idea, option or push-back, and what happened to it (chosen, dropped and why, parked).
5. **Where we landed:** the outcome in a few sentences, linking the ADR for each decision.
6. **Open questions and parked ideas:** anything left for later, linked to where it is tracked.
7. **What it produced:** links to PRs, ADRs, lessons, files, photos and diagrams.
8. **Related records:** the same discussion's records in other repos, and earlier records it builds on.
9. **Looking back:** left as "None yet." when written. Filled in at a retrospective: what held up, what didn't, and what we would do differently, with links to any lesson or principle change it led to.
10. **Transcript:** the messages themselves (rule 3).

Sections 2 to 7 are a summary Claude writes so the record can be read in two minutes. The transcript is the source; if the two disagree, the transcript wins.

### 3. The transcript

- **Verbatim.** Chris's messages and Claude's replies, as written, in order, each headed with who and when (Eastern time): `**Chris**, 2026-12-11 12:20 ET`. Decision cards are recorded as the question, the options, and the option Chris picked.
- **Complete.** Every message of the discussion, whole, including tangents, ideas that went nowhere and corrections. Nothing is trimmed for being off-topic: a side thought is often what a retrospective needs. The only changes allowed are redactions (rule 5), and in a public repo the move of private content to a private repo (rule 5).
- **What was said, not the work behind it.** Claude's research steps, tool output and logs are not transcript; their results are already in the replies and the files.
- **Redactions** (rule 5) are marked `[redacted: <kind>]`, for example `[redacted: Wi-Fi password]`.
- Long pasted material (logs, data sheets, code) is replaced by a link to where it is committed, or a one-line description.

### 4. When it is written

Writing the record is part of the work, not an extra step afterwards.

- **Every PR from a Claude thread** adds or updates that thread's record in the same PR, covering the discussion up to the moment the PR is ready for review. A PR that changes a repo without a record is not done ([Working Agreement](working-agreement.md) section 5).
- **The discussion goes on after the PR opens** (review comments, changes Chris asks for): append the new messages on the same branch before Chris merges.
- **After merge**, further discussion in the same thread goes into the next PR that thread opens, appended to the same record.
- **A discussion that ends without a change** (an idea parked or rejected, a question answered with "not now") still gets a record when it considered something worth remembering. Claude opens a small `docs(discussions):` PR for it. Status checks, "what's on my plate", and scheduling don't need a record.
- **Older threads:** a record can be backfilled from a thread that still exists, marked "Backfilled on <date>" in the header.

### 5. Privacy: what never goes in

The repo's visibility decides how much can go in, but some things never go in any repo:

- Secrets: passwords, keys, tokens, Wi-Fi details, account numbers.
- Precise home location: street address, GPS coordinates of the home or shop.
- Other people's personal details: name others by role (`neighbor, excavator operator`), not by name, phone or address.
- Family, health and money details, and anything Chris marks private.
- Anything about Chris's employer, its systems or its work.

**Public repos** (`engineering-standards`, `portfolio`, `.github`, `wr4vr-meshcore`) take the extra check from [Photos and drawings](photo-intake.md) rule 7: before a transcript goes in, Claude reads it for personal or home details and links into private work, and trims anything in doubt. If a public repo's discussion is mostly private context, the public record holds the summary sections only, and the transcript goes in the private repo the work belongs to, with the public record linking to it.

### 6. Retrospectives use the records

The records feed the **Improve** stage of the lifecycle ([The AOP Way](the-aop-way.md) principle 1).

- After a project is released, and whenever Chris asks for one, Claude reads its discussion records end to end and drafts a retrospective: what worked, what didn't, what to keep doing, and any principle, standard, preflight or tool choice to change. Chris decides what is adopted.
- Each finding links to the record and transcript lines it came from, and the record's "Looking back" section links to the retrospective.
- Changes it leads to go through the normal path: a lesson learned, an ADR, or a standard PR.
- Across many projects and years, retrospectives can look back over all records at once for patterns no single project shows.

### 7. The index

`docs/discussions/README.md` lists every record, newest first:

| Date | Discussion | Part path | Status | Produced |
|---|---|---|---|---|
| 2026-12-11 | [Discussion records standard](2026-12-11-discussion-records-standard.md) | `/` | Open | PR, ADR, files |

A repo's main README links to the index under "Docs" when the first record is added.

## Checkpoints

| # | Expect | Fail | Recover |
|---|---|---|---|
| D1 | Every PR from a Claude thread adds or updates a record in `docs/discussions/` and its index row | A PR with no record | Add the record to the PR before merge |
| D2 | The transcript holds Chris's and Claude's messages verbatim, in order, with times | Paraphrased or missing messages | Re-copy from the thread while it still exists |
| D3 | Each ADR, lesson, photo README and output the discussion produced links to the record, and the record links back | A one-way link | Add the missing link |
| D4 | No secret, home location, other person's details or employer content | Found in review | Remove before merge. If already merged, tell Chris the same day: changing a leaked secret and any history rewrite are his decisions ([The AOP Way](the-aop-way.md) principle 5) |
