# Govern things from cradle to grave

| | |
|---|---|
| Started | 2026-12-30 |
| Last updated | 2026-12-30 |
| Repo and part path | engineering-standards/lifecycle-governance.md |
| Status | Open |
| PRs | [43](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/43) |
| Thread | Add lifecycle governance AOP Way principle |

## What started it

Chris asked for a process to add, change, store and retire Home Assistant devices. Minutes later came a principle Chris always uses when building a system from the ground up, with a request to put it in the AOP Way.

## Context at the time

- The shop dashboard was being designed. It needs the device on the wall, Home Assistant and the dashboard map to agree, and a list to check them against.
- A first draft of the Home Assistant device process was open for review the same day. Chris had not reviewed it, and nothing in it had been piloted.
- Principle 14 already said "say it once" and "record what's connected". Principle 1 covered the lifecycle of a project. Nothing covered the lifecycle of the things inside a system, or said how to notice that a system needs it.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Add it to principle 14 (easy to find, safe to change) | Dropped | That one is about documents and tools. This is about who does what at each stage of a thing's life |
| Add it to principle 1 (the project lifecycle) | Dropped | A project ends. The things in a system keep coming and going after it is released |
| A principle with no standard behind it | Dropped | Chris asked for who, how, which attributes and a process for each stage. That is too much for a principle |
| A new principle with a standard behind it | Proposed | The same pattern as principles 10 to 13 and 15 |
| Require it for every system | Dropped | Paperwork for a one-off build adds nothing. Two questions decide |
| Five stages: add, change, replace, store, retire | Proposed | Chris named all five. The Home Assistant draft uses them too |
| A governance page template now | Parked | It is better made from the pilot than from a guess |
| A line in the org's idea brief template | Parked | It changes every repo, so it waits for the pilot |

## Where we landed

Proposed, waiting for Chris's review: a new standard, [Lifecycle Governance](../../lifecycle-governance.md), applied through [The AOP Way](../../the-aop-way.md) principle 16 and two lines in the [Working Agreement](../../working-agreement.md), one at idea intake and one in the definition of done.

## Open questions and parked ideas

- Whether the two questions in rule 1 catch the right systems. The next few idea briefs will show it.
- The governance page template and the idea brief line, after the Home Assistant pilot.

## What it produced

- Lifecycle Governance v0.1, AOP Way v0.11 principle 16, Working Agreement v0.6, a hub row

## Related records

- [Managing devices, in ha-config](https://github.com/AdventureOutdoorsProductions/ha-config/pull/16) (private): the pilot, in review
- [Keep printed and posted copies up to date](2026-12-29-keep-printed-copies-up-to-date.md): the principle before this one

## Looking back

None yet.

## Transcript

The first message is from the project chat. Its other requests (the shop layout, the area page and the vetting list) went to other threads.

**Chris**, 2026-12-30 10:39 ET

> ok, I am ready to print out your clean version of my shop layout and add color coded versions of where all the sensors are, once you provide a new look at the main diagram, I would like to see an example of what you are thinking of for the area page that shows more details, animations, etc.  Also, provide a list that we can vet together to validate that object you have on the pages that represent a sensor (and even areas) match, so we have a visual, data, and physical matching.  Once in place we just need to think of a process for managing devices/entities in HA, so that if we add a new device, there is a process, what name, what area, what type, what other meta data, what labels, installation, etc, etc need to be performed.  The same holds true for making a process to change existing devices/entities/area's, and same for retiring or putting a device in storage to be used on future needs....

**Chris**, 2026-12-30 10:46 ET

> I just uncovered a Principle I always use when I create my systems [redacted: employer] from the ground up that is VERY important and I would like you to share it with AOP project as an AOP Way principle.  Basically, as a system is being stood up with multiple area's of usage of data, meta data, etc, we need proper processes around the centralization of that data and processes with governance.  (please include the previous comments I made to do with adding new, changing, retiring, etc).  It will be important that we identify a system we are making has entered into that category of needs centralized governed data and processes.  How those things are managed from "cradle to grave" are very important.  Who and how are new "things" added, what attributes/meta data/naming conventions/physical location/photos?/etc are needed as part of adding the new thing.  Also changes, replacing, retiring, etc.  Essentially what is the lifecycle of those "things" for that system and for each lifecycle what is the process to govern the thing and its data?

**Claude**, 2026-12-30, once PR 43 was open

> **[PR 43](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/43) adds your principle to the AOP Way as number 16, "Govern things from cradle to grave."** It's ready for your review, and merging it approves it.
>
> - **Spotting it:** a system needs governance when the same facts are used in more than one place, and its things come and go or change. Claude asks in the brief, at design, and whenever a second list appears.
> - **One page per system** says who can add or change things, which place is the master for each fact, and what every thing needs: name, type, location, labels, photos and so on.
> - **Every stage gets a process:** add, change, replace, store and retire. Each ends with the records matching the real thing.
>
> The details are in a new standard, [Lifecycle Governance](https://github.com/AdventureOutdoorsProductions/engineering-standards/blob/claude/project-thread-tg9vhd/lifecycle-governance.md). Your Home Assistant device process ([PR 16](https://github.com/AdventureOutdoorsProductions/ha-config/pull/16), also waiting for your review) would be its first pilot.
