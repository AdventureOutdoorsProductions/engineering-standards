# Keep printed and posted copies up to date

| | |
|---|---|
| Started | 2026-12-29 |
| Last updated | 2026-12-29 |
| Repo and part path | engineering-standards/printed-and-posted-copies.md |
| Status | Open |
| PRs | [40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40) |
| Thread | Keep printed shop materials up to date |

## What started it

A button change in the shop made the day-old button wall card wrong, and Claude reminded Chris to print the new version. Chris asked for that reminder to happen for anything printed or posted, and for it to be part of the AOP Way.

## Context at the time

- The rule existed only for machine preflights: "When the Markdown changes, reprint it." Nothing said who notices, or how.
- No list anywhere said which printed items exist or where they are.
- The wall card's v0.3.0 file was merged that day, but the output index still showed v0.2.0 as the newest. Its README said it had not been printed yet.
- Other printed things are known from the repos, such as probe labels, drawer labels and a printed install package. Which ones are still in use was not known.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Rely on Claude remembering what was printed | Dropped | A new thread, or another Claude, has no memory of it |
| One central list of every printed item | Dropped | Every reprint would need a second PR in another repo, and the list would fall behind |
| A list next to each source, found with a search | Proposed | Whoever changes the source sees the list right then |
| Put the rule only in each project's instructions | Dropped | Every project would need its own copy. The Home Assistant project gets a short version as well |
| A version and date stamp at the bottom of every printout 6 inches or larger, not on small labels | Proposed | Chris's idea. The wall card already had one |
| Block the change until the new copy is up | Dropped | A small label would hold up a working fix. The row stays "Reprint due" instead, and unsafe copies come down first |
| A line in the org's PR template | Parked | It changes every repo, so it waits for the pilot |
| Change the AOP core block in every `CLAUDE.md` | Dropped | The core already sends every session to the Working Agreement, whose definition of done now has the check |

## Where we landed

Proposed, waiting for Chris's review: a new standard, [Printed and Posted Copies](../../printed-and-posted-copies.md), applied through [The AOP Way](../../the-aop-way.md) principle 15 and a line in the [Working Agreement](../../working-agreement.md) definition of done.

## Open questions and parked ideas

- Which printed items are already up in the shop and greenhouse. Chris names or photographs them after merge, one area at a time.
- The PR template line, after the wall card pilot.

## What it produced

- Printed and Posted Copies v0.1, AOP Way v0.9 principle 15, Working Agreement v0.5, Cheat Sheets v0.3, Preflights v0.2
- The missing output index row for wall card v0.3.0

## Related records

- [Home Assistant one-pagers](2026-12-28-home-assistant-one-pagers.md): where the wall card came from

## Looking back

None yet.

## Transcript

**Chris**, 2026-12-29 14:59 ET

> great reminder!!  It is very important to me, that when I establish cheat sheets, checklists, wall cards, etc that when a process change or other change happens that should update a printed and/or published things, there should be a maintenance effort to quickly address and get the updated info where it needs to be.  thank you.  If there is a way you can do that for anything (labels, plaques, wall cards, printed sheets, laminated prints, etc) that you remind me that the data, process, steps, warning, etc that we just changed was used in a physical place and will need to be updated.  Is there a way to get this to the AOP Way in the AOP project ?

**Claude**, 2026-12-29 14:59 ET

> I'll start by reading the AOP Way standards to see where this rule fits and what printed items they already track.

**Claude**, 2026-12-29 15:02 ET

> **Yes, and it's ready for your review: [PR 40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40) adds it to the AOP Way as principle 15, "What's on the wall matches what we do."** Merge it to approve it, and it applies to every AOP project.
>
> - **Every printed item gets listed** next to the document it came from: what it is, where it hangs and which version is there.
> - **When we change something on it,** Claude updates the file to print and reminds you what to print, where it goes and which old copy to take down.
> - **It stays "Reprint due"** until you tell Claude the new one is up. Anything unsafe comes down first.
>
> The catch is that I can only remind you about items on a list, and nothing already on your walls is listed yet. Once you merge, send me photos of what's posted in one area, and I'll build the list from them. I'd start with the button wall card as the trial.

**Chris**, 2026-12-29 15:02 ET

> lol, I was about to say, AND ALSO.... add date and version stamp at the bottom of the larger printed things (obviously cant do that on a label, but for a wall card, you certainly can).    BUT, similar to how you didn't think I would have backups to my backups or safe process for throwing the main switch on the transfer switch, I should have known you would have already had that on the wall card.... ahahahahah

**Claude**, 2026-12-29 15:04 ET

> You called it, Chris: the button wall card v0.3.0 already has the version and date at the bottom of the full map and on each of the six cut-out cards. I checked the PDF.
>
> [PR 40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40) now makes that stamp a rule for every larger printed item, with small labels exempt. It's still ready for you to merge.

**Chris**, 2026-12-29 15:04 ET, comment on PR 40

> before I merge this, please add (if not already in the standard) to add the date and version to the bottom of the larger prints like 8.5x11 and printouts of any kind 6inch or larger

**Claude**, 2026-12-29 15:05 ET

> Added, and [PR 40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40) is ready to merge: every printout 6 inches or larger on its longest side, including every 8.5 x 11 sheet, must have the version and date at the bottom. Smaller cards get them when there's room, and small labels don't need them.
