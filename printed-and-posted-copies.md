# Printed and Posted Copies

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-29 |
| Applies to | Anything taken from an AOP document or setting that lives outside its repo: wall cards, checklists, labels, plaques, laminated sheets, build packages, and files shared or published somewhere else |
| Works with | [Cheat sheets](cheat-sheets.md), [Preflights](preflights.md), [Design and output files](output-files.md), [Working Agreement](working-agreement.md) section 5 |

## Purpose

In Chris's words (2026-12-29): "when a process change or other change happens that should update a printed and/or published things, there should be a maintenance effort to quickly address and get the updated info where it needs to be."

A repo updates itself when a PR merges. The card on the wall doesn't. This standard makes sure that whoever makes the change finds out, at that moment, which copies are now wrong, and that Chris gets a reminder with everything needed to replace them. It applies [The AOP Way](the-aop-way.md) principle 15.

A **copy** is one printed, engraved, stuck-on, laminated or published item. Its **source** is the document, file or setting it was made from.

## Rules

### 1. Every copy is listed next to its source

Claude can only remind Chris about copies that are written down. The list sits with the source, so anyone changing the source sees it.

- The list is a section named exactly `## Printed and posted copies`, in the source document, or in the README of the folder that makes the printed file. If the source is a setting with no document, use the cheat sheet that covers it.
- One row per place, because each place is replaced separately:

| Copy | Where | Shows | Version there | State |
|---|---|---|---|---|
| Wall card, laminated | Beside the front door switch | What each button does | v0.2.0 | Reprint due since 2026-12-29 |
| Wall card, laminated | Beside the kitchen switch | What each button does | v0.3.0 | Current |

*(Example rows, not a real record.)*

- **Shows** names the facts on the copy, such as steps, a warning, a button map, a phone number or an address. Those are the words a later search has to find. Never put a secret in it: write "guest Wi-Fi password", not the password.
- **Version there** is the version on the wall, not the newest one. For something with no version, such as a small label, use the date it was made.
- **State** is `Current`, `Reprint due since <date>`, or `Removed <date>`.
- **Public repos:** name the place in general terms and leave out anything private ([Knowledge Preservation](knowledge-preservation.md) rule 5).
- One-time items that are used up with the job, such as a cut list for one build, don't need a row once the job is done.

### 2. A new copy is listed when it goes up

- When Claude makes something meant to be printed, posted or published, it adds the section in the same PR. Until something is up, the section says `None yet.`
- When Chris says something is up, Claude adds its row. "I hung the button card by the front door" is enough.
- **Version and date stamp at the bottom.** Every printout of any kind that is **6 inches or larger on its longest side**, including every 8.5 x 11 sheet, has one, for example `Version 0.3.0, 2026-12-29`. If a page is cut into several cards, each card has its own. Add a QR code or short link to the source where there is room. Then anyone standing in front of it can check whether it is current.
- **Smaller items** get the stamp when there is room for it, such as a cut-out wall card. Small labels don't need one: their row in the list does the job.

### 3. Every change asks: is this printed or posted anywhere?

This covers any change to a process, step, warning, setting, name or number, including one made straight on a server, at a machine or by hand. Before calling the change done, Claude:

1. Reads the `Printed and posted copies` section of everything it changed.
2. Searches the AOP repos it can reach for the changed fact in other lists, because one fact can be on several copies. It says so if there are repos it could not search.
3. For each copy that is now wrong, updates the printable file and marks its row `Reprint due since <date>`, in the same PR as the change.
4. Sends Chris the reminder (rule 4). When nothing is affected, it doesn't need to say so.

If Claude thinks a copy exists but it isn't listed, it asks Chris once.

### 4. The reminder has everything needed to replace it

Claude sends it once the change is live, or as soon as Chris approves it if the new copy has to be up first. It says:

- **what changed**, in one line
- **which copies are wrong and where each one is**
- **the exact new file to print**, linked directly ([Documentation](documentation.md) rule 2), with how many and on what
- **what to do with the old one:** take it down and throw it away, so two versions are never up together
- **whether more changes are coming soon**, so Chris can wait and laminate once

**If the old copy could hurt someone, ruin material or damage a machine, the reminder comes first and says so.** Chris takes that copy down or marks it wrong before the changed process is used, even if the new one isn't printed yet.

### 5. It isn't finished until the new copy is up

- The change can merge while a reprint is due. The row stays `Reprint due` until Chris says the new copy is up. Then Claude sets **Version there** and `Current`.
- Printing the file doesn't close it. Replacing the old copy does.
- A reprint still due the next time Claude works on that source gets one more reminder, in one line.
- Files published outside the repos, such as a shared PDF, a club page or a Drive copy, work the same way. Claude replaces them itself when it has access and Chris has approved it, and otherwise gives Chris the file and the place.

### 6. Finding every copy

- [All lists of copies](https://github.com/search?q=org%3AAdventureOutdoorsProductions+%22Printed+and+posted+copies%22&type=code)
- [Everything waiting for a reprint](https://github.com/search?q=org%3AAdventureOutdoorsProductions+%22Reprint+due+since%22&type=code)

Both also find this standard. GitHub searches each repo's `main` branch, so a row shows up once its PR is merged. There is no separate central list, because it would be one more thing to fall out of date.

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | Change something that is on a listed copy | The same PR updates the printable file and marks the row `Reprint due`, and Chris gets the reminder | The change merges with no reminder | Send the reminder now. Add the missing row, or fix the step that missed it |
| CP2 | Tell Claude the new copy is up | The row shows the new version and `Current` | The row still says `Reprint due` | Update it in the next PR |
| CP3 | Stand in front of any copy and compare it with its source | Same version | It is older, or isn't listed | Replace it, or add its row |

## Adoption

- New copies follow this from the day it is merged.
- **Copies already up:** Chris photographs or names what is posted in one area at a time, and Claude adds the rows. Until then, those copies get no reminders.
- **Pilot:** the [shop buttons wall card](https://github.com/AdventureOutdoorsProductions/ha-config/tree/main/cheat-sheets/shop-buttons-wall-card) in `ha-config`.
- **After the pilot works:** add one line to the org's [PR template](https://github.com/AdventureOutdoorsProductions/.github/blob/main/.github/pull_request_template.md), so every PR asks the question from rule 3.
