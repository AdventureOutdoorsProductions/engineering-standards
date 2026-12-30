# Engineering Standards

## Purpose

This repository contains the standards, conventions, templates, and engineering practices used throughout Adventure Outdoors Productions.

The goal is not bureaucracy, but consistency. Standards help projects remain understandable, maintainable, transferable, and reusable over time.

---

## Start here

- **[AOP Hub](hub.md)**: the list of lists. Bookmark this one.
- **[The AOP Way](the-aop-way.md)**: the sixteen guiding principles (draft)
- **[Working Agreement](working-agreement.md)**: how Chris and Claude work together (draft)
- **[Decision records](decisions/README.md)**: ADRs for org-wide decisions
- **[Cheat sheet index](cheat-sheets/README.md)**: every AOP cheat sheet, with search
- **[Language index](languages/README.md)**: the approved words for each capability
- **[Output index](outputs/README.md)**: every file to print, cut or flash, newest first, with search

Templates (idea brief, decision record, test plan, README, issues, PR) live in the [.github repository](https://github.com/AdventureOutdoorsProductions/.github).

---

## Standards

- [Naming conventions](naming-conventions.md) (draft)
- [Project organization](project-organization.md) (draft)
- [Documentation](documentation.md) (draft): patterned documents keep every section, in order, even when empty; guides link straight to the exact files they mention
- [Hardware documentation and BOM](hardware-documentation.md) (draft)
- CAD and design files
- [Firmware and software](firmware-and-software.md) (draft)
- [Version control practices](version-control-practices.md) (draft)
- [Configuration and paths](configuration-and-paths.md) (draft)
- [CI and repository security](ci-and-repo-security.md) (draft)
- [Design and output files](output-files.md) (draft): where every model, CAD source, machine file, firmware image and PDF lives (GitHub, Google Drive, DAS), how folders and files are named, and the [index](outputs/README.md)
- [Knowledge preservation](knowledge-preservation.md) (draft): every repo keeps a discussion record (summary and verbatim transcript) of how the work came about, in `docs/discussions/`
- [Lessons learned](lessons-learned.md) (draft)
- [Preflights](preflights.md) (draft): a short checklist before every repeatable process
- [Photos and drawings from Chris](photo-intake.md) (draft): how "for Claude" email photos and hand drawings get into the right repo folder, named, and linked to what they drove
- [Build sheets](build-sheets.md) (draft): every cut list, fabrication sheet and build list has Safety, Preflight and Pro Tips sections
- [Pilot and production runs](pilot-and-production-runs.md) (draft): pilot one item end to end, tune, pilot again if needed, then run the batch one step at a time; compare total cost, and keep backups ready when the pilot can't match the install
- [Cheat sheets](cheat-sheets.md) (draft): a one-page quick reference for every capability
- [Printed and posted copies](printed-and-posted-copies.md) (draft): every wall card, label, plaque and laminated sheet is listed next to its source, and a change to the source reminds Chris to replace it
- [Lifecycle governance](lifecycle-governance.md) (draft): when a system keeps track of many things, one page says where their facts live and how each thing is added, changed, replaced, stored and retired
- [Approved languages](approved-languages.md) (draft): one agreed vocabulary per capability, used in docs, diagrams and conversation; languages in [languages/](languages/README.md)
- [AI sessions and handover](ai-sessions-and-handover.md) (draft): a `CLAUDE.md` in every repo, decisions merged before other Claudes can know them, and a paste-ready handover block when work moves between Claude surfaces; which Claude role gets which work, today's tool for each, and how to switch tools
- Project lifecycle management (summarized in [The AOP Way](the-aop-way.md) principle 1)

Procedures: [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md), [GitHub repository settings](processes-and-procedures/github-repo-settings.md) (owner-only steps), [Set up a new project](processes-and-procedures/new-project-setup.md)

---

## Guiding Principles

- Simplicity over complexity
- Documentation over memory
- Reusable knowledge over one-time solutions
- Engineering before experimentation
- Long-term maintainability
- Continuous learning and improvement
- A stated need before changing what works
- A preflight before every repeatable process
- A cheat sheet for every capability
- An approved language for every capability
- Easy to find, safe to change
- What's on the wall matches what we do
- Govern things from cradle to grave

How these become day-to-day practice: [The AOP Way](the-aop-way.md).

---

## Local setup

Only needed to run the scripts in [tools/](tools/). Nothing machine-specific is committed.

| Setting | Where it lives | Template | What it is |
|---|---|---|---|
| `GitHubLogin` | `config.local.psd1` (git-ignored) | [`config.example.psd1`](config.example.psd1) | The personal GitHub account the scripts may use |
| `DasRoot` | `config.local.psd1` | same | The `AOP-Engineering` folder on the DAS, as this PC sees it (optional) |

1. **In File Explorer**, copy `config.example.psd1` to `config.local.psd1` in the repo root.
2. **In VS Code**, open `config.local.psd1` and fill in the values.

---

## Status

This repository is being developed alongside the Adventure Outdoors Productions portfolio and project ecosystem.

Standards will evolve as projects grow and lessons are learned.

---

*"Fabrication of the Imagination"*
