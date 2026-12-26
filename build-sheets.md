# Build Sheets

| | |
|---|---|
| Status | Draft v0.2 |
| Last reviewed | 2026-12-26 |
| Applies to | Every document used at the bench or a machine to make something: cut lists, fabrication sheets, build lists, assembly steps, wiring and print sheets |

## Purpose

A build sheet is what Chris has in hand while making something. Every one has the same three extra sections, always present and always in the same order, so each build starts ready, stays safe, and passes on what was learned last time:

| Section | Question it answers | Required |
|---|---|---|
| **Preflight** | "Am I ready to start?" | Always |
| **Safety** | "What can hurt me, the machine or the work, and how do I prevent it?" | Always; "Not applicable: <reason>" when there is no hazard |
| **Pro Tips** | "What makes this go faster, cleaner or better?" | Always |

This standard applies [The AOP Way](the-aop-way.md) principles 8 (safe by default) and 10 (a preflight before every repeatable process). A build sheet for more than one item is proven by a pilot first ([Pilot and Production Runs](pilot-and-production-runs.md), principle 12).

## Rules

### 1. What counts as a build sheet

Cut lists, fabrication sheets, build lists, bills of materials used at the bench, assembly and wiring steps, print and machine job sheets, and the build section of a device README. If it is open on the bench or the machine while you work, it is a build sheet.

### 2. Sections, in this order

Use the [build sheet template](templates/build-sheet-template.md). Every section is always present, with its heading in this order; an empty one says `None yet.` or `Not applicable: <reason>.` ([Documentation](documentation.md) rule 1).

1. **At a glance:** what it makes, status, version, time, and links to the part folder and directly to each file the build needs, and only those ([Documentation](documentation.md) rule 2).
2. **Safety:** the hazards, the PPE and the rules that apply **during** the work. Check for: power tools or machines (CNC, mill, plasma, laser, saws), heat (soldering, hot glue, printers), fumes or dust, mains voltage, LiPo cells, RF, chemicals (resin, finishes, solvents), sharp edges or heavy parts. If none apply, the section says `Not applicable: <reason>.`
3. **Preflight:** the checklist from the [preflight template](templates/preflight-template.md), or a link to the machine's or process's own preflight plus any checks specific to this build. Safety items in the preflight are **STOP** items ([Preflights](preflights.md)).
4. **The list or steps:** cut list, parts list, steps, settings, whatever the sheet is for.
5. **Pro Tips:** short, specific tips that make the work better: jig and fixture ideas, order of operations, settings that worked, how to hide a seam, what to buy extra of. Each tip is one or two lines.
6. **Checkpoints:** how you know each stage came out right (Expect / Fail / Recover).

### 3. Safety and Preflight are different

The **Preflight** is checked once, **before** starting: guards on, e-stop tested, PPE on hand. The **Safety** section is what stays true **while working**: keep hands clear of the blade path, never leave the laser running unattended, ventilate while the resin cures. A hazard can appear in both.

### 4. Pro Tips grow with every build

- Write Pro Tips from real builds. After a build, add what you wish you had known, in the same PR that records the result.
- Mark a tip that came from a mistake with its lessons-learned entry where there is one.
- Tips that apply to a whole machine or capability move to its [cheat sheet](cheat-sheets.md) (Gotchas) and are linked, not copied.

### 5. Measure from what's on site that day

Every number given to the person doing the work (an operator, a helper, Chris at the bench) is measured from a
reference they can **see or touch on site that day**: the current ground at a marked stake, a laser set at a named
point, the edge of the board, the face of the vise. Never from something that doesn't exist yet, such as a finished
floor or a slab top that will be poured later.

- Name the reference at the top of the sheet, and say how to set it (where the stake goes, what the laser is set to).
- Design files may use another datum. Convert to the site reference on the build sheet, and say how the two relate
  ("finished floor will be 8 in above this").
- Lesson: the climate battery operator brief first gave depths from a future finished floor, which would have had the
  excavator dig 8 in too deep (greenhouse PR 19).

### 6. Where build sheets live

Next to what they build, in the part or device folder: `<part path>/docs/build-sheet.md`, or a clearer name such as `cut-list.md` or `assembly.md` ([Design and Output Files](output-files.md) rule 1). A printable PDF, if needed, is generated from the Markdown and is not committed.

## Checklist for a new build sheet

- [ ] Made from the [template](templates/build-sheet-template.md), in the part or device folder
- [ ] Every section present, in order; empty ones say `None yet.` or `Not applicable: <reason>.`
- [ ] Every file the build needs is linked directly, with no picking from a longer list ([Documentation](documentation.md) rule 2)
- [ ] Safety checked against every hazard in rule 2
- [ ] Preflight (or a link to the machine preflight plus build-specific checks)
- [ ] Pro Tips, with at least the tips known now
- [ ] Checkpoints for each stage
- [ ] Every measurement is from a reference that exists on site that day, named at the top (rule 5)
