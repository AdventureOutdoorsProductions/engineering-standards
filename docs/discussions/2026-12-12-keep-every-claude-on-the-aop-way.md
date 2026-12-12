# Keep every Claude on the AOP Way

| | |
|---|---|
| Started | 2026-12-12 |
| Last updated | 2026-12-12 |
| Repo and part path | engineering-standards/ |
| Status | Open (deeper discussion on the balance tabled by Chris) |
| PRs | engineering-standards: this PR. Rollout PRs to the other repos follow once the pilot is approved. |
| Thread | Keep every Claude on the AOP Way |

## What started it

During climate battery probe prep, a Claude used an old `T###` probe label that wasn't in Chris's pick list, and Claude Code in VS Code didn't know Chris's rule that the standards are followed as written and changed only through a proposal path. Chris had to re-teach both, and asked for a repeatable way to hand work between Claude surfaces so no Claude is out of the loop.

## Context at the time

- Chris works with several Claude surfaces: the claude.ai project (coordinator and threads), Claude Code in VS Code on his Windows laptop, and other Claude apps. Each starts with no memory of the others.
- The project's memory and chat are visible only to the project's Claudes. The repos are the only thing every surface can read.
- The `T###` label was still in the merged greenhouse docs (`climate-battery/sensing-nodes/docs/`), so Claude Code was following the repo. Chris's "Code column only" decision had not been merged.
- engineering-standards already had `templates/ai-agent-instructions-template.md` (greenhouse-flavored design philosophy), used as `greenhouse/docs/ai-agent-instructions.md`, and Project Organization section 5 lists `docs/ai-agent-instructions.md` for every repo. No repo had a `CLAUDE.md`.
- Claude Code reads `CLAUDE.md` from the repo root (and parent folders) at the start of every session; `@path` imports exist but only for local files, and the docs advise keeping the file short (under about 200 lines) because longer files are followed less closely ([Claude Code memory docs](https://code.claude.com/docs/en/memory), checked 2026-12-12).
- Dig week starts Monday 12/14, so Chris wanted review asks kept minimal.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| A `CLAUDE.md` in every repo, pointing to engineering-standards | Chosen | Claude Code reads it automatically; works on any machine and in cloud sessions |
| Same "AOP core" block copied into every repo, versioned | Chosen | Cross-repo imports need local paths; a short, identical, versioned block is the most reliable. Changes roll out by pilot then batch (principle 12) |
| Only a personal `~/.claude/CLAUDE.md` on Chris's laptop | Parked | One file, no copies, but only that laptop's Claude Code would see it; cloud sessions and other machines wouldn't. Could complement the repo files later |
| Full rules copied into `CLAUDE.md` | Dropped | Duplicates the standards and goes stale; link, don't copy |
| Paste-ready handover block from a template | Chosen | Covers surfaces that don't read the repo, and decisions not merged yet |
| "A decision reaches other Claudes only once merged" as a rule | Chosen | The root cause of the `T###` slip: the decision lived only in chat |
| Follow-the-standards and the change path written into the Working Agreement | Chosen | Chris's 2026-12-12 rule had no home in the standards yet |
| Make the change path AOP Way principle 13 | Parked | For the deeper discussion |
| Replace `docs/ai-agent-instructions.md` with `CLAUDE.md` | Parked | Chris wrote that template; not changed without discussion. `CLAUDE.md` links it where it exists |

## Where we landed

- New standard [AI Sessions and Handover](../../ai-sessions-and-handover.md) v0.1, with the [CLAUDE.md template](../../templates/claude-md-template.md) (AOP core v1) and the [handover template](../../templates/handover-template.md).
- [Working Agreement](../../working-agreement.md) v0.2, section 7: follow the standards as written; propose > discuss > Chris approves > standard updated and merged > new way; table ideas when there's no time. Definition of Done gains a check that new ways of working are merged.
- [LL-0002](../../lessons-learned.md#ll-0002-a-decision-made-in-one-claude-chat-never-reached-the-other-claude) records what happened.
- Pilot: this repo gets its `CLAUDE.md` first. The other repos follow once Chris approves the pilot.

## Open questions and parked ideas

For the deeper discussion Chris tabled ("efficiency and consistency, but don't stop suggestions for improvements; seek a proper balance"):

- **Weight of the change path.** Should a small fix (a typo, a clearer sentence, a stale link) take a lighter path than a change to how work is done? Where is the line?
- **Principle 13?** Should "follow the standards; change them through the path" become an AOP Way principle, or stay in the Working Agreement?
- **`CLAUDE.md` and `docs/ai-agent-instructions.md`.** Keep both (entry point plus design philosophy), or fold the philosophy into the "This repo" part?
- **A personal `~/.claude/CLAUDE.md`** on Chris's laptop as well, for things that apply to every repo but aren't for public repos?
- **Who starts a handover?** Should the project Claude offer a handover block automatically whenever Chris says he's switching tools, or only when asked?
- **Other surfaces.** Which other Claude apps Chris uses read `CLAUDE.md` or project instructions, and which always need a pasted block?
- **A CI check** that each repo's AOP core block matches the template version?
- **Project memory vs. repo.** Project Claudes also keep rules in project memory. Should every rule in project memory that changes how work is done also be checked into a standard, so all surfaces see it?

## What it produced

- [AI Sessions and Handover](../../ai-sessions-and-handover.md) v0.1
- [CLAUDE.md template](../../templates/claude-md-template.md), [handover template](../../templates/handover-template.md)
- [CLAUDE.md](../../CLAUDE.md) for this repo (pilot)
- [Working Agreement](../../working-agreement.md) v0.2 section 7, [LL-0002](../../lessons-learned.md#log), Project Organization section 5 row, README and hub rows

## Related records

- [Pilot one end to end, then run the batch by step](2026-12-12-pilot-then-batch.md): same morning; the probe prep where this came up.
- greenhouse `docs/discussions/2026-12-11-climate-battery-sensors.md`: the probe work itself (private repo).

## Looking back

None yet.

## Transcript

Messages in the project chat on claude.ai, then this thread. Eastern time. Earlier messages from the probe pilot thread that the project chat refers to are not included here; they are in the greenhouse record.

**Chris**, 2026-12-12 08:55 ET

> correction on your #3, our naming convention shouldn't have the length on it, so I will confirm the length against the list in the doc you created - https://github.com/AdventureOutdoorsProductions/greenhouse/blob/main/climate-battery/sensing-nodes/docs/probe-bench-sheet.md
>
> I like dropping the QC for this. and will do for the pasting of the log, just remind me each step

**Claude**, 2026-12-12 08:57 ET

> You're right, my mistake. One probe end to end first, then adjust, then the other 19.
>
> **Label format:** `T002 · CB4COREA`. That's the probe's T number plus the Code column, with no length. I'll drop the length from the bench sheet so the two match.
>
> **Pilot, step 1 (bench):** take one 10 m coil, cut one 3" piece of 5/16" shrink, and shrink it to the TEMP01 pattern, with about 1" of steel left bare. Tell me when it's done and whether 3" felt right.

**Chris**, 2026-12-12 08:57 ET

> what ever you have in the list that represents the label per our naming convention is my pref.
>
> PLEASE remember, we are doing 1 end to end first, so your step 1 is jumping the gun.  What if we decide after doing end to end, that we need 4 inch pieces?  then I cut 20 of the 3" that I can't use.  Best to do an end to end first, adjust process if needed, then kick out the remaining 19

**Chris**, 2026-12-12 09:02 ET

> what the heck is a T number?  I don't see it in the pick list (https://github.com/AdventureOutdoorsProductions/greenhouse/blob/main/climate-battery/sensing-nodes/docs/probe-bench-sheet.md)  or anywhere else.  And the whole point of the naming convention for the labels is that it has what I need on there for quick identification based on our agreed naming convention.  Please quickly explain so I can get going on all this

**Claude**, 2026-12-12 09:02 ET

> Sorry, that's my confusion. A T number is an inventory serial from an older ESPHome probe convention, and it isn't in your pick list, so drop it. **The label is just the Code column**, for example `CB4COREA`. The ROM ID gets tied to that code when you register each probe, so nothing else needs to go on the label.
>
> Pilot step 1 still stands: one 10 m probe, one 3" piece of 5/16" shrink, about 1" of steel bare.

**Chris**, 2026-12-12 09:04 ET

> yes, please follow engineering standards and if you see a need to do something outside of that, it's ok, but we have to discuss and if agreed, then we change the engineering process/docs/etc, then do that new way.  Otherwise without adhering to the standards, what is the point of doing them.

**Claude**, 2026-12-12 09:04 ET

> Agreed, and I've saved it as a standing rule: we follow the standards as written. If something seems to need a different way, I raise it first, we agree, the standard gets updated, and only then do we work the new way. The T number slip was exactly what that rule prevents. Every thread I start from now on gets told this too.

*(Chris reacted 👍.)*

**Chris**, 2026-12-12 09:09 ET

> I want to be clear, that I don't want to snuff out potential good ideas or better ways to do something.  So by all means bring it up and we will discuss (if no time, we will table and discuss later) and it may lead to improvements.  That means we always follow established processes, but can challenge those processes for improvements but in a prescribed way.  I run all my teams at work like this, we achieve high quality results with great consistency, most teammates can do our SOP's (Standard Operating Procedures) and processes, yet anyone can bring up new ideas and challenges to the "status quo", but understand there is a way to discuss the change, review, approve, etc to make it the new way for that process.

**Claude**, 2026-12-12 09:09 ET

> Understood, and saved that way: follow the SOP every time, and raise better ideas freely. A change goes from proposal to discussion to your approval to an SOP update, and only then becomes the new way. If there's no time, we table it.
>
> The AOP Way doesn't spell out that change path yet. I'd recommend adding it as a short standard, but I'll hold that until you're off the bench today. Ready for pilot step 1 whenever you are.

**Chris**, 2026-12-12 10:23 ET

> btw. that leads me to a topic I was just going to cover with you.  We need to create a new "way" when I go back and forth between you and Claude Code or duet or what ever in other Claudes.  I don't want to have to deal with them being out of the loop.  We need a repeatable process to do "hand overs", the other claude was still expecting T### and had no clue the discussion on following standards unless we follow a change process to bring up s suggested new way, review, approve, update the AOP way with the new way, etc...   This is getting time consuming which not only costs me time I don't have this weekend, but Claude time is also money
>
> here is my response to claude
>
> We are only doing the first one end to end.  Now that this has passed and we have made adjustments to the step 1 and 2 (based on our findings in this pilot).  We are now going to work on the remaining 19.  HOWEVER, as I discussed with other Claude already, I work best with a refined process (which we now have) and then do each step for all items.  Meaning I am first going to cut 3" pieces of shrink, then I'm going to measure and place them, shrink them and inspect them.  All 19 and then go to step 2.   When I get back to you, I will have a pile of already shrink wrapped and labeled sensors (labeled based on length to match the pick list I sent you).  I can just grab one and tell you what the label says you conduct the report and create the test resutls using the label name gave you and I will pass on to the other Claude.  Sorry, I didn't realize everything I worked out with the other Claude was kept from you,  I will discuss a backlog item with the other claude how to deal with this for the next projects and make that the new AOP way

**Claude**, 2026-12-12 10:23 ET

> Agreed, and it's on me to make the handover easy. Here's a quick fix for today: paste this into Claude Code so it's caught up.
>
> > Handover from the project Claude (12/12): Labels are the bench sheet Code only (e.g. CB4COREA). No T numbers, no length. We follow engineering-standards as written; any change is proposed, discussed, approved by Chris, and the standard updated before use. Pilot passed (CB4COREA, 0x2e00000025b79228). Chris is now batching steps 1 and 2 on the other 19. Then he'll plug in any probe and give you its label. Verify that the label's length matches the bench sheet, record the ROM ID and test results under that label, and keep the results file in the greenhouse repo, not Temp.
>
> For the lasting fix, I'd recommend a `CLAUDE.md` in each repo that points to engineering-standards. Claude Code reads it automatically, so every Claude starts out following the AOP Way, plus a short handover template for the rest. I've put it on the backlog to design after dig week.

**Chris**, 2026-12-12 10:26 ET

> yes, that fix sounds like a good start lets do that.  Especially as I use more and more Claude systems, I see repeating myself to other Claudes as wasteful.  I repeat things for humans, because we aren't always the best at being "taught" once what a process is.  I have expectations that Claude excels at that (at least within one Claude area), the key will be making sure other Claudes are brought up to speed or whatever, so I like where you are going.  Lets set that up and table a deeper discussion on this, because like I said I don't want to stop suggestions for improvements, but I do want efficiency and consistency, so we need to seek a proper balance

*(Thread "Keep every Claude on the AOP Way" started from this message. Later messages are appended before merge.)*
