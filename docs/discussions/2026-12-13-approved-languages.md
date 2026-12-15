# Approved languages for each capability

| | |
|---|---|
| Started | 2026-12-13 |
| Last updated | 2026-12-13 |
| Repo and part path | engineering-standards/ (`the-aop-way.md`, `approved-languages.md`, `languages/`) |
| Status | Open |
| PRs | This PR |
| Thread | Define approved languages for each capability |

## What started it

A slab question in the climate battery thread went back and forth because "the 5 ft end" was the west side to Chris and was read as the east side. Claude proposed a fixed way to describe site changes (board, direction, distance, on-site reference, plus a before/after plan). Chris agreed, and asked for an AOP Way for creating "approved languages" per capability, kept in engineering-standards, used by documents, diagrams and conversations, and changed only by review and approval.

## Context at the time

- The AOP Way had twelve principles. Nothing covered shared vocabulary; [Naming conventions](../../naming-conventions.md) covers identifiers (repos, branches, HA entities), not words.
- [Build sheets](../../build-sheets.md) rule 5 already said every number is measured from a reference visible on site that day (greenhouse PR 19 lesson).
- The CAD [fit spec language](https://github.com/AdventureOutdoorsProductions/fabrication/blob/main/docs/fit-spec-language.md) (draft v0.1) already existed in the private fabrication repo: the first language in all but name.
- Dig week for the climate battery starts 2026-12-14, so the formwork words were needed right away. Chris: it must not become a show-stopper.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| New AOP Way principle 13 plus its own standard | Chosen | Chris asked for an AOP Way for it if none existed; every principle has a standard that applies it. |
| Put languages inside cheat sheets | Dropped | A cheat sheet answers "how do I do X"; a language answers "what does this word mean" and is used in conversation too. The cheat sheet links to the language instead. |
| Extend Naming conventions | Dropped | That standard is about identifiers; terms and change patterns are a different thing. Rule 6 of the new standard says so. |
| Languages in each project repo | Dropped | Chris: engineering-standards is the place; projects like greenhouse link to them. |
| Make a language a gate before work starts | Dropped | Chris: not a show-stopper. Start small, from words that caused confusion; use plain words until a term exists. |
| Name an extend or trim by the direction the added area grows (the way the edge slides, like a CAD slider) | Chosen | Chris, 2026-12-13: name the direction the new concrete goes, the way you'd drag the edge in a CAD tool. The slab question (1 ft east of the pit's E string line, to cover the SE pier, already covered by the 15'-3" east pad) was read by Chris as meaning south; nothing was ever meant to go south. The wording was ambiguous, and each side read it differently. Added to the site and formwork language. |
| "A wall" means its whole face; its end is named "the S end of the E wall"; never say "past" a wall | Chosen | Chris, 2026-12-13: "1 ft past the pit's East wall" made sense to Claude from the wall's south end, but people read a wall as its whole face. Added to the site and formwork language. |
| Say when a question restates something already decided, and give the decided value | Chosen | Chris, 2026-12-13: the east pad (15.3 ft) was already decided, so he assumed the 1 ft question had to mean another direction. |
| Mark every drawing feature as existing, decided or proposed, with a legend | Chosen | Chris, 2026-12-13: the plan seemed to show a 1 ft strip heading south that covered the SE pier, so he read it as a proposal. |
| Community-agreed definitions and acronyms, the why behind principle 13 | Chosen | Chris, 2026-12-13: what he does on every system at work; "ALWAYS pays off in dividends". Added to principle 13, the standard, and an Acronyms section in every language. |
| Label every band, hatch and fill: what it is, and whether it adds area or sits inside | Chosen | The 12 in south grade beam was an unlabeled dark band exactly 1 ft wide, matching the "1 ft" question, so it read as the extension. |
| Board line = inside face of the form board | Proposed | Without it, "1'-0" from the string line" could be to either face of the board. Awaiting Chris's review in this PR. |
| Compass sides only, from the project's site-plan north arrow | Proposed | Left/right and "this end" caused the slab mix-up. Awaiting Chris's review in this PR. |

## Where we landed

AOP Way principle 13, "Every capability has an approved language"; the [Approved Languages](../../approved-languages.md) standard; a [language template](../../templates/language-template.md); a [language index](../../languages/README.md); and the first language, [Site and formwork](../../languages/site-and-formwork.md), with the four-part change statement Chris approved on 2026-12-13 his rule that an extend or trim is named by the direction the added area grows, and his rule that a wall means its whole face, with its end named separately. The fit spec language is listed in the index where it lives now. Cheat sheets link to their language. No ADR: this is a principle, not a technical choice.

## Open questions and parked ideas

- Whether to move the fit spec language from fabrication into `languages/` now, or when it next changes (asked on a decision card in the thread).
- Planned languages (ESP-IDF Zigbee, Home Assistant, shop machines) start when each next causes a misunderstanding or gets its first document.

## What it produced

- `the-aop-way.md` v0.6 (principle 13), `approved-languages.md` v0.1, `templates/language-template.md`, `languages/README.md`, `languages/site-and-formwork.md` v0.1
- `cheat-sheets.md` v0.2 and the cheat sheet template: link to the capability's language
- README standards list and Start here, hub row
- Source drawing: Chris's sticky-note sketch of the two readings of "past the east wall", filed in greenhouse at `climate-battery/pit-and-manifolds/photos/2026-12-13-wall-extension-wording-sticky-notes.jpg` ([PR 37](https://github.com/AdventureOutdoorsProductions/greenhouse/pull/37))

## Related records

- The climate battery thread's record in greenhouse (`docs/discussions/`), where the four-part change statement was first proposed, and greenhouse PR 37.
- [Keep every Claude on the AOP Way](2026-12-12-keep-every-claude-on-the-aop-way.md): the propose > discuss > approve path this standard uses for changes.

## Looking back

None yet.

## Transcript

The proposal that started this was made in the climate battery thread (its full record is in greenhouse). The part of that reply about it:

**Claude**, 2026-12-13 16:29 ET (climate battery thread, excerpt)

> **Proposal for describing site changes:** each change names four things:
> 1. The form board, by its side.
> 2. The direction it moves.
> 3. The distance.
> 4. The on-site reference it's measured from.
>
> It also comes with a plan showing the board before (dashed) and after (solid). For example: "Move the S form board 1'-0" south, measured from the pit's S string line." If you like it, I'll draft it into engineering-standards in its own PR.

**Chris**, 2026-12-13 16:40 ET

> 1), crap, yes, sorry I had the wrong side, again, why a labeled diagram to talk to with established "language" is always superior.  The west side of the slab, is going like 14 to 15 foot to the edge of the slope for the solar panels, so yeah, that 1 foot is already in there.  But if you need another foot to head south the length, we likely need to ensure that is done.  Plrease refer to drawing on this, we are going back and forth way too much
>
> 2) to answer your question, those sound like a good start.  I'm thinking engineering-standards is probably the right place for those to be kept, those various projects like "Greenhouse" should likely refer to those with links.   If we don't already have an AOP Way for creating this approved language, we probably should.  I don't want it to be a show stopper thing that has to be done, but establishing the language for a given capability should be done asap, because documents, diagrams, our conversations, should all use those "languages" with definitions.  I would see those definitions being adjusted over time (after review and approval) and new ones being added...

