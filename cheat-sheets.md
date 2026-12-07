# Cheat Sheets

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-07 |
| Applies to | Every AOP capability, in every repository |

## Purpose

A cheat sheet is a one-page quick reference for a **capability**: something Chris does, such as ESP-IDF Zigbee firmware, ESPHome nodes, MeshCore radios, Git pull requests or the Onefinity CNC. It answers "how do I do that again?" in seconds, so coming back after months is fast. This standard applies [The AOP Way](the-aop-way.md) principle 11.

## How it relates to the other documents

| Document | Question it answers | Length |
|---|---|---|
| [Preflight](preflights.md) | "Am I ready to start?" | A short checklist |
| **Cheat sheet** | "How do I do X again?" | One page |
| Procedure or guide | "What are all the steps, and why?" | As long as needed |

A cheat sheet **links** to its preflight and procedure; it does not copy them. When a value changes (a version, a pin, a port), the preflight, cheat sheet and procedure change in the same PR.

## Rules

### 1. Every capability has one

- Adding a new capability is not done until its cheat sheet exists and is listed in the [index](cheat-sheets/README.md) ([Working Agreement](working-agreement.md) definition of done).
- One cheat sheet per capability. If it no longer fits on one page, split the capability.

### 2. What it holds

Use the [cheat sheet template](templates/cheat-sheet-template.md). In order:

1. **What it is:** one line, plus links to the preflight, procedure and ADRs.
2. **Key facts:** pinned versions, pins, ports, channels, addresses (never secrets or machine-specific values, see [Configuration and Paths](configuration-and-paths.md)).
3. **Common tasks:** the 5 to 15 things done most often, each with exactly **where** it happens (VS Code terminal, PowerShell, Home Assistant, the bench) and the command or action.
4. **Gotchas:** the mistakes that cost time before, each linked to its lessons-learned entry where there is one.
5. **If stuck:** how to get back to known-good, and where to look next.
6. **Last verified:** the date it was last used for real.

### 3. Where it lives and how it is named

- **In the repository that owns the capability**, in a `cheat-sheets/` folder at the repo root: for example `zigbee-devices/cheat-sheets/esp-idf-zigbee.md`.
- **Org-wide capabilities** (Git, GitHub, PowerShell, VS Code) live in [`engineering-standards/cheat-sheets/`](cheat-sheets/README.md).
- File name: the capability in lowercase kebab-case, `<capability>.md`. No dates or versions in the name; those go inside.

### 4. One index

[`cheat-sheets/README.md`](cheat-sheets/README.md) in this repository lists **every** cheat sheet in the org, with a link, its repo and its last-verified date. A PR that adds, renames or removes a cheat sheet in another repo comes with a one-line PR here to update the index.

### 5. Keep it current

- Whenever you had to look something up that the cheat sheet should have had, add it in the next PR.
- Version upgrades (principle 7) update the cheat sheet's key facts in the same PR.
- Update **Last verified** after real use. Older than 6 months means read it with suspicion and correct it on the next use.
