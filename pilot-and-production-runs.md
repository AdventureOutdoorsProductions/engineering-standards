# Pilot and Production Runs

| | |
|---|---|
| Status | Draft v0.2 |
| Last reviewed | 2026-12-17 |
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

### 8. Compare total cost before choosing a method

Don't drop a method just because it costs more and a cheaper way exists. In Chris's words (2026-12-17, typos fixed):

> dont just discount a method or solution, just because it is pricy and I "can" do it another way much cheaper. but do a quick estimation of time at task and quality/performance of results with both methods before deciding.

For each option, quickly estimate:

- **Time:** time per item times the number of items, plus any extra day of rentals, machines or helpers it could cost.
- **Quality and performance:** how well the result works, and how sure we are it will work in the real install.
- **Price:** parts and materials.

Pick on the total, not on the price of the parts alone.

### 9. When the pilot can't match the install, have a backup or two ready

Sometimes a pilot can't be run the way the item will really be installed: the parts are too expensive to tie up, or the real conditions (tension, fit-up at final spacing, weather, depth) only exist on site. Then a passing pilot proves less than it seems. In Chris's words (2026-12-17, typos fixed):

> if we cant pre validate a process to its entirety like what will be installed, then we need a backup or two. And if timing and rentals/labor are involved, I would say to even have the backups bought and on hand, and be ready to shift to the backup option.

1. **Say what the pilot can't match.** Write down where the pilot differs from the real install.
2. **Pick the best method you can pilot,** and pilot it as far as you can.
3. **Plan 1 or 2 backup methods.** Compare them the same way (rule 8).
4. **When timing, rentals or labor are involved, have the backups bought and on hand.** Buy them where unused parts can be returned.
5. **Test early, decide fast.** As soon as the install has something set up to test on, quickly test the primary method and the planned backup there. If the primary doesn't work, make a quick decision on whether to pivot to the backup.

Record the backup in the process document: a preflight check that it is on hand (the [build sheet template](templates/build-sheet-template.md) row 5), and what the on-site test showed in **Pro Tips**.

## Examples

### Preparing 20 DS18B20 probes (climate battery, 2026-12-12)

The process: shrink, print labels from the list, label by matching length, then register ROM IDs.

1. **Pilot:** one probe through all four steps: cut one piece of heat-shrink and shrink it, print that probe's label from the list, label it by matching its length, and register its ROM ID.
2. **Tune:** adjust sizes, the label layout or the order from what the pilot showed. If the tuning was significant, pilot one more probe through the updated process.
3. **Production run, by step:** shrink all 20, then print all labels, then label all 20 by matching length, then register all 20 ROM IDs.
4. **Receiving QC** of the probes (do they all read, is each the length it says), when warranted, is done separately and is not part of this run.

### Climate battery lateral joints (2026-12-16)

The method: press-fit each 4" lateral into a hole in the 8" header, plus screws.

1. **Pilot:** the joint passed a small bench pilot (greenhouse PR 39).
2. **What the pilot couldn't match:** the 8" pipe is about $200 a stick, so the pilot couldn't set two headers at their final spacing. In the pit, the cold 4" pipe was under real tension between the two placed headers, and the press-fit didn't hold. The conclusions from the small pilot were false for the real install.
3. **Recovery:** universal adapters (NDS H1241, about $10 each, $400 in all) had been ruled out on price. Chris drove to 4 stores at night to buy them and fitted them late into the night. They took about 2 minutes per lateral, against 30 to 40 minutes for the press-fit, and saved an extra day of excavator and labor.
4. **What rules 8 and 9 would have changed:** comparing total time would have favored the adapters; failing that, having them on hand as the planned backup and testing one joint as soon as the first headers were placed would have made the pivot a quick decision on site, not a night drive.

## Checklist for a run of more than one item

- [ ] Receiving QC done separately, if warranted
- [ ] Methods compared on total cost: time per item times count, quality and performance, price
- [ ] If the pilot can't match the install: what differs is written down, 1 or 2 backups planned, and bought and on hand when timing, rentals or labor are involved
- [ ] Materials prepared for one item only
- [ ] Pilot: one item through every step, end to end
- [ ] Process updated from the pilot
- [ ] Another pilot run if the tuning was significant (repeat as the stakes warrant)
- [ ] If the pilot couldn't match the install: primary and backup tested quickly at the first setup, pivot decided
- [ ] Production run, batched by step, checking the batch at the end of each step
- [ ] Process document, Pro Tips and preflight updated with what the run taught