*(Point 1 was answered in the climate battery thread.)*

**Chris**, 2026-12-13 16:53 ET (climate battery thread, replying to a re-asked check on the slab drawing)

> you wrote "One check, on the drawing....."  did you not get where I said "1), crap, yes, sorry I had the wrong side, again, why a labeled diagram to talk to with established "language" is always superior. The west side of the slab, is going like 14 to 15 foot to the edge of the slope for the solar panels, so yeah, that 1 foot is already in there"
>
> I was mixed up on east and west.  Correct the Pergola is west side, and the east side has a substantial slab area for the solar panels (already goes 15.3 feet).  Case in point though, turns out I think you have been meaning to extend the slab South 1 foot, this whole time.  VERY simple way for you think about this, what is the direction that the majority of what you are asking to add go?  In this case, you really want another foot of concrete heading south, not east, and thus the confusion here.  Same thing if you were to "grab" a slider in a 3D modeling tool and add 1 foot, which direction are you sliding the line, answer is south.  Hopefully with diagrams, established language, etc we will get this kind of misunderstanding ironed out quick

**Claude**, 2026-12-13 16:53 ET (climate battery thread)

> Sorry, Chris. You did correct it, and I shouldn't have asked again.
>
> To be clear: nothing ever needed to go south. The old question was about the slab running about 1 ft past the pit's **east** string line to cover the SE pier. Your 15'-3" east pad already covers it, so it's settled. The S form board stays where it is. Moving it 1 ft south would put the edge on the slope crest.
>
> Your rule is the right one: name the direction the new concrete goes, which is the direction you'd drag the edge. In the approved wording that becomes "Move the S form board 1'-0" south", never "extend east". I've added it to the record in [PR 37] so the language thread can use it. The slab item is closed: no form board moves.

**Chris**, 2026-12-13 17:06 ET (climate battery thread)

> Ah, I just noticed your "old question" at the bottom, you wrote "1ft past the pit's East wall to cover the SE pier"
> this probably makes total sense to you and I think I figured out the confusion on your side.  You are looking at the pit's "East" wall and saying to go 1 foot past that, and to you makes perfect sense.  Because you are looking at the end edge of the wall that points to the south and you mean from there.  Normally when someone refers to a wall and to extend it, they think the whole plane side, not the ends or the thin parts.  I emailed a hand drawing showing

**Chris**, 2026-12-13 17:10 ET (climate battery thread)

> oh, yeah, the confusing part was, we already established concrete going east 15.3 feet for solar.  So I figured the 1foot you were asking couldn't have meant that direction (East) then when I look at your drawing, you had what appeared to be about a 1 foot south grade heading south and it completely covered the SE pier.
> This is VERY confusing, and we will need to establish better comms in future, so we don't think we are both talking apples and really you are talking oranges, and I am talking apples...

**Chris**, 2026-12-13 17:15 ET (climate battery thread)

> ahhhhh, the dark grey was already there, you are saying that dark part is a beam.  GOTCHA.  Had your extension request been 18" or 2 feet, it wouldn't have matched up perfectly with the dark grey 1 foot, which added to the confusion, since it matched up perfectly, and in trying to understand I assumed incorreclty.  We will fix these kind of things with establishing the language standard.  This is something I do on all of my projects at work, because it always pays off to have everyone on the same foot when talking about a system (troubleshooting, implementing, scaling, changing, etc).  I use the "community" (aka the people/stakeholders of that project and/or system) to establish what the agreed version of definitions are, acronyms, etc.  ALWAYS pays off in dividends, so we will do it here as well.  The AOP Way

**Chris**, 2026-12-13 17:19 ET (climate battery thread)

> ok, will do.  btw,  "board line" is good to start with, I don't want to spend time on language right now, so it might change when we work on that stuff.  But I agree, I do like to know where the "board lines" are, since they represent the edges of the concrete, that will be there after you remove the form boards...
