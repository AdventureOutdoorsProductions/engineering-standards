<!--
CLAUDE.md template. Copy everything below the "Copy from here" line to
<repo>/CLAUDE.md. Standard: engineering-standards/ai-sessions-and-handover.md

- The "AOP core" part is the same in every repo. Copy it exactly; never edit
  it in a single repo. Changes go through the standard's rule 4 (update this
  template, raise the version, pilot one repo, then roll out).
- Fill in the "This repo" part. Keep every heading, in order. If a section has
  nothing yet, write "None yet." or "Not applicable: <reason>." (Documentation
  standard, rule 1). Delete this comment and every <placeholder>.
- Link, don't copy. Keep the whole file under about 80 lines.
- Public repos: nothing private (no home details, other people's names,
  employer name, or design details Chris treats as secret sauce).
-->

<!-- Copy from here -->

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

<One or two sentences: what this repo is for. Visibility: public or private.>

### Where things are

<The main folders, one line each, and the index files: README, docs/discussions/, decisions/, lessons-learned/.>

### Repo rules

<Anything special here, as links: repo ADRs, naming rules, docs/ai-agent-instructions.md, CI checks that must pass, build or test commands. "None yet." if nothing beyond AOP core.>

### Before you change anything here

<The one or two things a new session most often gets wrong in this repo, as links. "None yet." until one is found.>
