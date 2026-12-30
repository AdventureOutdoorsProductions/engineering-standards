# The AOP Way

*Adventure Outdoors Productions Center of Excellence: "Fabrication of the Imagination"*

| | |
|---|---|
| Status | Draft v0.11 |
| Last reviewed | 2026-12-30 |
| Applies to | Every AOP project, repository and AI-agent session |

Sixteen principles. Every other standard in this repository applies one of them.

## 1. A light lifecycle, scaled to the project

**Idea > Brief > Design > Build > Verify > Release > Improve**

| Stage | Output | Small project (an afternoon) | Large project (a system) |
|---|---|---|---|
| Idea | A sentence or two from Chris | Same | Same |
| Brief | [Idea brief][idea-brief] | A few lines in the issue | Full brief, approved by Chris |
| Design | Design notes, wiring, decision records | A sketch or a paragraph | `docs/`, diagrams, ADRs |
| Build | Code, hardware, docs on a branch | One PR | Several PRs, one change each |
| Verify | Checkpoints passed, evidence saved | One or two checks | Full [test plan][test-plan] |
| Release | Merged PR, version tag | Merge | Tag and GitHub Release |
| Improve | Lessons learned, retrospective, next idea | A line in the PR | `lessons-learned/` entry; retrospective from the [discussion records](knowledge-preservation.md) |

Skip what adds nothing, but never skip **Verify**.

## 2. Clear roles

| Chris | Claude |
|---|---|
| Owns the vision and priorities | Researches options, vendors, libraries and IDEs |
| Makes decisions and approves PRs | Writes code, docs, diagrams and test plans |
| Does the hands-on bench work: wiring, flashing, measuring | Brings each decision with **one recommendation** and the reason |
| Merges, tags and releases | Never merges, never pushes to `main` |

Details: [Working Agreement](working-agreement.md).

## 3. Proven path first, change one thing at a time

Start from the vendor's official example or a known-good build. Get it working unchanged, then make one change, verify, commit, repeat. When something breaks, the last change is the suspect.

## 4. Decisions, and the discussions behind them, are written down

Any choice someone would otherwise have to rediscover (a library version, an architecture, a part) gets a short decision record in the repo's `decisions/` folder. See [Decision records](decisions/README.md).

The discussion that led there (the question, the context and limits at the time, what was considered and set aside, and the messages themselves) goes in the repo's `docs/discussions/` folder, complete and in the same PR as the work, so later retrospectives can see what we considered and why. See [Knowledge Preservation](knowledge-preservation.md).

## 5. `main` always works

Every change goes through a reviewed pull request. No direct commits to `main`, no force-push, no history rewrite without a written decision. See [Version Control Practices](version-control-practices.md).

## 6. Acceptance checkpoints define done

Each project defines numbered checkpoints (CP0, CP1, ...), and each one states what to **do**, the **expected** result, the **failure** signature and the **recovery**. Do not move past a failed checkpoint. The [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md) is the reference example; new projects use the [test plan template][test-plan].

## 7. Latest stable versions, pinned, upgraded deliberately

Use the latest stable release of tools and libraries, pin the exact version, and commit the lock file. An upgrade is its own change: one commit, then a rerun of the checkpoints. See [Firmware and Software](firmware-and-software.md).

## 8. Safe and private by default

- **No secrets in repositories.** Keys, passwords and tokens live in gitignored local files ([Configuration and Paths](configuration-and-paths.md)).
- **Personal and work stay separate.** AOP work never touches employer systems, accounts or repositories.
- **Physical safety comes before progress.** Mains wiring is enclosed, fused and done powered off. LiPo cells have protection circuits and are never charged unattended. Radios are never powered without their antenna, and stay within legal power and bands.

## 9. Change needs a stated problem

> Don't change a working technology without a clearly stated problem it fails to solve. Curiosity drives learning; a stated need drives change.

