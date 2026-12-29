# Cheat Sheets

| | |
|---|---|
| Status | Draft v0.3 |
| Last reviewed | 2026-12-29 |
| Applies to | Every AOP capability, in every repository |

## Purpose

A cheat sheet is a one-page quick reference. It answers "how do I do that again?" or "how do I fix this?" in seconds, so coming back after months is fast. There are three kinds:

| Kind | Covers | Example |
|---|---|---|
| **Capability** | A technology or tool Chris uses | ESP-IDF Zigbee firmware, ESPHome, MeshCore, Git pull requests, the Onefinity CNC |
| **Process** | A repeatable process or procedure, in short form | Flashing and joining a Zigbee end device, adding a new ESPHome node |
| **Troubleshooting** | Symptoms, causes and fixes | Zigbee device won't join, VS Code changed `.vscode` files | This standard applies [The AOP Way](the-aop-way.md) principle 11.

## How it relates to the other documents

| Document | Question it answers | Length |
|---|---|---|
| [Preflight](preflights.md) | "Am I ready to start?" | A short checklist |
| **Cheat sheet** | "How do I do X again?" | One page |
| Procedure or guide | "What are all the steps, and why?" | As long as needed |

A cheat sheet **links** to its preflight and procedure; it does not copy them. When a value changes (a version, a pin, a port), the preflight, cheat sheet and procedure change in the same PR.

## Rules

### 1. When one is required

- Every **capability** has one. Adding a new capability is not done until its cheat sheet exists and is listed in the [index](cheat-sheets/README.md) ([Working Agreement](working-agreement.md) definition of done).
- A **process** or **troubleshooting** cheat sheet is added when the full procedure or the lessons are too long to scan quickly. A capability cheat sheet links to them.
- One page each. If it no longer fits, split it.

### 2. What it holds

Use the [cheat sheet template](templates/cheat-sheet-template.md). Capability and process cheat sheets hold, in order:

1. **What it is:** one line, plus links to the preflight, procedure, ADRs and [approved language](approved-languages.md).
2. **Key facts:** pinned versions, pins, ports, channels, addresses (never secrets or machine-specific values, see [Configuration and Paths](configuration-and-paths.md)).
3. **Common tasks:** the 5 to 15 things done most often, each with exactly **where** it happens (VS Code terminal, PowerShell, Home Assistant, the bench) and the command or action.
4. **Gotchas:** the mistakes that cost time before, each linked to its lessons-learned entry where there is one.
5. **If stuck:** how to get back to known-good, and where to look next.
6. **Last verified:** the date it was last used for real.

A troubleshooting cheat sheet replaces Common tasks and Gotchas with one table: **Symptom | Likely cause | Check | Fix**, most common first, with lessons-learned links.

### 3. Where it lives and how it is named

- **In the repository that owns the capability**, in a `cheat-sheets/` folder at the repo root: for example `zigbee-devices/cheat-sheets/esp-idf-zigbee.md`.
- **Org-wide capabilities** (Git, GitHub, PowerShell, VS Code) live in [`engineering-standards/cheat-sheets/`](cheat-sheets/README.md).
- File name: lowercase kebab-case. Capability: `<capability>.md`. Process: `<process>.md`. Troubleshooting: `troubleshoot-<topic>.md`. No dates or versions in the name; those go inside.

### 4. One index

[`cheat-sheets/README.md`](cheat-sheets/README.md) in this repository lists **every** cheat sheet in the org by kind, with a link, its repo and its last-verified date, and links to every preflight. A PR that adds, renames or removes a cheat sheet in another repo comes with a one-line PR here to update the index.

### 5. Keep it current

- Whenever you had to look something up that the cheat sheet should have had, add it in the next PR.
- Version upgrades (principle 7) update the cheat sheet's key facts in the same PR.
- If the cheat sheet is printed or posted anywhere, a change to it also follows [Printed and Posted Copies](printed-and-posted-copies.md).
- Update **Last verified** after real use. Older than 6 months means read it with suspicion and correct it on the next use.
