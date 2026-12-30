# Keep printed and posted copies up to date

| | |
|---|---|
| Started | 2026-12-29 |
| Last updated | 2026-12-30 |
| Repo and part path | engineering-standards/printed-and-posted-copies.md |
| Status | Open |
| PRs | [40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40), [41](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/41) |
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
| Ask whether the reprint was done, and nudge until it is | Proposed | Chris's idea. About weekly, daily only for safety |
| Block the change until the new copy is up | Dropped | A small label would hold up a working fix. The row stays "Reprint due" instead, and unsafe copies come down first |
| A line in the org's PR template | Parked | It changes every repo, so it waits for the pilot |
| Change the AOP core block in every `CLAUDE.md` | Dropped | The core already sends every session to the Working Agreement, whose definition of done now has the check |

## Where we landed

Merged by Chris on 2026-12-29 (PR 40), with the check-ins and nudges proposed the same day in a second PR: a new standard, [Printed and Posted Copies](../../printed-and-posted-copies.md), applied through [The AOP Way](../../the-aop-way.md) principle 15 and a line in the [Working Agreement](../../working-agreement.md) definition of done.

## Open questions and parked ideas

- Which printed items are already up in the shop and greenhouse. Chris names or photographs them after merge, one area at a time.
- The PR template line, after the wall card pilot.

## What it produced

- Printed and Posted Copies v0.1, then v0.2 with the check-ins, AOP Way v0.9 principle 15, Working Agreement v0.5, Cheat Sheets v0.3, Preflights v0.2
- The missing output index row for wall card v0.3.0, and rows for v0.4.0

## Related records

- [The wall card's record in ha-config](https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/docs/discussions/2026-12-29-keep-printed-copies-up-to-date.md): the pilot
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

**Chris**, 2026-12-29 15:05 ET, comment on PR 40

> good to go

**Claude**, 2026-12-29 15:05 ET

> Thanks, Chris, I saw your "good to go". The merge itself is yours to press: on the GitHub website, open [PR 40](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/40) and click **Merge pull request** at the bottom. Once it's in, I'll set up the button wall card as the trial.

**Chris**, 2026-12-29 15:05 ET

> dun sun

**Claude**, 2026-12-29 15:06 ET

> **Have you printed or hung any of the button wall cards yet, and if so, which ones and where?** Your answer becomes the first entries on the list of posted copies.
>
> PR 40 is merged, so the reminder rule is now live in the AOP Way. The list for the button wall card is in [PR 12](https://github.com/AdventureOutdoorsProductions/ha-config/pull/12), empty for now. Hold off on merging until you've told me what's up, and I'll add it there.
>
> If nothing is up yet, print [v0.3.0](https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/cheat-sheets/shop-buttons-wall-card/release/shop-buttons-wall-card-v0.3.0.pdf) at 100% on Letter paper. If v0.1.0 or v0.2.0 is up, take it down, because button 4 at the two doors has changed.

**Chris**, 2026-12-29 15:09 ET

> I will be hanging this at the front door, I believe. but as soon as I do, I will let you know.
>
> QQ - will it be possible to add a "INFO" button on the dashboard wall displays?  And if so, could that INFO touch lead to a page that listed documents (like PDF's) that can be displayed (like we could have a link that when selected would launch the wall card for the switches - https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/cheat-sheets/shop-buttons-wall-card/release/shop-buttons-wall-card-v0.3.0.pdf?

**Claude**, 2026-12-29 15:10 ET

> Sounds good, Chris. You can go ahead and merge [PR 12](https://github.com/AdventureOutdoorsProductions/ha-config/pull/12) now, since its "None yet" is correct until the card is up. When you hang it, just tell me "card's up at the front door" and I'll add it to the list.

The INFO button question went to the dashboard thread.

**Chris**, 2026-12-29 15:15 ET

> "When we change something on it, Claude updates the file to print and reminds you what to print, where it goes and which old copy to take down."  Also add that Claude seeks confirmation that it was done and kindly nudges/reminds until done (doesn't need to be uber urgent or anything, unless it has to do with safety warnings)

**Claude**, 2026-12-29 15:15 ET

> Adding the confirm-and-nudge step to the standard now, in a new pull request since PR 40 is merged.

**Claude**, 2026-12-29 15:17 ET

> Added, and [PR 41](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/41) is ready for you to merge. After a reminder, Claude checks in until you say the new copy is up:
>
> - **Ordinary changes:** a friendly one-liner after about 3 days, then about once a week. Say "later" or name a day and it waits.
> - **Safety warnings:** the same day, then daily until the old copy is down.
>
> The timings are my pick, so tell me if you'd like them different.

The discussion goes on in the [ha-config record](https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/docs/discussions/2026-12-29-keep-printed-copies-up-to-date.md), about a half-sheet wall card.

**2026-12-30:** Chris merged [ha-config PR 14](https://github.com/AdventureOutdoorsProductions/ha-config/pull/14), the first list with entries: two wall cards and the labels on all six switches. The hub now links to the lists. The pilot caught one real case: the KITCHEN label on button 4 at the front door was marked `Reprint due`, and Chris replaced it the same day.