- Exploring a new board, library or tool is welcome, on a branch, a bench experiment or in `research/`. That is learning, and it doesn't touch what works.
- Replacing something that works (a protocol, a platform, a library, a part) starts with one or two sentences naming the problem the current choice fails to solve. That statement goes in the idea brief or the decision record, and the replacement is verified against it.
- "Newer", "more popular" or "interesting" is not a stated problem. Upgrading a pinned version within the same technology is covered by principle 7.

## 10. Every repeatable process starts with a preflight

> If it will be done again, it gets a preflight. If the preflight missed something, the preflight gets fixed.

- A preflight is a short checklist at the top of the process: each check says what to look at, the expected result, and whether a miss means **STOP** or **Fix**. It ends with how to recover, and shows when it was last verified.
- Checks look; they don't touch. Anything that could hurt someone, ruin material or tools, or leak a secret is a STOP.
- Preflights are kept current: every run that finds a gap updates the preflight, and a version upgrade updates its expected values.
- Safety-critical work (shop machines, mains, LiPo, RF) runs its preflight every time, however familiar the job feels.

See [Preflights](preflights.md) and the [preflight template](templates/preflight-template.md).

## 11. Every capability has a cheat sheet

> If you'd have to look it up again, it belongs on the cheat sheet.

- A cheat sheet is a one-page quick reference: key facts, the common tasks with where each happens, gotchas, and how to get unstuck. It links to the preflight and procedure instead of repeating them.
- Cheat sheets also cover processes and procedures in short form, and troubleshooting (symptom, cause, fix).
- A new capability isn't done until its cheat sheet exists and is listed in the one [cheat sheet index](cheat-sheets/README.md), which also links every preflight.
- Cheat sheets are kept current the same way as preflights: fix them whenever they were missing something.

See [Cheat Sheets](cheat-sheets.md) and the [cheat sheet template](templates/cheat-sheet-template.md).

## 12. Pilot one end to end, then run the batch by step

> Before a production run, run one item through every step, end to end. Tune the process, and pilot again if the tuning was significant. Then run the batch one step at a time.

- **Pilot first.** Take **one** item all the way through every step of the process before doing any step for the rest. The pilot is how the process proves itself.
- **Tune, then pilot again if needed.** Adjust the process from what the pilot taught. If the tuning was significant, update the process and run another end-to-end pilot before the production run.
- **Scale the pilots to the stakes.** The more items in the run, and the more quality, cost or time that could be lost, the more end-to-end refinement pilots may be warranted before the production run.
- **Don't commit the batch's materials before the pilot proves the process.** Don't cut all the heat-shrink, print all the labels or cut all the stock until a pilot has shown the steps, sizes and order are right.
- **Then run production batched by step.** Do the same step for every item, then move the whole batch to the next step. That gives flow and no context switching.
- **Compare total cost before choosing a method.** Don't drop a pricier method just because a cheaper way exists. Quickly estimate time per item times the count, plus quality and performance, for each option before deciding.
- **When the pilot can't match the install, have a backup or two ready.** Pick the best method you can pilot, and plan 1 or 2 backups. When timing, rentals or labor are involved, have the backups bought and on hand (ideally from a store that takes returns). As soon as the install has something set up to test on, quickly test the primary and the backup there, and decide fast whether to pivot.
- **Receiving QC is its own process.** Checking incoming parts is separate from production processing, and is done separately when it is warranted.

Example: preparing 20 DS18B20 probes. Pilot one probe through shrink, print its label from the list, label it by matching length, and register its ROM ID. Tune, then do the shrink step for all 20, then labels for all 20, and so on.

Example of the backup rule: the climate battery lateral joint (2026-12-16) passed a small bench pilot, then failed in the pit under real pipe tension. Universal adapters, rejected earlier on price, took about 2 minutes per joint against 30 to 40.

See [Pilot and Production Runs](pilot-and-production-runs.md).

## 13. Every capability has an approved language

> Agree the words, then use them everywhere: in documents, in diagrams and in conversation.

