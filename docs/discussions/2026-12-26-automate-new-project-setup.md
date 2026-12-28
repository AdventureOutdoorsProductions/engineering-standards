# Automate setting up new projects

| | |
|---|---|
| Started | 2026-12-26 |
| Last updated | 2026-12-28 |
| Repo and part path | engineering-standards/ |
| Status | Open |
| PRs | [26](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/26), [27](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/27), [32](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/32), [35](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/35) |
| Thread | Automate setting up new AOP projects |

Summary only. The transcript is mostly about private work, so it is in the private repo's record (rule 5 of [Knowledge Preservation](../../knowledge-preservation.md)).

## What started it

Chris wants a separate, ready place for each capability of the shop, and saw many repeated setup steps that are easy to get wrong. He asked to do one together and automate the rest.

## Context at the time

- Two Claude projects existed, both made by hand. Setup text for the second was written specially for it.
- Claude had not been able to create repositories in the org, so Chris made each one on the GitHub website.
- Templates existed for the README, `CLAUDE.md`, idea brief, handover and discussion record. None covered a Claude project's instructions, and the Forge Bench template named elsewhere had never been added.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Keep every capability in the one AOP project | Dropped | Contexts mix, and Chris finds it hard to know where a thought goes |
| A project only once a capability has active work | Dropped the same morning | A thought needs somewhere to land the moment he has it, and an idle project uses almost none of the plan |
| A project per capability up front, with a clear name and description | Proposed | Chris: "I would just click on that context (project) and keep going" |
| One project per machine | Dropped | Too many places again. The test for sharing one: would one job normally use both? |
| A repository per capability up front | Dropped | Empty repos to look after. One is made with its first file |
| Empty Drive and DAS folders up front | Dropped | The output files standard says no empty mirrors |
| Named project types, so every project of a type is set up the same way | Proposed | Chris asked for it the same day: all bench projects get "the same hooks" |
| Front desk access to every Forge Bench project | Added | Chris: the front desk should have access to any project of that type |
| Access for the front desk only | Not possible today | The setting opens a project to all of Chris's projects, so a bench can opt out |
| Many types from the start | Dropped | Two cover what exists. A new one waits for a real project that fits neither |
| Create Claude projects by script | Not possible today | Anthropic's guide gives only the dialog; no API or command |
| Script that also writes the starter files | Dropped | Claude writes them by PR, so the first change is reviewed |

## Where we landed

Proposed, for Chris to approve: a Claude project per capability up front, a repository with its first file, one setup sheet per project, and one script for the repository. [Project Organization](../../project-organization.md) rule 8 holds the rule and [Set Up a New Project](../../processes-and-procedures/new-project-setup.md) the steps.

**Later the same day**, after PR 26 merged: Chris asked whether the kit has project types. It gave every bench the same template, but named no types. PR 27 proposes two, Forge Bench and Program, with one versioned core block shared by both and a pickup check that shows the core arrived.

**First pilot, 2026-12-26:** Part A worked. The new Forge Bench project loaded its instructions from its sheet and saved its day-one notes, and the front desk could read it. Two things were unclear to Chris: which thing a question meant, and whether he had to start something inside the project before typing. Both are fixed in the procedure and the first message.

**First Program, 2026-12-27:** preparing the first Program that needs its repository from day one showed that the steps assumed the Claude project already exists. The repository-first order is now written down: the thread that prepared the sheet opens the starter pull request, and Chris merges it before the project is created. This is from reading the steps through, not from a run.

**First script run, 2026-12-28:** Chris ran the script on Windows PowerShell 5.1 for the first Program. The preview created nothing, and the real run made the private repository and both labels. The page had missed two things: this repo wasn't on the PC yet, and Windows blocks scripts by default. Both are now preflight checks. Allowing scripts for one window replaced the earlier advice to change the setting for good, because it leaves nothing behind on the PC.

## Open questions and parked ideas

- The first pilot's sheet was written before the core block. It is brought in line after the pilot, together with what the pilot teaches.
- Which benches, if any, opt out of front desk access? Chris decides on the bench list.
- A product that combines several benches may need a third type.

- Can Claude now create private repositories in the org itself? Its current tools say so, but it was not tried, because nothing was to be created yet. If it works in the pilot, the script becomes the fallback.
- The script's DAS folder option has not run on Windows yet. It waits for the first file that belongs on the DAS.

## What it produced

- [Set Up a New Project](../../processes-and-procedures/new-project-setup.md), with its preflight
- [`tools/New-AopRepo.ps1`](../../tools/New-AopRepo.ps1) and [`config.example.psd1`](../../config.example.psd1)
- Templates: [Claude project setup sheet](../../templates/claude-project-template.md), [Forge Bench](../../templates/forge-bench-template.md), [gitignore](../../templates/gitignore-template)
- [Project Organization](../../project-organization.md) v0.2 and v0.3, rule 8
- [Project types](../../processes-and-procedures/new-project-setup.md#project-types) and the [pickup check](../../processes-and-procedures/new-project-setup.md#pickup-check)

## Related records

- Full record with transcript (private): [imagination-forge](https://github.com/AdventureOutdoorsProductions/imagination-forge/blob/main/docs/discussions/2026-12-26-a-place-for-every-bench.md)
- [Keep every Claude on the AOP Way](2026-12-12-keep-every-claude-on-the-aop-way.md)

## Looking back

None yet.

## Transcript

Not applicable: it is in the private record linked above.
