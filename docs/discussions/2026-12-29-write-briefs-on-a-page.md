# Write briefs on a page

| | |
|---|---|
| Started | 2026-12-29 |
| Last updated | 2026-12-29 |
| Repo and part path | engineering-standards/working-agreement.md |
| Status | Open |
| PRs | [39](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/39) |
| Thread | Design shop touch screen dashboard |

## What started it

Chris was writing a long design brief in the chat box and pressed Enter for a new line. It sent the brief half written. After finishing it on a shared page, Chris asked to make that the standard way.

## Context at the time

- On a computer, Enter sends a message in the Claude chat box and Shift+Enter makes a new line. On Chris's phone, Enter makes a new line.
- Claude started work on the unfinished brief, and Chris had to stop it.
- Claude had put the text on a Claude Docs page. The page saves as you type, but Chris couldn't tell that and looked for a way to submit it.
- The Home Assistant project's instructions got a version of this rule the same day. No other project has it.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Keep briefs in the chat box, with Shift+Enter | Dropped | One slip sends it, and a sent message can't be picked up again |
| Write in Notepad and paste | Dropped | Works, but Claude can't add headings or see the result in place |
| A shared page that Chris starts or Claude offers | Proposed | Chris prefers it, and both can edit it |
| Put the rule in each project's instructions | Dropped | Every project would need its own copy. Projects already read the Working Agreement |

## Where we landed

Proposed, waiting for Chris's review: [Working Agreement](../../working-agreement.md) section 1 gains the brief page rule. The tool is named only in the What's connected table of [AI Sessions and Handover](../../ai-sessions-and-handover.md).

## Open questions and parked ideas

None yet.

## What it produced

- Working Agreement v0.4, AI Sessions and Handover v0.3

## Related records

- [Flexible rules for using Duet](2026-12-28-flexible-rules-for-duet.md): why the rule names the job and one table names the tool

## Looking back

None yet.

## Transcript

Only the messages about how to enter a brief. The dashboard design itself is private and belongs to the `ha-config` repo.

**Chris**, 2026-12-29 10:05 ET

> I didn't mean to press enter, and now I can not go back to the text I was writing to complete the details.  Should I write this up somewhere else and then come back and paste?  Because I find is SO SUPER FRUSTRATING that hitting enter submits this and that I have to hit shift-enter to go to next page, YET on my smart phone, I can hit enter.  PLEASE tell anthropic to fix that, it is super frustrating and a major FLOW killer

**Claude**, 2026-12-29 10:06 ET

> Nothing you typed was lost, Chris. I'm putting your whole brief in [redacted: private page link]. You can keep writing straight in that page, and **Enter just makes a new line there**. I can't pass the Enter complaint to Anthropic from here, but it's a fair one, so please send it with the feedback option in the app. I'm filling in the goals now.

**Chris**, 2026-12-29 10:06 ET

> right, but I'm not done with it yet and I was going back and forth to sections.  I am working on it in notepad and will past when I am done, so no need to waste tokens working on it yet, as I did NOT intend to send it yet, thus more of the frustration part

**Claude**, 2026-12-29 10:07 ET

> Understood, Chris. I've stopped, and I won't do anything more until you paste your finished version here. Take your time in Notepad. You can ignore the page I linked, because your finished text will replace what's in it.

**Chris**, 2026-12-29 11:02 ET

> I don't know how to submit the changes I just made to the text in the "Shop dashboard: goals and design brief..."  Can you read them know and go ahead and continue complete that

**Claude**, 2026-12-29 11:02 ET

> Nothing to submit, Chris: that page saves as you type. I'm reading your changes now.

**Chris**, 2026-12-29 11:03 ET

> btw, for these type of goals and design briefs, I like this entry method far better than the prompt window, how do we make this the standard way to do these kind of "prompts" and make it easy for me to enter into this way AND for you to identify that maybe I should enter into that form when sending that level of detail?

**Claude**, 2026-12-29 11:03 ET

> Love that idea. I'm checking your standards first, to see where this rule belongs.
