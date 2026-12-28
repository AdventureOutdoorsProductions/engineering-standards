# Flexible rules for using Duet

| | |
|---|---|
| Started | 2026-12-28 |
| Last updated | 2026-12-28 |
| Repo and part path | engineering-standards/ai-sessions-and-handover.md |
| Status | Open |
| PRs | [34](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/34) |
| Thread | Set flexible rules for using Duet |

## What started it

Chris asked whether projects could hand work to Claude Duet without losing quality. He liked the proposed split, and asked that it be easy to move to something else later.

## Context at the time

- Claude Duet was new. [Anthropic's guide](https://support.claude.com/articles/17631495) said it runs in the cloud, uses the same plan limits as the rest of Claude, reads Claude memory, skills and connected apps, and can message projects after asking.
- Every AOP repo already had a `CLAUDE.md`, and AOP projects had shared instructions. Neither mentioned Duet.
- A search of all 12 AOP repos on 2026-12-28 found Duet named in two working docs: the [new project procedure](../../processes-and-procedures/new-project-setup.md) (a literal setting) and a private idea brief.
- Not known: how Chris's Duet is set up (connected apps, standing rules, scheduled tasks).

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Use Duet as extra workers for project work | Dropped | Same plan limits, and it starts without the standards and project memory |
| Split by kind of work: everyday things to Duet, project work in projects | Chosen | Keeps quality where the standards and Chris's review apply |
| Write the rule around Duet by name | Dropped | Every mention would need finding and changing later |
| Write the rule around roles, with today's tool in one table | Chosen | A swap starts with one cell |
| Build full flexibility up front (settings files, generated docs) | Dropped | Claude can search and update the repos when a move happens, so the setup would likely cost more than it saves |
| Record only what a repo search can't see | Chosen | Settings inside the apps are the part that would be missed |
| Add the rule to the AOP core blocks | Dropped | It would mean changing every repo and project; the blocks already point to the Working Agreement, which links to the rule |

## Where we landed

[AI Sessions and Handover](../../ai-sessions-and-handover.md) v0.2: rule 5 (work goes to a role), rule 6 (how to move a role to another tool), one table of roles and today's tools, and one short table of settings outside the repos.

## Open questions and parked ideas

- Whether "efficient flexibility" becomes a wider AOP Way principle. Being discussed in the project chat; not part of this change.
- The private idea brief gives Duet code work. It needs to follow rule 5 once this is merged.
- Duet's own settings are not listed yet.

## What it produced

- AI Sessions and Handover v0.2, Working Agreement v0.3 (one line), a row in the [AOP Hub](../../hub.md)

## Related records

- [Keep every Claude on the AOP Way](2026-12-12-keep-every-claude-on-the-aop-way.md)

## Looking back

None yet.

## Transcript

**Chris**, 2026-12-28 07:39 ET

> Also, is there any prompts I have to issue here in this project (and then establish the same thing across the projects) that lets you "pawn off" work to duet as needed?  Where it makes sense, duet could give you help and offload some things.  But only if it results in the same outcome (I am very pleased with the level of work you perform and don't want to reduce quality any)

**Claude**, 2026-12-28 07:39 ET

> **You don't need a special prompt.** I can already message your Duet from here, and it can post updates in your projects. When a handoff makes sense, I'll suggest it and send it once you say yes.
>
> **I wouldn't use Duet as extra workers, though.** I can already run several jobs at once here, and [Anthropic says](https://support.claude.com/articles/17631495) Duet uses the same usage limits as the rest of your plan. It would also start without this project's standards and memory, and that's where quality could slip.
>
> **Where each fits best:**
> - **Duet:** everyday things that cross projects, such as email, calendar, reminders and catching a stray idea when you're away from the shop.
> - **Your projects:** design, code, documents, CAD and video, where the AOP Way and your review apply.
>
> **This also changes what I told you about video.** Duet runs in the cloud, and Anthropic describes folder access only for its Mac app. Your footage is on a Windows PC, so I'd keep the editing here.
>
> If you like that split, **I can add it to the AOP standards as a short rule** for you to review, so every project follows it. Want me to?

**Chris**, 2026-12-28 07:50 ET

> yes, I like this.  One of my biggest design principles though is to always design for flexibility and not being locked into 1 way.  Things change over time, new options come out, requirements and goals change, etc.  So always be thinking of the best way to set something up, so that if it doesn't work out, or something else comes out, that it is easier to shift to that other thing.  I'm sure duet will be great, but Anthropic does come out with new things all the time.  It is important to me, that for example, lets say I just want to have everything done in this Claude, being able to update processes/procedures around use of duet back to Claude, all the things it would take to shift that, maybe instead of Claude duet, we shift to to Claude bot or some new thing down the road.  Flexibility is key.  ALL THAT BEING SAID THOUGH.  This design principle is helpful primarily for systems where humans are involved.  They can't always know all the places that need to be changed, even if they know all the places, they can't always get them all done (or all done right).  These tasks (even daunting ones for a human), seem like a cake walk for AI, so its possible that the effort to set up the normal flexibility up front would be more token cost than just having you do all of the "UN"-integrations and new integrations, documentation, apps, scripts, etc.  I am sure there is at least a few simple things that you could do under the umbrella of "efficient" flexibility that at least identify all of the things that need to be changed
> What do you think on this?
