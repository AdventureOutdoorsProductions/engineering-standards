# Lifecycle Governance

| | |
|---|---|
| Status | Draft v0.1, not piloted |
| Last reviewed | 2026-12-30 |
| Applies to | Any AOP system that keeps track of many things of one kind, such as devices, boards, sensors, parts, areas or files |
| Works with | [Naming Conventions](naming-conventions.md), [Preflights](preflights.md), [Printed and Posted Copies](printed-and-posted-copies.md), [Working Agreement](working-agreement.md) sections 1 and 5 |

## Purpose

In Chris's words (2026-12-30): "Essentially what is the lifecycle of those "things" for that system and for each lifecycle what is the process to govern the thing and its data?"

A new system starts with a few things, and everyone remembers them. Then the same facts are in several places, things get moved, replaced and put on a shelf, and the places stop agreeing. This standard says how to notice that a system has reached that point, and what to put in place when it does. It applies [The AOP Way](the-aop-way.md) principle 16.

A **thing** is one item the system keeps track of. A **governance page** is the one document that says how that system's things are managed.

This is about the things inside a system. The stages of a project itself (Idea to Improve) are principle 1.

## Rules

### 1. Notice when a system needs it

A system needs governance when **both** are true:

1. **The same facts about its things are used in more than one place,** such as a server, a list, a map, a label and an automation.
2. **Its things come and go or change** over the system's life.

It is more urgent when several people or Claudes make the changes, or when a wrong or missing record could hurt someone, cause damage or lose data.

**When to ask:**

- in the idea brief, and again at design
- when a second place starts to hold the same facts
- when someone asks "which one is this?", "is this still used?" or "which list is right?"

Whoever notices says so. Claude recommends yes or no with the reason, and Chris decides. If it's no, a line in the brief or discussion record says why, so it can be looked at again.

A one-off build, or a short list used in one place, doesn't need this.

### 2. Write one governance page per system

It lives in the system's own repo and answers these questions, in this order. One page is enough for a small system.

| Section | Questions it answers |
|---|---|
| **Things** | What do we keep track of? What doesn't count? |
| **Roles** | Who can ask for a change, who approves it, who does the hands-on work, and who updates the records? |
| **Where the facts live** | Which place is the master for each fact, and which places copy it? (rule 3) |
| **What we record** | Which facts does every thing need? (rule 4) |
| **Lifecycle** | What are the steps for each stage? (rule 5) |
| **Keeping it true** | How and how often are the records compared with the real things? (rule 6) |

### 3. Every fact has one master

- For each fact, name the **one** place where it is changed. Every other place links to it, is generated from it, or is on the list of copies to update.
- The master doesn't have to be one place for everything. A server can be the master for a device's firmware version, and a list for its location.
- Don't start a second list. Add to the one that exists.

### 4. Decide what is recorded before adding many

Go through this list once for each kind of thing. Keep what someone will use, and leave out the rest.

| Fact | Decide |
|---|---|
| **Identity** | A number or tag that stays with the thing for life and is never reused |
| **Name** | The pattern, from [Naming Conventions](naming-conventions.md) |
| **Type** | The list of allowed types, and how a new type is added |
| **Physical location** | How a place is described: area, spot, position on a map, shelf or bin |
| **Status** | The allowed words, such as In use, Spare and Retired |
| **Labels and other metadata** | Only those that something reads or someone searches for |
| **Photos** | Whether one is needed, what it must show and where it is kept |
| **Connections** | What uses this thing, and would break without it |
| **History** | The date and reason for each change |

Required facts are marked as required. Secrets and private details never go in the records ([Configuration and Paths](configuration-and-paths.md)).

### 5. Every stage has a process, from cradle to grave

Each stage below gets short steps that say who does what and where, how it is tested, and which records change. A stage that can't happen is marked "Not applicable: reason."

| Stage | It means | The steps must cover |
|---|---|---|
| **Add** | A new thing joins the system | Checking for a spare first, identity, name, required facts, installing, testing in place, and every place that needs to know |
| **Change** | Same thing, but a new spot, name, setting or job | What stays the same, everything that uses it, and what happens to its history |
| **Replace** | Same job, new thing | What the new one takes over, and what happens to the old one |
| **Store** | Kept for later | Taking it out of use so it raises no false alarms, where it is kept, and how it comes back |
| **Retire** | Gone for good | Removing what depends on it, wiping secrets and accounts, safe disposal, and why it was retired. Its record stays |

- The groups that things belong to, such as areas, also get added, changed and retired. If the system has them, cover them too.
- A stage that could break something starts with a [preflight](preflights.md).
- Every stage ends the same way: the records match the real thing, and printed or posted copies are handled ([Printed and Posted Copies](printed-and-posted-copies.md) rule 3).

### 6. Check that it's still true

- The governance page says how often the records are compared with the real things, and who does it. About every 3 months is a good start.
- Anything found in only one place, or that differs, is fixed. If the same kind of mismatch shows up again, the process is fixed too.

### 7. Keep it light

- Chris says one sentence, such as "I'm adding a motion sensor". Claude asks only for what is missing and does the paperwork.
- If a step or fact is never used, take it out.
- Pilot one real thing through **Add** before doing the rest ([Pilot and Production Runs](pilot-and-production-runs.md)). The other stages are piloted the first time each one really happens.

## Governed systems

| System | Things | Governance page | State |
|---|---|---|---|
| Home Assistant | Devices, entities and areas | [Managing devices](https://github.com/AdventureOutdoorsProductions/ha-config/blob/main/docs/managing-devices.md) (private) | Approved 2026-12-30, first Add not yet run. The pilot for this standard |

A PR that adds a governance page adds its row here, or opens a one-line PR here when the page is in another repo.

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | Read a new system's idea brief or design | It says whether the system needs governance, and why | Nothing is said | Ask rule 1's two questions now |
| CP2 | Add one thing using only the governance page | Every record agrees, and nothing had to be asked twice | A fact is missing, or two places differ | Fix the record, then the page |
| CP3 | Pick any real thing and look it up, then pick any record and find the thing | Each leads to the other | A thing with no record, or a record with no thing | Correct it, and find which stage missed it |

## Adoption

- New systems follow this from the day it is merged.
- **Pilot:** Home Assistant devices, in the table above.
- **Existing systems** are asked rule 1's questions the next time they change. They aren't all converted at once.
- **After the pilot works:** a governance page template in [templates/](templates/), made from what the pilot taught, and a line in the org's [idea brief template](https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/idea-brief.md).
