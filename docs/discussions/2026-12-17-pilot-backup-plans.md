# Backup plans when a pilot can't match the install

| | |
|---|---|
| Started | 2026-12-17 |
| Last updated | 2026-12-17 |
| Repo and part path | engineering-standards/ (`the-aop-way.md`, `pilot-and-production-runs.md`, `templates/build-sheet-template.md`, `lessons-learned.md`) |
| Status | Open |
| PRs | This PR |
| Thread | Add backup plans to the pilot-run principle |

## What started it

On the climate battery install (2026-12-16), the lateral joint (press-fit plus screws) passed a small bench pilot but failed in the pit. Chris recovered with universal adapters bought that night, and drew two lessons from it, then a third. He agreed they belong in AOP Way principle 12.

## Context at the time

- AOP Way principle 12 and [Pilot and Production Runs](../../pilot-and-production-runs.md) v0.1 (merged 2026-12-12) covered pilot, tune, re-pilot, then batch by step. They assumed the pilot could be run the way the item would really be installed.
- The bench pilot of the joint (greenhouse PR 39) was small scale. A full-scale pilot with two 8" headers at final spacing wasn't practical: the 8" pipe is about $200 a stick.
- In the pit, the cold 4" pipe was under real tension between two placed headers. The press-fit didn't hold.
- NDS H1241 universal adapters (about $10 each, $400 in all) had been ruled out on price. They took about 2 minutes per lateral against 30 to 40, and saved an extra day of excavator and labor. Chris drove to 4 stores at night to get them.
- Chris was mid build week; the PR waits for his review.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Amend principle 12 and its standard (new rules 8 and 9) | Chosen | The lessons refine how pilots work; they are not a new principle. Rules are appended so existing rule numbers stay the same. |
| A new AOP Way principle | Dropped | Would split one method across two principles. |
| Build sheet preflight row for the backup | Chosen | A backup that is only planned, not on hand, is what cost the night drive. The preflight makes it a STOP. |
| Lessons-learned entry LL-0003 | Chosen | Rule 7 of the standard: a pilot gap that cost time across the batch gets an entry. |
| Require full-scale pilots | Dropped | Not always possible (cost, site-only conditions). The backup plan covers that gap. |

## Where we landed

Principle 12 gets two bullets: compare total cost before choosing a method, and when the pilot can't match the install, have a backup or two ready, test early on site and decide fast. The standard gets rules 8 and 9 in Chris's words, the lateral joint example and checklist lines. Build sheet template preflight row 5. LL-0003.

## Open questions and parked ideas

- The greenhouse in-pit card and pit-and-manifolds docs should record the adapter as the lateral joint method; that belongs to the greenhouse thread, not this PR.

## What it produced

- `the-aop-way.md` principle 12 (v0.7)
- `pilot-and-production-runs.md` rules 8 and 9, example, checklist (Draft v0.2)
- `templates/build-sheet-template.md` preflight row 5
- `lessons-learned.md` LL-0003
- `README.md` standards list line

## Related records

- [Pilot one end to end, then run the batch by step](2026-12-12-pilot-then-batch.md) (the principle this amends)

## Looking back

None yet.

## Transcript

**Chris**, project chat, 2026-12-17 09:14 ET

> I knew these adapters would work, but thought $400 for something I will just bury?
>
> so I think the lesson learned here is dont just discount aethod or solutikn, just because it is pricy and I "can" do it another way muvh cheaper.  but do a quick estimation of time at task amd quality/performance of results with both methods before deciding.
>
> the other more difficult lesson that Im not sure I could have done differently is a better pilot of the method we chose.  the press-fit seemed to work ok in a small setup, it wasnt until I was down in the pit with everyone waiting, that I discovered the conditions of the actual install were too different from the pilot.  And conclusions drawn in the pilot were false (unless I was building the small versions. the reason i say this less is more difficult, Im not sure how i could done different, because those 8" pipes are $200 each and getting them set at the final distance to let me do an actual test that would have more closely matched real install, Im not sure could have been done.
> which leads me to think, in cases where we cant fully do a pilot that matches install, we should consider a ciuple options.  we will pick the best one we can do with our pilot. BUT.. have 1 or 2 backup options in our back pocket (maybe even with a store like home depot where I can just return unused items, maybe even having the backup on hand JIST in case).
>
> that mistake could have cost me another day EVEN with driving to 4 hkme depots last night to get 40 and install late inyo the night so thay we were ready to go this morninh

**Claude** (project coordinator, hand-off note to this thread), 2026-12-17 09:17 ET

> Draft an amendment to AOP Way principle 12 (pilot one end to end, then batch by step) in engineering-standards: the-aop-way.md and pilot-and-production-runs.md, plus the build sheet template preflight if it fits. Follow the engineering-standards conventions exactly, including the discussion record with a verbatim transcript. Work on a new docs/ branch, use Conventional Commits, and open a PR for Chris's review. Never merge.
>
> Background: on 2026-12-16 the climate battery lateral joint (press-fit plus screws) passed a small bench pilot but failed in the pit, because the cold 4" pipe was under real tension between two placed 8" headers. Chris recovered by driving to 4 Home Depots at night for NDS H1241 universal adapters ($10 each, $400 total). They took about 2 minutes per lateral, against 30-40 minutes, and saved an extra excavator and labor day. A full-scale pilot wasn't practical, since the 8" pipe is $200 a stick.
>
> Lessons from Chris (his messages are attached; these are my summary):
> 1. Compare total cost. Don't discount a pricier method just because a cheaper DIY way exists. Quickly estimate time per item times the count, plus quality and performance, for each option before deciding.
> 2. Keep backups ready. When a pilot can't validate the process as it will actually be installed, choose the best method you can pilot, and also plan 1 or 2 backups. When rentals, labor or timing are at stake, buy the backups ahead, ideally from a store that takes returns, and keep them on hand.
> 3. Test early and decide fast. As soon as the real install has something set up to test on, quickly test the primary method and the planned backup there. If the primary doesn't work, decide quickly whether to pivot.
>
> Keep the change small and in Chris's words. He's mid build week, so the PR just waits for his review. Message the coordinator if you need anything.

**Chris**, this thread, 2026-12-17 09:17 ET

> yep, if we cant pre validate a process to its entirity like what will be jnstalled, then we need a backup or two.  And if timing and rentals/labor are involved, I would say to even have the backups bought and on hand, and be ready to shift to the backup option.  that means as soon as the installation has something setup where you can test, we should quickly do the predetermine backup option test, and if r he primary method doesnt work, make a quick decision on whether to pivot to the backup or not
