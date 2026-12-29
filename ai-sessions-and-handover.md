# AI Sessions and Handover

| | |
|---|---|
| Status | Draft v0.3 |
| Last reviewed | 2026-12-29 |
| Applies to | Every AI-agent session on AOP work, on any Claude surface: project threads on claude.ai, Claude Code (VS Code, terminal, cloud), the Claude apps, and any other Claude Chris works with |
| Works with | [Working Agreement](working-agreement.md), [The AOP Way](the-aop-way.md), [Knowledge Preservation](knowledge-preservation.md), [Project Organization](project-organization.md) section 5 |

## Purpose

Chris works with Claude in more than one place, and each place starts with an empty memory. In his words (2026-12-12):

> Especially as I use more and more Claude systems, I see repeating myself to other Claudes as wasteful. I repeat things for humans, because we aren't always the best at being "taught" once what a process is. I have expectations that Claude excels at that (at least within one Claude area), the key will be making sure other Claudes are brought up to speed.

Teach once, in the repo, and every Claude picks it up. This standard says how:

1. Every repo has a short `CLAUDE.md` that points every Claude to the AOP Way and to this repo's own rules.
2. A decision reaches other Claudes only when it is merged into a repo.
3. Work that moves from one Claude to another carries a paste-ready handover block.
4. Work goes to a role, and one table says which tool fills it today, so a tool can be replaced without a hunt.

The aim is **efficiency and consistency** without shutting the door on improvements: ideas and challenges are welcome, and they change things through the proposal path in [Working Agreement](working-agreement.md) section 7.

## Rules

### 1. Every repo has a root `CLAUDE.md`

- Each repository has a `CLAUDE.md` at its root, made from the [CLAUDE.md template](templates/claude-md-template.md). Claude Code reads it automatically at the start of every session in that repo.
- It has two parts:
  - **AOP core**: the same block in every repo, copied from the template, with its version (`AOP core v1`). It holds only the rules that every session needs before it reads anything else, and links to the standards for the rest.
  - **This repo**: what is special here: what the repo is for, where things are, its own rules or conventions, its CI, and its public or private status.
- **Link, don't copy.** A rule lives in one standard. `CLAUDE.md` names it in a line and links it. If a `CLAUDE.md` would need more than a line to explain a rule, the rule belongs in a standard.
- **Keep it short:** under about 80 lines. Every line is read by every session, and a long file is followed less closely.
- A repo that has `docs/ai-agent-instructions.md` ([Project Organization](project-organization.md) section 5) links it from the "This repo" part.
- Sub-project folders may add their own `CLAUDE.md` for rules that apply only there (Claude Code loads it when it works in that folder).
- **Public repos** (engineering-standards, portfolio, .github, wr4vr-meshcore): nothing private. No home details, no other people's names, no employer name, nothing Chris calls secret sauce. The AOP core block is written to be safe in a public repo.
- Machine-specific or personal notes go in a gitignored `CLAUDE.local.md`, never in `CLAUDE.md` ([Configuration and Paths](configuration-and-paths.md)).

### 2. A decision reaches other Claudes only when it is merged

Chat history, a thread's memory and the project's memory are invisible to every other Claude surface. The repo is the only thing they all read.

- When Chris decides something that changes how work is done (a label format, a naming rule, a process step), the **same thread** updates the standard or the repo doc that describes it, in a PR. Until that PR is merged, other Claudes will still follow the old way.
- When a repo doc and a standard disagree, the standard in engineering-standards wins, unless the repo doc says it is a deliberate, approved exception. Say which one you followed and report the other as stale.
- When two docs disagree and neither says which wins, **ask Chris before building from either**, and name both.
- Finding a stale doc is part of the work: fix it in the same PR, or say so in the reply so it gets its own PR.

### 3. Hand work over with a handover block

When work moves from one Claude to another (a project thread to Claude Code in VS Code, Claude Code to a project thread, one app to another), the Claude handing over writes a **handover block** from the [handover template](templates/handover-template.md), ready for Chris to paste into the other Claude as its first message.

- The block carries only what the repo does not: the goal, the current state, decisions made in this session (and whether they are merged yet), open items, what is waiting on Chris, and the next step.
- It never repeats `CLAUDE.md` or the standards. It links them.
- No secrets in it, ever. It may name private repos and files, because it goes from Chris to Chris's own Claude, but it is not pasted anywhere public.
- Any decision listed as **not merged yet** is also on its way into a PR (rule 2). The handover block is a bridge, not a home for decisions.
- A Claude that receives a handover block runs the receiving preflight in the template before it starts, and says in one line what it read and what it will do next.

### 4. Changing the AOP core block

The AOP core block is a patterned piece of text in every repo, so it changes like any process done to many items ([Pilot and Production Runs](pilot-and-production-runs.md)):

1. Propose the change. Chris approves it ([Working Agreement](working-agreement.md) section 7).
2. Update the [template](templates/claude-md-template.md) here and raise its version (`AOP core v2`).
3. Pilot: update one repo's `CLAUDE.md` and use it in a real session.
4. Then roll the same block out to every other repo, one PR per repo, raised together so Chris can review them as a batch.

Repo-specific parts change with the repo's own PRs, any time.

### 5. Give work to a role, and name the tool in one place

*(Added 2026-12-28. Problem it solves: Chris now has more than one Claude that can take on work, and Anthropic keeps releasing new ones. Without a rule, work could land where the standards don't reach, and a tool's name could spread through the docs and make it hard to replace.)*

**Which role gets the work**

- **Everyday assistant:** things that cross projects or belong to none, such as email, calendar, reminders, and catching a stray idea away from the shop.
- **Project workspace:** design, documents, code, CAD and video. This is the normal home for anything that changes a repo or follows a standard.
- **Code session:** work inside one repo that is easier outside a project, usually because it needs Chris's own computer, such as building and flashing firmware.