Why, in Chris's words (2026-12-13): it "always pays off to have everyone on the same foot when talking about a system (troubleshooting, implementing, scaling, changing, etc)." The people who work on a project or system (its community: Chris, every Claude, helpers on site) agree on its definitions and acronyms together, and that pays dividends.

- An approved language is a short vocabulary for one capability: each term and what it means, the words it replaces, its acronyms, how a change is said, and how it is drawn.
- Start one as soon as a capability is in use, small, from the words that actually caused confusion. It is never a gate: work doesn't wait for it.
- Terms are adjusted and added over time only by the standards path: propose > discuss > Chris approves > merged > used.
- Languages live in engineering-standards; project repos link to them, never copy them.

Example: a form change is always said as board, direction, distance and on-site reference ("Move the S form board 1'-0" south, measured from the pit's S string line"), with a plan showing before (dashed) and after (solid).

See [Approved Languages](approved-languages.md) and the [language index](languages/README.md).

## 14. Easy to find, safe to change

> Make it easy to find and safe to change. Build in flexibility only where change is expensive.

Tools, requirements and goals change, so nothing should lock us into one way. But Claude makes most changes cheap, so flexibility built in "just in case" often costs more than making the change later. What stays expensive is **finding** every place to change and **proving** nothing broke. Four habits cover most of it:

1. **Name the job, not the tool.** Procedures name the role, such as "the everyday assistant", and one table says which tool fills it today.
2. **Say it once.** Everything else links to that one place.
3. **Record what's connected.** Each tool gets a short entry: what we use it for, what touches it, and how we'd leave. That is the list of things to change.
4. **Keep what we own in open formats,** such as Markdown, YAML and STEP, so the work outlives any tool.

**Design flexibility in up front where a choice is hard to undo:** concrete, buried conduit, purchased hardware, wiring, and data locked in someone's cloud. Running spare conduit is worth it. Building a layer to support three assistants when we use one isn't.

This makes change easier; it isn't a reason to change. Principle 9 still asks for a stated need. Existing docs and tools pick up the habits the next time they change.

First example: which Claude does which work, and how to move a role to another tool, in [AI Sessions and Handover](ai-sessions-and-handover.md) rules 5 and 6.

## 15. What's on the wall matches what we do

> When something changes, every printed or posted copy of it changes too.

- Wall cards, checklists, labels, plaques, laminated sheets and published files are each listed next to the document they came from, with where they are and which version is there.
- Every change asks: is this printed or posted anywhere? If it is, Claude updates the printable file and reminds Chris what to print, where it goes and which old copy to take down. Then Claude asks whether it was done and nudges kindly until it is, sooner and daily when safety is involved.
- Every printout 6 inches or larger, including 8.5 x 11 sheets, carries its version and date at the bottom. Small labels don't need them.
- The change isn't finished until the new copy is up. A copy that could now hurt someone or ruin work comes down first.

Example: on 2026-12-29 button 4 at two shop doors became All Off. That made the previous day's wall card wrong, so the change came with a new card and a reminder to print it.

See [Printed and Posted Copies](printed-and-posted-copies.md).

## 16. Govern things from cradle to grave

> When a system keeps track of many things, decide how each one is added, changed, replaced, stored and retired, and where its facts live.

- **Notice when a system gets there.** The sign is that the same facts are used in more than one place, and the things come and go or change. Ask in the brief, again at design, and whenever a second list appears.
- **Keep the data and the process in one agreed place.** Each fact has one master, and one page says who can add or change things and how.
- **Decide what every thing needs** before adding many: identity, name, type, physical location, status, labels, photos and what it connects to.
- **Give every stage of its life a process:** add, change, replace, store and retire. Each one ends with the records matching the real thing.
- **Check now and then that it's still true,** and keep it light. A one-off build or a short list used in one place doesn't need this.

Example: a motion sensor in Home Assistant is on the wall, on the server, on the device list and on the dashboard map. Adding, moving or retiring it has to change all four, so it needs a process and not just a good memory.

See [Lifecycle Governance](lifecycle-governance.md).

[idea-brief]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/idea-brief.md
[test-plan]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/test-plan.md
