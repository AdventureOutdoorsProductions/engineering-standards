# Pilot one end to end, then run the batch by step

| | |
|---|---|
| Started | 2026-12-12 |
| Last updated | 2026-12-12 |
| Repo and part path | engineering-standards/ (`the-aop-way.md`, `pilot-and-production-runs.md`) |
| Status | Open |
| PRs | This PR |
| Thread | Add pilot-run principle to the AOP Way |

## What started it

While prepping 20 DS18B20 probes for the climate battery, Chris described the method he uses to make any repeated process efficient, and asked to capture it in the engineering standards as a guiding principle.

## Context at the time

- Chris was about to process 20 DS18B20 probes: shrink, print labels from the list, label by matching length, then register ROM IDs.
- The AOP Way had eleven principles. Principle 3 (proven path first, change one thing at a time) covers designs; principle 10 (preflights) covers readiness. Nothing covered how to run a process on many items.
- Build sheets already have Preflight and Pro Tips sections, which are the natural place to record pilots.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| New AOP Way principle 12 plus its own standard | Chosen | Chris called it a guiding principle; every other principle has a standard that applies it. |
| Fold it into principle 3 or the preflight standard | Dropped | It is its own method (pilot, tune, re-pilot, batch by step) and would be diluted inside another principle. |
| Fixed number of pilots | Dropped | Chris's rule scales pilots to the stakes: more items and more quality, cost or time at risk warrant more pilots. Written as a guide, not a cap. |
| Preflight check "process piloted since its last significant change" in the build sheet template | Chosen | Makes the principle hard to skip on the day. |
| Receiving QC as part of the production run | Dropped | Chris noted receiving QC is a separate process, done separately when warranted. |

## Where we landed

AOP Way principle 12, "Pilot one end to end, then run the batch by step", plus the [Pilot and Production Runs](../../pilot-and-production-runs.md) standard with the DS18B20 probe example, a preflight row in the build sheet template, and a pointer from Build Sheets. No ADR: this is a principle, not a technical choice.

## Open questions and parked ideas

- Earlier project-chat messages from 2026-12-12 about the probe prep were not retrievable verbatim from this thread; the transcript below uses the hand-off note. They can be appended before merge.

## What it produced

- `the-aop-way.md` principle 12 (v0.5)
- `pilot-and-production-runs.md` (Draft v0.1)
- `templates/build-sheet-template.md` preflight row 4
- `build-sheets.md` pointer, `README.md` standards list

## Related records

- [Keep a discussion record in every repo](2026-12-11-discussion-records-standard.md) (the standard this record follows)

## Looking back

None yet.

## Transcript

**Chris**, project chat, 2026-12-12 (morning) ET

> [not retrieved verbatim: Chris's messages in the project chat while prepping 20 DS18B20 probes. Summarized in the hand-off note below.]

**Claude** (project coordinator, hand-off note to this thread), 2026-12-12 09:00 ET

> Add Chris's batch-process principle to engineering-standards (the AOP Way principles, likely the next numbered principle after 11, plus any related process/cheat-sheet docs). Follow the repo's standards (new branch, PR for Chris's review, Conventional Commits, discussion record per ES PR 20).
>
> Context from today's project chat (Chris, 2026-12-12, prepping 20 DS18B20 probes for the climate battery): his method for any repeated process is (1) run ONE item end to end through every step first (pilot), (2) adjust the process, (3) if tuning was significant, run another end-to-end pilot, (4) only then do the production run, batched by step (do the same step for all items, then move the whole batch to the next step) for flow and no context switching. The more items in the run and the more quality, cost or time at stake, the more pilot iterations may be warranted. Don't consume materials for the batch (e.g., cutting all heat-shrink pieces) before the pilot proves the process. Example: probe processing = shrink, print labels from the list, label by matching length, then register ROM IDs. He also noted receiving QC is a separate process from production processing (do it separately when warranted). Keep his wording and intent; do not dilute it.

**Chris**, 2026-12-12 09:00 ET

> btw, please capture this in our engineering standards or whereever that goes.  This is a guiding principle I use when making any process efficient.  I am even prepared that after the first end to end test, if there is enough tuning to do, that we update the process and do another end to end before doing all steps of something.  The more iterations that will be done (and more quality/cost/time that could be lost), the more times an end to end process refinement test may need to be done, before the "production run".  This is how I do this