**Handing work between roles**

- Work goes to the everyday assistant only when the result would be just as good without the standards and project memory. If in doubt, it stays in the project.
- The everyday assistant is not extra capacity for project work. It draws on the same plan limits, so moving work there frees nothing up.
- Claude suggests the hand-off and sends it once Chris says yes.
- An idea the everyday assistant catches goes to the project it belongs to, or to the [front desk](project-organization.md#8-a-place-for-every-capability-a-repository-when-it-has-files) if that isn't obvious.

**Keeping it easy to change** ([The AOP Way](the-aop-way.md) principle 14)

- The [roles table](#roles-and-todays-tools) below is the only place that says which tool fills which role. Other docs name the role and link here.
- A doc names a tool only when a step or setting needs it, for example "in the Claude desktop app, click ...".
- Nothing more is built in advance. Claude can search every repo and update what it finds, so the only thing worth recording ahead of time is what a search can't see: [what's connected](#whats-connected).

### 6. Moving a role to another tool

Use this to replace a tool, or to fold a role into another one (for example, everything back into the project workspace).

1. **Say why.** Chris names the problem with the current tool, or what the new one does better ([The AOP Way](the-aop-way.md) principle 9), and approves the move.
2. **Find everything.** Claude searches all AOP repos for the old tool's name, adds the tool's [What's connected](#whats-connected) entry, and shows Chris one list: what Claude will change, and what only Chris can change.
3. **Pilot.** Do one real job in the new tool and compare the result with the old one. Keep the old tool running until it passes.
4. **Switch.** Claude updates the roles table and every working doc on the list, in PRs. Chris gets his settings changes one at a time.
5. **Check.** Search again. The old name should appear only in history: discussion records, decision records and lessons learned are never rewritten.
6. **Retire the old tool.** Chris turns it off after the check passes. Look first for anything that exists only there, such as reminders or scheduled tasks.

## Roles and today's tools

Last checked 2026-12-28.

| Role | Today's tool | Reads automatically | What to do |
|---|---|---|---|
| Everyday assistant | Claude Duet | Chris's Claude memory, skills and connected apps ([Anthropic's guide](https://support.claude.com/articles/17631495)). Not the AOP standards. | Give it everyday work only (rule 5). |
| Project workspace | Claude projects on claude.ai | The project's instructions and project memory, and the `CLAUDE.md` of its repos | Project instructions point to engineering-standards and this standard. |
| Code session | Claude Code (VS Code, terminal, cloud) | The repo's `CLAUDE.md`, and `CLAUDE.md` files in parent folders | Nothing more. Paste a handover block if the work started elsewhere. |
| None: any other Claude app or chat | Not applicable | Nothing about AOP | Paste a handover block as the first message. |

## What's connected

One short entry per tool ([The AOP Way](the-aop-way.md) principle 14, habit 3). Record what a search of the repos can't find. Name the setting only, never a private value.

| Tool | What we use it for | What touches it | How we'd leave |
|---|---|---|---|
| Claude Duet | Everyday assistant | Its own connected apps, standing rules and scheduled tasks (not listed here yet). Each project's **Let Claude access this project from elsewhere** setting ([step A7](processes-and-procedures/new-project-setup.md#part-a-create-the-claude-project)). | Move its reminders and scheduled tasks, then turn it off. Leave the project setting alone: it also covers Chris's other projects. |
| Claude projects | Project workspace | Each project's instructions, memory and coordinator settings | The setup sheets and standards are Markdown in the repos. Save anything held only in project memory to a repo first. |
| Claude Code | Code session | Each repo's `CLAUDE.md`, and any gitignored `CLAUDE.local.md` on Chris's computer | The files are plain Markdown. Point the new tool at them. |
| Claude Docs | Brief pages ([Working Agreement](working-agreement.md#write-a-detailed-brief-on-a-page-not-in-the-chat-box) section 1) | Pages for briefs still being written, in Chris's Claude account | Save open pages to their repos as Markdown, then use another shared editor. |

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | Open a new Claude Code session in a repo and ask "What rules do you follow here?" | It names the AOP Way, the PR rules and the follow-the-standards rule, and links engineering-standards | It doesn't know them | Check the repo has `CLAUDE.md` at its root on the branch you have open |
| CP2 | After a decision in a thread, check the repo | The decision is in a merged or open PR | It is only in chat or memory | Open the PR now (rule 2) |
| CP3 | Paste a handover block into another Claude | It runs the receiving preflight and states the next step in one line | It asks Chris for things the block or repo already says | Fix the template or the block, then add a line to the template's Pro Tips |
| CP4 | Search all AOP repos for the name of a tool in the roles table | Each working doc that names it needs the name for a step or setting | A doc gives a role's work to a tool by name | Name the role and link the roles table |

## Adoption

- 2026-12-12: v0.1 drafted, with the [CLAUDE.md template](templates/claude-md-template.md) (`AOP core v1`), the [handover template](templates/handover-template.md), and a pilot `CLAUDE.md` in this repo. Rollout to the other repos follows once Chris approves the pilot.
- 2026-12-28: v0.2 adds rules 5 and 6, the roles table and the What's connected table, as the first example of AOP Way principle 14 ([discussion record](docs/discussions/2026-12-28-flexible-rules-for-duet.md)). The AOP core blocks don't change: they already send every session to the Working Agreement, which links here.
- 2026-12-29: v0.3 adds Claude Docs to What's connected, for brief pages ([discussion record](docs/discussions/2026-12-29-write-briefs-on-a-page.md)).
- Open questions for the deeper discussion Chris asked for are in the [discussion record](docs/discussions/2026-12-12-keep-every-claude-on-the-aop-way.md).
