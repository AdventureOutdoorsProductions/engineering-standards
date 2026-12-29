# Preflights

| | |
|---|---|
| Status | Draft v0.2 |
| Last reviewed | 2026-12-29 |
| Applies to | Every repeatable AOP process: firmware, bench tests, Home Assistant, radio, shop machines |

## Purpose

A preflight is a short checklist run **before** a repeatable process starts. It confirms that the tools, versions, hardware, materials and safety gear are in the state the process expects, so Chris can come back to work he hasn't done in months and still get a safe, quality result on the first try.

This standard applies [The AOP Way](the-aop-way.md) principle 10. A preflight is not the procedure and not the test plan:

| | Preflight | Procedure | Checkpoints ([test plan][test-plan]) |
|---|---|---|---|
| When | Before you start | While you work | After each stage |
| Question | "Am I ready to start?" | "What do I do next?" | "Did that stage work?" |
| Changes anything? | No, look only | Yes | No |

## Rules

### 1. Which processes need one

- **Every repeatable process that is done less than about once a month.** Frequent tasks can run from memory, but the preflight still exists for the day they aren't frequent.
- **Every safety-critical process, however often it is done:** shop machines, mains wiring, LiPo charging, RF transmitting. These are marked **Safety-critical**, and the preflight runs every time.
- A one-off experiment does not need one. The second time it is done, it does.

### 2. Format

Every preflight uses the [preflight template](templates/preflight-template.md):

| Part | What it says |
|---|---|
| Purpose | One sentence: what this preflight protects. |
| When to run | Every session, or which events trigger it (a tool upgrade, a new board, more than N weeks away). |
| Time | About how long it takes. Aim for under 5 minutes. |
| Last verified | The date of the last real run that used it, and what it was run for. |
| Checks | A numbered table: **Check** (what to look at, and exactly where), **Expected** (the exact value or state), **If not** (**STOP** or **Fix**, and how). |
| Recovery | How to get back to a known-good state if the process goes wrong partway through. |

Ordering of the checks:

1. **Safety first:** PPE, guards, e-stop, power, antenna.
2. **Hardware and materials:** the right board, cable, bit, stock and workholding.
3. **Tools and versions:** the exact pinned versions the process was written for.
4. **Repository and config state:** branch, pulled, clean, local config present.
5. **The target system:** Home Assistant up, coordinator online, machine homed.

### 3. Look, don't touch

A check observes; it does not change anything. If the only way to read a value would change it (for example, clicking a VS Code status-bar item rewrites project settings, see [LL-0001](lessons-learned.md#ll-0001-idfsavescope-does-not-keep-idfcurrentsetup-out-of-the-repo)), the check says **read only, do not click** and names a read-only way to confirm it. Fixes happen deliberately in the **If not** column, and the check is run again afterwards.

### 4. STOP means stop

- **STOP:** do not start the process until this is fixed. Every safety item is a STOP, and so is anything that can destroy material, tools or hardware, or leak a secret.
- **Fix:** correct it using the step given, run the check again, and continue.
- A safety-critical preflight is never skipped or shortened, no matter how familiar the job feels.

### 5. Where preflights live

- **At the top of the process document or project README**, under a heading named exactly `## Preflight`, directly after the status table. It is the first thing read when coming back.
- One preflight per process. When several processes share checks (for example, every ESP-IDF firmware project), the shared preflight lives in the org-wide procedure in this repository and the project README links to it, adding only its own project-specific checks.
- **Build sheets** (cut lists, fabrication sheets, build lists) put the Safety section first, then the Preflight, then the list, then Pro Tips, every section always present ([Build Sheets](build-sheets.md)).
- **Shop machines:** the Markdown in the repository is the source of truth. A printed copy, showing its **Last verified** date, is kept at the machine. When the Markdown changes, replace the printed copy as in [Printed and Posted Copies](printed-and-posted-copies.md).

### 6. How preflights stay current

A preflight is only useful if it is true today.

- **After every run, ask: did the preflight miss anything, or say anything wrong?** If yes, fix it in the next PR, even if it was a small surprise.
- **If the gap cost time, material, a tool or could have hurt someone**, also write a [lessons-learned](lessons-learned.md) entry. Its **Prevention** field links the preflight change.
- **Version upgrades** ([The AOP Way](the-aop-way.md) principle 7): the PR that changes a pinned version also changes the preflight's **Expected** value. An upgrade PR without that change is incomplete.
- **Update Last verified** whenever a real run passes with the preflight as written.
- **Stale preflights:** if Last verified is more than 6 months old, run it slowly, as a walk-through, and correct it before relying on it.

## Examples

### ESP-IDF firmware (XIAO ESP32-C5 Zigbee)

The firmware preflight is being added to the [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md) and the greenhouse temperature sensor README alongside the temp sensor v1.1 work. Its kinds of checks show how the format applies:

- **Read only, do not click:** the VS Code status bar shows ESP-IDF v6.1.1, target `esp32c5`, and the expected COM port (rule 3).
- **Hardware:** the antenna is attached and snapped flat (Workflow section 0). This is a STOP.
- **Repository state:** on the right branch, pulled, `git status` clean, with no `.vscode` changes.
- **Target system:** Home Assistant and ZHA are online.
- **Recovery:** the download-mode button sequence is known before flashing.

### Onefinity Elite CNC with ATC and vacuum table (future, safety-critical)

Not written yet. It is the reference case for a **safety-critical** preflight, because skipping a check can injure someone, ruin stock or break bits. When it is written, it will cover at least: PPE and e-stop, workholding and vacuum hold-down, tool table and ATC pockets matching the job, bit condition, dust collection, homing and work zero, and an air cut or a safe start height. It gets a printed copy at the machine (rule 5).

## Adoption

Each existing process gains a `## Preflight` section the next time it is run or edited, not all at once (principle 9: a stated need drives change). Current candidates:

- [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md): in progress with the temp sensor v1.1 work
- [GitHub repository settings](processes-and-procedures/github-repo-settings.md)
- esphome-devices: device builder workflow and upgrading ESPHome
- meshcore: node and repeater setup guides
- ham-shack: HamClock display setup

[test-plan]: https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/test-plan.md
