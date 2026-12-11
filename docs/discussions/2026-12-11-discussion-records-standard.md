# Keep a discussion record in every repo

| | |
|---|---|
| Started | 2026-12-11 |
| Last updated | 2026-12-11 |
| Repo and part path | engineering-standards/ |
| Status | Open |
| PRs | This PR (Knowledge Preservation v0.1); .github pull request template checkbox |
| Thread | Keep a discussion record in every repo |

## What started it

Chris asked for a permanent rule: every repo keeps the back-and-forth discussions (his prompts and Claude's responses) behind the work, not only the decisions, so he can later find out what he was thinking or what led to something that worked well. He then added the larger purpose: complete records feed retrospectives, a year or many years later, to find what really works and why.

## Context at the time

- Decisions were already captured as ADRs in each repo's `decisions/`, lessons in `lessons-learned/`, and photos and hand drawings by the [photo intake standard](../../photo-intake.md). None of these keeps the conversation itself.
- Work happens in Claude threads, which end, and whose contents are not in any repo.
- `knowledge-preservation.md` was listed in the README but empty.
- Some AOP repos are public (`engineering-standards`, `portfolio`, `.github`, `wr4vr-meshcore`), and discussions often include personal or site details.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Summary only (no verbatim messages) | Dropped | Chris asked for the prompts and responses themselves; a summary loses how the thinking moved |
| Verbatim transcript only | Dropped | Hard to read later; a short summary on top makes the record usable in two minutes |
| Summary plus verbatim transcript, one record per discussion per repo, in `docs/discussions/` | Chosen | Keeps the source and a quick read, next to the work, with one place to look per repo |
| A top-level folder per repo | Dropped | `docs/discussions/` keeps the repo root tidy and sits with the other docs; Chris said either was fine |
| A separate new standard file | Dropped | The empty Knowledge Preservation standard was the natural home |
| Transcript trimmed to each repo's topic | Changed | Chris (14:33 ET) asked for discussions in their entirety, so retrospectives years later can see everything considered; now complete, with the full record in one repo and short linked records in the others |
| Full transcripts in public repos | Changed | Public repos get the same record after a privacy check; if mostly private, the transcript goes in the private repo the work belongs to |

## Where we landed

[Knowledge Preservation](../../knowledge-preservation.md) v0.1: every repo keeps `docs/discussions/<YYYY-MM-DD>-<topic>.md`, written from the [template](../../templates/discussion-record-template.md), with a summary, a "Looking back" section for retrospectives, and the complete verbatim transcript. Retrospectives read the records (rule 6), tied to the Improve stage. Every PR from a Claude thread adds or updates its record. Added to The AOP Way principle 4 and the Working Agreement definition of done. No ADR: this is a standard, not a technical choice.

## Open questions and parked ideas

- Backfilling records from earlier threads that still exist. Not started; Chris to decide.

## What it produced

- [Knowledge Preservation](../../knowledge-preservation.md) v0.1
- [Discussion record template](../../templates/discussion-record-template.md)
- [The AOP Way](../../the-aop-way.md) principle 4, [Working Agreement](../../working-agreement.md) section 5, [AOP Hub](../../hub.md) row
- Pull request template checkbox in the `.github` repo

## Related records

None yet.

## Looking back

None yet.

## Transcript

**Chris**, 2026-12-11 12:20 ET (message in the project chat; it started this thread and the climate battery sensor-well work)

> I am starting to think that a 3D print design will need to be created that caps over the end of the pvc pipe I use as a sensor well and provides a grommeted passthrough of the sensor cable.  AND, a modular option on the cap, that allows us to either keep that sensor well "cap" as just a cap, OR for termination points, a componentized way to allow an esp32-wroom3d chip to be mounted to that cap (basically a variation of the base we already have that lets me snap in the carrier and lid).  So this new variation of the base would be for our temp sensors and would "snap" onto or attach some easy way to the "cap" we designed for each well.  This means, we might have 8 sensor wells, where all 8 of them have sensor wires passing through, but 4 of those caps, also have a custom base snapped on with all of the sensor wires and resistors that terminate at that specific esp32-wroom3d.   Our current design has 2 esp's for climate battery temp sensor termination and those 2 are at the main intakes representing the wires from that layer 2ft or 4ft.  But now, it sounds like we probably need 4 more temp sensors, specifically ones at NE and SW at 2ft and 4ft, so 4 more sensors and 4 more pvc sensor wells.  I propose that we locate 2 more esp32-wroom3d setups there, one at NE and one at SW.  Each would only be responsible for 2 temp sensors, but it keeps us from having to have wires running back and forth all over the greenhouse and extending sensor cables lengths (these would just be 2m cables). Plus, these esp32's are VERY cheap around $5 each.  
>
> Of course these brings up a new esp32 Naming convention problem to resolve.  Currently we have the NW esp32 is named ESB-GH1-CB-4FT, and I'm thinking we may need to add location/position to the greenhouse or cb portion.  In this example, we can't have 2 of these with the same name (both ESB-GH1-CB-4FT), so would that be the exiting one would be renamed to: ESB-GH1-NW-CB-4FT and the new one to be named ESB-GH1-SE-CB-4FT?
>
> Another design point, that we have NOT touched on yet, that this sparked a thought on, is power distribution.  We don't have to design that now, but I do want to talk through it, to ensure the above suggested approach makes sense still.  When I made the above statement that we do not want wires running all over the greenhouse.  I meant unplanned wires or wires that don't have a choice.  Electric wires for outlets and lights, and plumbing pipes for water, call all be planned.  And as you know I intend to provide wired power to my esp32-wroom3d devices.  So a nature push back I would have expected from you on that wires everywhere statement, would have been that, well I still have to run a usb-c cable to each esp32-wroom3d, so why not run the wires from the sensors back to one of the other 2 esp's at the intakes?  I agree to an extent. but I was planning on distributing DC voltage around the green house providing "outlets" if you will of access to that DC voltage, which could then power all kinds of USB devices with a single cord that would go straight towards the wall, like any cable out of a fan would go, just be DC voltage based.  We haven't discussed or designed that yet.  but I have big plans to imaginate  (HEY, I JUST CAME UP WITH A NEW SAYING that combines my makers shop's slogan: Imaginate = the verb representation of "Fabrication of the Imagination" when you imagine and then fabricate, Imaginate, hahahah 🙂   ANY WAYS. I have long wanted to come up with the best way to supply good quality and efficient DC power all around my shop and come up with a system to create "outlets" at various points that I could then modularly select the diff type of DC voltage and plug to use.  NO NEED TO DESIGN THAT NOW, but you can add it to the backlog.  I would use that in both the shop and the greenhouse (there it would be used to power a slew of DC devices without losses from conversion from AC to DC).
>
> crap, one other thing.  I want to make a permanent addition to our requirements for interacting, the engineering standards if you will.  All of these back and forth discussions are great.  And I really do not want to lose them., they represent what was considered, the issues at hand, limitations at the time, what we were "thinking", and how we arose to what we did.  I know you already capture decisions (or at least should be), but I would like to have a place in each repo, that as we have discussions, all of our prompts/responses be captured.  It doesn't need to be a high level folder for that repo (though it could be), I just want it there, if I ever need to figure out what was I thinking, or hey that worked really well, what all happened that led to that thing, etc).

**Claude**, 2026-12-11 12:24 ET

> The discussion record standard is ready for your review in [engineering-standards PR 20](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/20). There's also a one-line companion, [.github PR 3](https://github.com/AdventureOutdoorsProductions/.github/pull/3), which adds a "Discussion record added" checkbox to the PR template. Merge PR 20 first.
>
> **My recommendation:** each repo gets a `docs/discussions/` folder with one dated file per discussion, for example `2026-12-11-sensor-well-caps.md`.
> - **Summary at the top:** what started it, the context and limits at the time, what we considered and why it was kept or dropped, where we landed (with links to the ADRs), and what it produced.
> - **Verbatim transcript below:** your messages and my replies, word for word, with timestamps. When one message covers several topics, it's trimmed to the parts about that repo.
> - **Written as part of the work:** every PR a thread opens adds or updates that thread's record. A parked idea also gets a record.
> - **Privacy:** secrets, your home location, other people's names and family, health or money details never go in any repo. Public repos get an extra privacy check before anything goes in.
>
> I filled in the empty Knowledge Preservation standard, added a template, and updated AOP Way principle 4, the definition of done and the hub. The first example record is this discussion itself.
>
> **Your step (GitHub website):** open PR 20, go to the **Files changed** tab, and read `knowledge-preservation.md`.
>
> One question for later: do you want me to backfill records from earlier threads while they still exist?

**Chris**, 2026-12-11 14:33 ET (in the climate battery sensor thread)

> See how all of this discussion is leading to good design?  My point on capturing all of this discussion in its entirety for the "permanent record" of this design (and the same thing for all designs), is down the road, we have captured what we considered, what we didn't, and the process we went through.  After we successfully go through several projects together, we will be doing retrospectives, identifying what worked, what didn't work,  what we should continue doing.  With your ability to go back through lots of details like this, we may find a year from now, years from now, many years from now, new inferences on what really works the best and why.  There is also the answers to any questions that may arise as to why something was or wasn't done or thought of, what was considered or not, and why.  One of the why's might end up being, a feature wasn't available or tool or a principle we need to refine or increase the priority of, etc, etc.
