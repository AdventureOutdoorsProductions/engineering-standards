# Pilot and Production Runs

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-12 |
| Applies to | Every process done to more than one item: probe and cable prep, board flashing and registering, printing, cutting, machining, labeling, assembly, installs |
| Works with | [Preflights](preflights.md), [Build sheets](build-sheets.md), [Lessons learned](lessons-learned.md), [Cheat sheets](cheat-sheets.md) |

## Purpose

This is how Chris makes any process efficient. In his words (2026-12-12):

> I am even prepared that after the first end to end test, if there is enough tuning to do, that we update the process and do another end to end before doing all steps of something. The more iterations that will be done (and more quality/cost/time that could be lost), the more times an end to end process refinement test may need to be done, before the "production run". This is how I do this.

A pilot finds the problems in a process while they cost one item. A production run batched by step then gives flow and no context switching. Doing it the other way round (all 20 items through step 1 before anyone has seen step 4) means a mistake found late is a mistake made 20 times, with the materials already spent.

This standard applies [The AOP Way](the-aop-way.md) principle 12. It is principle 3 (proven path first, change one thing at a time) applied to a process instead of a design.

## Rules

### 1. Pilot one item end to end first

Before doing any step for the batch, take **one** item through **every** step of the process, end to end, the way the production run will do it: same tools, same materials, same order, same documents (for example, print its label from the real list, not a test string).

The pilot is the process's test. Its questions:

- Does every step work, in this order?
- Are the sizes, settings, quantities and lists right?
- Does the output of each step suit the next step (does the label fit after the shrink, is the ROM ID readable once the probe is labeled)?
- Where did it slow down, and what would a jig, a list or a different order fix?

### 2. Tune the process, then pilot again if the tuning was significant

After the pilot, update the process (the build sheet, procedure or cheat sheet) with what it taught.

- **Small tuning** (a tip, a clearer wording, a tool laid out differently): update the document and go to the production run.
- **Significant tuning** (a step added, removed or reordered; a size, setting or material changed; a step that failed): update the process and run **another end-to-end pilot** on the updated process before the production run.
- Keep going until a pilot passes with only small tuning. Change one thing at a time between pilots where you can, so you know what fixed it.

### 3. Scale the pilots to the stakes

The more items in the run, and the more quality, cost or time that could be lost, the more end-to-end refinement pilots may be warranted before the production run.

| The run | Pilots, as a guide |
|---|---|
| A few items, cheap materials, easy to redo | One pilot, often enough |
| Many items, or a step that is slow to redo | Pilot, tune, and pilot again after any significant tuning |
| Expensive or scarce materials, buried or installed work, machine time, or anything that is hard or impossible to redo | As many pilots as it takes until one passes with only small tuning |

This is a guide, not a cap. Chris decides when the process is ready for production.

### 4. Don't consume materials for the batch before the pilot proves the process

Prepare materials for **one** item for the pilot. Don't cut all the heat-shrink, print every label, cut all the stock or load a whole sheet until a pilot has shown that the steps, sizes and order are right. Materials prepared before then are a bet on an unproven process.

### 5. Then run production batched by step

Once the process is proven, do the same step for every item, then move the whole batch to the next step:

- Same tools, settings and attention for one step at a time, so there is flow and no context switching.
- Set up once per step, not once per item.
- Check the batch at the end of each step before moving it on (the step's checkpoint), so a problem is caught before the next step builds on it.

If the production run turns up something the pilot missed, stop the batch at the current step, fix the process, and decide whether the items already done need rework before going on.

### 6. Receiving QC is its own process

Checking incoming parts (count, damage, spec, does each one work) is a separate process from production processing. Do it separately, before the production run, when it is warranted: new or unknown suppliers, parts that are hard to replace once installed, or a batch where one bad part would cost more than the check. A receiving check can have its own pilot, preflight and cheat sheet like any other process.

### 7. Record the pilot

The process document (build sheet, procedure or README) records its pilots so the next run knows the process is proven:

- In the **Preflight**, a check: *Process piloted end to end since its last significant change?* Expected: yes, with the date. If not: **STOP**, run a pilot first.
- In **Pro Tips**, what the pilot taught, one or two lines each.
- If a pilot exposed a gap that would have cost time, material or a tool across the batch, also write a [lessons-learned](lessons-learned.md) entry.

## Examples

### Preparing 20 DS18B20 probes (climate battery, 2026-12-12)

The process: shrink, print labels from the list, label by matching length, then register ROM IDs.

1. **Pilot:** one probe through all four steps: cut one piece of heat-shrink and shrink it, print that probe's label from the list, label it by matching its length, and register its ROM ID.
2. **Tune:** adjust sizes, the label layout or the order from what the pilot showed. If the tuning was significant, pilot one more probe through the updated process.
3. **Production run, by step:** shrink all 20, then print all labels, then label all 20 by matching length, then register all 20 ROM IDs.
4. **Receiving QC** of the probes (do they all read, is each the length it says), when warranted, is done separately and is not part of this run.

## Checklist for a run of more than one item

- [ ] Receiving QC done separately, if warranted
- [ ] Materials prepared for one item only
- [ ] Pilot: one item through every step, end to end
- [ ] Process updated from the pilot
- [ ] Another pilot run if the tuning was significant (repeat as the stakes warrant)
- [ ] Production run, batched by step, checking the batch at the end of each step
- [ ] Process document, Pro Tips and preflight updated with what the run taught
