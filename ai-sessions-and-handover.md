# AI Sessions and Handover

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-12 |
| Applies to | Every AI-agent session on AOP work, on any Claude surface: project threads on claude.ai, Claude Code (VS Code, terminal, cloud), the Claude apps, and any other Claude Chris works with |
| Works with | [Working Agreement](working-agreement.md), [The AOP Way](the-aop-way.md), [Knowledge Preservation](knowledge-preservation.md), [Project Organization](project-organization.md) section 5 |

## Purpose

Chris works with Claude in more than one place, and each place starts with an empty memory. In his words (2026-12-12):

> Especially as I use more and more Claude systems, I see repeating myself to other Claudes as wasteful. I repeat things for humans, because we aren't always the best at being "taught" once what a process is. I have expectations that Claude excels at that (at least within one Claude area), the key will be making sure other Claudes are brought up to speed.

Teach once, in the repo, and every Claude picks it up. This standard says how:

1. Every repo has a short `CLAUDE.md` that points every Claude to the AOP Way and to this repo's own rules.
2. A decision reaches other Claudes only when it is merged into a repo.
3. Work that moves from one Claude to another carries a paste-ready handover block.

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

## Where each Claude gets its instructions

| Claude surface | Reads automatically | What to do |
|---|---|---|
| Claude Code in a repo (VS Code, terminal, cloud) | The repo's `CLAUDE.md`, and `CLAUDE.md` files in parent folders | Nothing more. Paste a handover block if the work started elsewhere. |
| claude.ai project threads | The project's instructions and project memory | Project instructions point to engineering-standards and this standard. |
| Any other Claude app or chat | Nothing about AOP | Paste a handover block as the first message. |

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | Open a new Claude Code session in a repo and ask "What rules do you follow here?" | It names the AOP Way, the PR rules and the follow-the-standards rule, and links engineering-standards | It doesn't know them | Check the repo has `CLAUDE.md` at its root on the branch you have open |
| CP2 | After a decision in a thread, check the repo | The decision is in a merged or open PR | It is only in chat or memory | Open the PR now (rule 2) |
| CP3 | Paste a handover block into another Claude | It runs the receiving preflight and states the next step in one line | It asks Chris for things the block or repo already says | Fix the template or the block, then add a line to the template's Pro Tips |

## Adoption

- 2026-12-12: v0.1 drafted, with the [CLAUDE.md template](templates/claude-md-template.md) (`AOP core v1`), the [handover template](templates/handover-template.md), and a pilot `CLAUDE.md` in this repo. Rollout to the other repos follows once Chris approves the pilot.
- Open questions for the deeper discussion Chris asked for are in the [discussion record](docs/discussions/2026-12-12-keep-every-claude-on-the-aop-way.md).
