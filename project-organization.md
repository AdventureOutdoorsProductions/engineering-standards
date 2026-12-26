# Project Organization

| | |
|---|---|
| Status | Draft v0.3 |
| Last reviewed | 2026-12-26 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org |

## Purpose

Anyone (Chris, family, or an AI agent) should be able to open any AOP repository and find the purpose, the current state, the design reasoning and the test evidence in the same places every time.

## Rules

### 1. One repository per long-lived system

- A repository holds one system or platform with its own lifecycle (Greenhouse, DustX, MeshCore Hilltop).
- Org-wide material lives in shared repos: `engineering-standards` (how we work), `portfolio` (catalog of projects), `.github` (org profile).
- A component reused across systems (for example a generic Zigbee sensor platform) gets its own repo once a **second** system depends on it. Until then it lives in the first system's repo. *(Proposed; avoids splitting too early.)*

### 2. Organize by system, not by technology

Top-level folders are functional systems, named for what they do and with durable names, not implementation details. Greenhouse example:

```
greenhouse/
├── README.md               Purpose, systems, status
├── docs/                   Charter, AI agent instructions, cross-cutting docs
├── architecture/           How the systems fit together
├── climate-battery/        A physical system
├── automation/             Home Assistant integration
├── zigbee-devices/         Device family
├── ai-observation/
├── hardware/  bom/         Shared hardware and bills of materials
├── research/               Background reading, comparisons, notes
└── lessons-learned/
```

- Every folder has a `README.md` saying what belongs in it. An empty README is acceptable as a placeholder, but fill it before adding the folder's first real content.

### 3. Standard layout for a buildable device

Each physical device or firmware project uses the same subfolders. This is the `zigbee-devices/xiao-c5-temp-sensor/` layout:

```
<device-name>/
├── README.md         What it is, status, how to build and flash, current version
├── docs/             Design notes, decisions, wiring, bring-up log
├── fw/               Firmware project (one ESP-IDF project root)
├── hardware/         Schematics, wiring diagrams, enclosure and CAD
├── images/           Photos of the build
└── test-results/     Checkpoint results, soak tests, calibration data
```

- `fw/` is a self-contained ESP-IDF project root (it can be opened alone in VS Code). See [Firmware and Software](firmware-and-software.md).
- Device names describe the board and function: `<board>-<function>`, lowercase with hyphens, for example `xiao-c5-temp-sensor`. Full naming rules: [Naming Conventions](naming-conventions.md).

### 4. Experiments and learning projects are separated

- Code copied from vendor examples to learn from goes in a `*-learning/` folder (for example `zigbee-devices/zigbee-learning/`), never mixed into a device project.
- A learning project keeps a short README note: where it was copied from, which version, and what was learned.
- When an experiment proves something, record the result in the device's `docs/` or in `lessons-learned/`, then build the device project from a clean copy.

### 5. Every repository has these files

| File | Contents |
|---|---|
| `README.md` | Purpose, major parts, status (Idea, Research, Design, Prototype, Active, Retired) |
| `CLAUDE.md` | Entry point for every Claude session: the AOP core block plus this repo's pointers, from [the template](templates/claude-md-template.md) ([AI Sessions and Handover](ai-sessions-and-handover.md)) |
| `docs/project-charter.md` | Vision, objectives, principles (system repos only) |
| `docs/ai-agent-instructions.md` | Rules for AI agents, from [the template](templates/ai-agent-instructions-template.md) |
| `.gitignore` | See [Version Control Practices](version-control-practices.md) |
| Local setup | README section listing every local setting; see [Configuration and Paths](configuration-and-paths.md) |

### 6. Where documents live

- **GitHub Markdown** is the source of truth for technical documentation.
- **Google Drive** holds drafts, spreadsheets, media and family-editable documents. When a Drive document becomes authoritative, link it from the repo README.
- **Google Keep** is quick capture only. Move anything worth keeping into a repo or Drive.

### 7. One hub for every central list

- Every central index (outputs, cheat sheets, capabilities, processes, preflights, decisions, lessons learned, device lists) is linked from the [AOP Hub](hub.md), the org's list of lists.
- A PR that creates, renames or removes a central list updates the hub in the same PR, or with a one-line PR here when the list lives in another repo.
- The hub never links to something that does not exist yet or has no entries. It shows **Coming soon** with no link, and the PR that adds the first entry adds the link.
- The org's member-only front page on GitHub links to the hub, so it is one click from the org page.
- **Lists may be public; what they point to stays private.** This repository is public, so anyone can read the hub and the lists, but links into private repositories open only for people Chris has given access. Keep the files themselves in private repositories, and write link text and descriptions so they reveal no secrets: no design details, settings, personal information or anything Chris calls secret sauce. Name the thing; the details stay behind the link.

### 8. A place for every capability, a repository when it has files

*(Added 2026-12-26. Problem it solves: a new thought about a capability had nowhere to go until a project and its repositories were set up first.)*

- Every Claude project has a **type**, and all projects of a type are set up the same way. There are two: **Forge Bench** (a capability of the shop) and **Program** (a long-running effort with its own goals). A new type is added only when a real project fits neither. The types are defined in [Set Up a New Project](processes-and-procedures/new-project-setup.md#project-types).
- Each capability of the shop gets its own **Claude project** up front, named `<Capability> Forge Bench`, with a one-line description. Keep them broad enough that it is obvious where a thought belongs. The test for sharing one: would one job normally use both?
- The main AOP project is the **front desk**: it takes ideas that span capabilities or have no obvious home, and passes them on. It has access to every Forge Bench project, except one whose setup sheet turns access off with a reason.
- A capability gets its **own repository** when it has a first file to keep that has no home in an existing repo. Until then its plans live with the other capability pages. Rule 1 still decides what a repository holds.
- Google Drive and DAS folders come with the first file that belongs there ([Design and Output Files](output-files.md) rule 1).
- Steps, script and templates: [Set Up a New Project](processes-and-procedures/new-project-setup.md).
