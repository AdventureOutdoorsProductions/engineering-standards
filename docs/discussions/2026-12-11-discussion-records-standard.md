# Keep a discussion record in every repo

| | |
|---|---|
| Started | 2026-12-11 |
| Last updated | 2026-12-11 |
| Repo and part path | engineering-standards/ |
| Status | Open |
| PRs | This PR (Knowledge Preservation v0.1); .github pull request template checkbox |
| Thread | Keep a discussion record in every repo |

## What started it

Chris asked for a permanent rule: every repo keeps the back-and-forth discussions (his prompts and Claude's responses) behind the work, not only the decisions, so he can later find out what he was thinking or what led to something that worked well.

## Context at the time

- Decisions were already captured as ADRs in each repo's `decisions/`, lessons in `lessons-learned/`, and photos and hand drawings by the [photo intake standard](../../photo-intake.md). None of these keeps the conversation itself.
- Work happens in Claude threads, which end, and whose contents are not in any repo.
- `knowledge-preservation.md` was listed in the README but empty.
- Some AOP repos are public (`engineering-standards`, `portfolio`, `.github`, `wr4vr-meshcore`), and discussions often include personal or site details.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Summary only (no verbatim messages) | Dropped | Chris asked for the prompts and responses themselves; a summary loses how the thinking moved |
| Verbatim transcript only | Dropped | Hard to read later; a short summary on top makes the record usable in two minutes |
| Summary plus verbatim transcript, one record per discussion per repo, in `docs/discussions/` | Chosen | Keeps the source and a quick read, next to the work, with one place to look per repo |
| A top-level folder per repo | Dropped | `docs/discussions/` keeps the repo root tidy and sits with the other docs; Chris said either was fine |
| A separate new standard file | Dropped | The empty Knowledge Preservation standard was the natural home |
| Full transcripts in public repos | Changed | Public repos get the same record after a privacy check; if mostly private, the transcript goes in the private repo the work belongs to |

## Where we landed

[Knowledge Preservation](../../knowledge-preservation.md) v0.1: every repo keeps `docs/discussions/<YYYY-MM-DD>-<topic>.md`, written from the [template](../../templates/discussion-record-template.md), with a summary and a verbatim transcript trimmed to that repo. Every PR from a Claude thread adds or updates its record. Added to The AOP Way principle 4 and the Working Agreement definition of done. No ADR: this is a standard, not a technical choice.

## Open questions and parked ideas

- Backfilling records from earlier threads that still exist. Not started; Chris to decide.

## What it produced

- [Knowledge Preservation](../../knowledge-preservation.md) v0.1
- [Discussion record template](../../templates/discussion-record-template.md)
- [The AOP Way](../../the-aop-way.md) principle 4, [Working Agreement](../../working-agreement.md) section 5, [AOP Hub](../../hub.md) row
- Pull request template checkbox in the `.github` repo

## Related records

None yet.

## Transcript

**Chris**, 2026-12-11 12:20 ET

> [...]
>
> crap, one other thing.  I want to make a permanent addition to our requirements for interacting, the engineering standards if you will.  All of these back and forth discussions are great.  And I really do not want to lose them., they represent what was considered, the issues at hand, limitations at the time, what we were "thinking", and how we arose to what we did.  I know you already capture decisions (or at least should be), but I would like to have a place in each repo, that as we have discussions, all of our prompts/responses be captured.  It doesn't need to be a high level folder for that repo (though it could be), I just want it there, if I ever need to figure out what was I thinking, or hey that worked really well, what all happened that led to that thing, etc).
