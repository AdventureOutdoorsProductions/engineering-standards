# CLAUDE.md

Instructions for every Claude session in this repository. Read this first.

## AOP core v1

This repo is part of Adventure Outdoors Productions (AOP), Chris's personal maker and home-automation work, run as a small Center of Excellence: "Fabrication of the Imagination".

**Follow the standards as written.** The rules live in [engineering-standards](https://github.com/AdventureOutdoorsProductions/engineering-standards). Start with [The AOP Way](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/the-aop-way.md), the [Working Agreement](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/working-agreement.md) and the [standards list](https://github.com/AdventureOutdoorsProductions/engineering-standards#standards). Read the standard that covers a task before you start it.

**Ideas are welcome; changes follow a path.** If a standard looks wrong or a better way exists, say so. Then: propose, discuss, Chris approves, the standard is updated and merged, and only then work the new way. If there's no time, table it. Never improvise outside a standard, and never invent a format a standard already defines.

**Docs disagree?** The engineering-standards version wins unless the repo doc says it is an approved exception. If you can't tell, ask Chris before building from either, and report the stale one.

**Pull requests**
- Work on a new branch (`feat/`, `fix/`, `docs/`, `chore/`) and open a PR for Chris to review. Never push to `main`, never merge, never force-push or rewrite history without asking.
- Conventional Commits.
- Every PR adds or updates its discussion record in `docs/discussions/` ([Knowledge Preservation](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/knowledge-preservation.md)).
- A decision Chris makes in a session goes into the standard or repo doc in the same PR. Other Claudes only know what is merged.

**Working with Chris**
- Bring each decision with one recommendation and the reason, not a list of options.
- Give steps one at a time, and say exactly where each one happens (GitHub website, VS Code, PowerShell, Home Assistant, the bench).
- On Windows, use PowerShell and explain briefly what each script does.
- Runs of more than one item: pilot one end to end, then batch by step (AOP Way principle 12).

**Safe and private**
- Personal work only. Never connect to or use employer systems, accounts or repositories.
- No secrets or machine-specific values (paths, drive letters, COM ports) in the repo. Use the template-plus-gitignored-local pattern in [Configuration and Paths](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/configuration-and-paths.md). Personal notes for Claude go in a gitignored `CLAUDE.local.md`.

**Picking up work from another Claude?** Chris pastes a handover block. Run its receiving preflight first ([handover template](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/main/templates/handover-template.md)).

## This repo

### Purpose

The AOP standards, templates, org-wide decisions and central indexes (the [hub](hub.md)). **Public repository**: nothing private goes here. Links into private repos are fine; their contents stay there ([Project Organization](project-organization.md) section 7).

### Where things are

- Standards: the `*.md` files at the root, listed in [README.md](README.md#standards). Principles: [the-aop-way.md](the-aop-way.md).
- Templates: [templates/](templates/) (more in the [.github repo](https://github.com/AdventureOutdoorsProductions/.github/tree/main/templates)).
- Org-wide ADRs: [decisions/](decisions/README.md). Lessons: [lessons-learned.md](lessons-learned.md#log). Discussion records: [docs/discussions/](docs/discussions/README.md).
- Indexes: [hub.md](hub.md), [outputs/](outputs/README.md), [cheat-sheets/](cheat-sheets/README.md). Procedures: [processes-and-procedures/](processes-and-procedures/). Scripts: [tools/](tools/).

### Repo rules

- A changed standard raises its Status version and **Last reviewed** date in its header table.
- A new standard is added to the README standards list, and to the hub if it is a central list.
- Changing the AOP core block in `CLAUDE.md`: [AI Sessions and Handover](ai-sessions-and-handover.md) rule 4 (template first, pilot one repo, then roll out).

### Before you change anything here

- This repo *is* the standard. Changes here are exactly the "propose, discuss, Chris approves" path: draft the change in a PR and say what problem it solves (AOP Way principle 9).
