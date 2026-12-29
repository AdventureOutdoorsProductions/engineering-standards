# Set Up a New Project

| | |
|---|---|
| Status | Draft v0.4. Part A piloted once (Forge Bench, 2026-12-26). Part B: B1 and B2 piloted once (Program, 2026-12-28), the rest not yet run. |
| Last reviewed | 2026-12-28 |
| Applies to | Giving a capability or a long-lived system its own Claude project and, once it has files to keep, its own repository |
| Standards | [Project Organization](../project-organization.md) rules 1 and 8, [Design and Output Files](../output-files.md) rule 1, [AI Sessions and Handover](../ai-sessions-and-handover.md) |

Two parts, done at different times:

- **Part A, the Claude project.** Done up front, so an idea has a place to land. About two minutes by hand.
- **Part B, the repository.** Done when there is a first file to keep. One script, then a pull request from Claude.

A Program often needs its own repository from the start. Then the order changes: see [When the repository comes first](#when-the-repository-comes-first).

| Piece | Who or what makes it | When |
|---|---|---|
| Setup sheet | Claude, by PR, from the [template](../templates/claude-project-template.md) | Before Part A |
| Claude project | Chris, in the **New project** dialog | Part A |
| Project instructions | The new project's Claude, from the setup sheet | Part A |
| GitHub repository and labels | [`tools/New-AopRepo.ps1`](../tools/New-AopRepo.ps1), run by Chris | Part B |
| Starter files | Claude, by PR in the new repository | Part B |
| Google Drive folder | Claude, through the Drive connector | With the first file that belongs in Drive |
| DAS folder | The same script with `-IncludeDasFolder` | With the first file that belongs on the DAS |

**Why the project is made by hand.** [Anthropic's Projects guide](https://code.claude.com/docs/en/claude-projects) (checked 2026-12-26) describes creating one only in the browser, the desktop app or the mobile app. It says projects aren't available in the terminal CLI, and it names no API or command that creates one. Check again before each big batch.

## Project types

Every project has a **type**, so projects of one type are all set up the same way. Pick the type before writing the setup sheet.

| | Forge Bench | Program |
|---|---|---|
| For | A capability of the shop | A long-running effort with its own goals |
| Name | `<Capability> Forge Bench` | The effort's own name |
| Starting repos | `engineering-standards` and the private repo that holds the bench pages | `engineering-standards` and the effort's own repos |
| Starting documents | A bench page from the [Forge Bench template](../templates/forge-bench-template.md) and a row in the capability list | An idea brief that Chris has approved, or a [handover](../templates/handover-template.md) when the work moves from another project |
| Where files go | `benches/<bench>/` beside the bench page, until the first file with no home there. Then its own repo (Part B) | Its own repos from the start. If one doesn't exist yet, [the repository comes first](#when-the-repository-comes-first) |
| Front desk access (step A7) | **On**, unless the setup sheet says Off with a reason | **Off**, unless the setup sheet says On |
| Setup sheet | Beside the bench pages | `docs/handover/` in the effort's main private repo. If that doesn't exist yet, `docs/handover/` in the private repo closest to the work |
| Example | Any bench in the capability list | WR4VR MeshCore |

**The same for every type:** the `AOP PROJECT CORE` block in the [setup sheet template](../templates/claude-project-template.md), which links the project to the AOP Way, the standards, the PR rules and how Chris works. It is copied word for word and carries a version, like the core block in `CLAUDE.md`.

**What does the linking.** The project's instructions do, loaded by its first message in step A6. The script only makes the repository, its labels and its DAS folder. The pickup check shows that the instructions arrived.

**A new type** is added only when a real project fits neither: propose it, Chris approves, add a column here. The main AOP project is the front desk. There is only one, so it is not a type.

**Projects made before types existed** keep working. They move to the core block the next time their instructions change.

### Pickup check

The new project's Claude runs this from its first message and shows Chris the result. Every row must say Yes before work starts.

| # | Question | How to answer |
|---|---|---|
| 1 | Do the project's instructions match the sheet, including the `AOP PROJECT CORE` version? | Compare the two texts. Name any line that differs. |
| 2 | Can you read every repository on the sheet? | Quote the first line of each `CLAUDE.md` section called "Purpose". |
| 3 | Have you read The AOP Way and the Working Agreement? | Name the principle this project will lean on first, and why. |
| 4 | Is the sheet's "What to know on day one" in project memory? | Name the memory files. |
| 5 | Do you know what stays out, and what is private? | State both in one line each. |

A row that says No is fixed first: load the instructions by hand (A6), or fix the repository access (A4).

## Preflight

Confirms the names are settled and the script can only touch the right account, so nothing has to be renamed or deleted afterwards.

| | |
|---|---|
| When to run | Checks 1 to 3 before Part A. All of them before Part B, so all of them at the start when the repository comes first. |
| Time | About 3 minutes |
| Safety-critical | No |
| Last verified | 2026-12-26, Part A for the first Forge Bench project. 2026-12-28, Part B steps B1 and B2 on Windows PowerShell 5.1. |

Look, don't touch: a check observes and changes nothing. Do not start until every **STOP** item passes.

| # | Check (what, and exactly where) | Expected | If not |
|---|---|---|---|
| 1 | Safety | Not applicable: no tools, heat, power or chemicals. | |
| 2 | **GitHub website:** the setup sheet for this project | Merged, name and description approved by Chris | **STOP.** Finish and merge the sheet first. |
| 3 | **Browser:** the account shown at the bottom left of [claude.ai/code](https://claude.ai/code) | The personal Claude account | **STOP.** Switch accounts. |
| 4 | **PowerShell:** `gh --version` | A version number | **Fix.** Run `winget install --id GitHub.cli`, then open a new PowerShell window. |
| 5 | **PowerShell:** `gh auth status --hostname github.com` | The personal GitHub account is marked active | **STOP.** Run `gh auth login --hostname github.com` and sign in with the personal account. |
| 6 | **PowerShell:** `Test-Path "$HOME\AOP\engineering-standards"`, which asks whether this repo's folder is on this PC. If you keep it somewhere else, use that path. | `True` | **Fix.** Run `gh repo clone AdventureOutdoorsProductions/engineering-standards "$HOME\AOP\engineering-standards"`, which downloads a copy into an `AOP` folder in your user folder. |
| 7 | **PowerShell:** go to that folder with `Set-Location "$HOME\AOP\engineering-standards"`, then `git status` | On `main`, up to date, clean | **Fix.** Run `git switch main`, then `git pull`. |
| 8 | **File Explorer:** `config.local.psd1` in that folder | Present, with `GitHubLogin` filled in | **Fix.** Copy `config.example.psd1` to that name and fill it in. A fresh copy of the repo never has it. |
| 9 | **PowerShell**, in the window you will use for Part B: `Get-ExecutionPolicy`, which shows whether this window may run scripts | `RemoteSigned`, `Unrestricted` or `Bypass` | **Fix.** Run `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force`. It allows scripts in this window only and ends when you close it, so a new window needs it again. |

**Recovery:** a Claude project made by mistake can be archived in its **Project settings > Advanced**. A script run that stops partway is safe to run again: it skips what exists. The script never deletes anything. Deleting a repository is Chris's decision, on the GitHub website.

**After the run:** if this preflight missed something or said something wrong, fix it in the next PR and update **Last verified**.

## When the repository comes first

For a project, usually a Program, that needs a repository of its own from day one. The steps are the same; only the order and who does two of them change. "The preparing thread" is the thread that wrote the setup sheet.

| Order | Step | What is different |
|---|---|---|
| 1 | B1 and B2 | Nothing |
| 2 | B4 | The preparing thread opens the starter pull request, because the new project doesn't exist yet. Chris first adds the new repository to that thread's project, as in B3. |
| 3 | Chris merges the starter pull request | Wait for this. The [pickup check](#pickup-check) reads the new repository's `CLAUDE.md`, which arrives with it. |
| 4 | B5 | Nothing |
| 5 | A1 to A8 | A4 adds the new repository with the others, so B3 is not needed for the new project. |

The setup sheet stays where it was written. The new repository's starter `README.md` links to it.

## Part A. Create the Claude project

Claude gives these to Chris one at a time, with the values from the setup sheet filled in.

**A1. Open the dialog.** In a **browser**, go to [claude.ai/code/projects/browse](https://claude.ai/code/projects/browse) and click **New project**.

**A2. Name it.** Paste the sheet's **Name**.

**A3. Give it its goal.** Paste the sheet's **Goal** into **What do you want to work on?**

**A4. Add the repositories.** Under **Context**, click **+** and add each repository on the sheet.
- Fail: a repository isn't offered. Recover: on the **GitHub website**, open the organization's **Settings > GitHub Apps > Claude > Configure** and check that it covers that repository.

**A5. Create it.** Leave **Project coordinator** on if the switch is shown, then click **Create project**.

**A6. Send the first message.** Paste the sheet's **First message** into the message box and send it. It asks Claude to set the project's instructions from the sheet, so they don't have to be pasted by hand.
- Fail: Claude says it can't change the instructions. Recover: click the gear in the project header, open **General > Project instructions**, and paste the block from the sheet.

**A7. Set the front desk's access.** In the new project, click the gear in the project header, open **General**, and set **Let Claude access this project from elsewhere** to what the sheet says.
- Expect: the front desk (the main AOP project) can answer a question about this project.
- Know what it opens. There is no setting for the front desk alone: **On** lets Claude in **all** of Chris's projects, and in Claude Duet, read this project's conversation, threads, files and instructions, and sometimes its memory. It can also stop, rename, archive or restore its threads ([Anthropic's guide](https://code.claude.com/docs/en/claude-projects), checked 2026-12-26). A bench whose content should stay put is set to Off on its sheet.
- With it Off, the front desk can still pass messages to the project, because **Let this project and other projects message each other** is a separate setting. Leave that one on.

**A8. Tell Chris it is ready.** End the setup with these words: "You're ready. Type in the message box of the <Name> project in Claude. There is no need to start anything first."

## Part B. Create the repository

Start when there is a first file to keep. Until then the project works in the repositories it already has. If the project itself doesn't exist yet, follow [When the repository comes first](#when-the-repository-comes-first).

**B1. Preview.** In **PowerShell**, in this repo's folder, run the command below with the sheet's values. `-WhatIf` runs every check and creates nothing.

```powershell
.\tools\New-AopRepo.ps1 -Name '<repo-name>' -Description '<one line>' -WhatIf
```

- Fail: "running scripts is disabled on this system". Recover: do the fix in preflight check 9, then run the command again. Windows blocks scripts by default.

**B2. Create.** Run the same command without `-WhatIf`.

**B3. Add it to the project.** In the **browser**, in the new project's conversation, send: `Add the <repo-name> repository to this project.`

**B4. Claude opens the starter pull request** in the new repository, on a `chore/repo-starter` branch, holding:

| File | From |
|---|---|
| `README.md` | [README template](https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/readme-template.md) |
| `CLAUDE.md` | [CLAUDE.md template](../templates/claude-md-template.md); the sheet's repository section fills in "This repo" |
| `.gitignore` | [gitignore template](../templates/gitignore-template), plus the repo's own build output |
| `docs/discussions/README.md` and the first record | [Discussion record template](../templates/discussion-record-template.md) |
| `.github/workflows/secret-scan.yml`, `.github/dependabot.yml` | Copied from a sibling private repo ([CI and Repository Security](../ci-and-repo-security.md) section 1) |

Claude also opens a one-line PR here that adds the repo to the table in [GitHub repository settings](github-repo-settings.md).

**B5. Settings.** Chris follows [GitHub repository settings](github-repo-settings.md) for the new repo. Skip step D6 on that page: the script has already added those labels.

**B6. Drive and DAS folders.** Not yet. Each is made with its first file, at the same path as the repo ([Design and Output Files](../output-files.md) rule 1). For the DAS, run the B2 command again with `-IncludeDasFolder`.

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | After A6, open **Project settings > General** in the new project | The instructions match the sheet | Empty or shortened | Paste the block by hand (A6) |
| CP2 | Read the [pickup check](#pickup-check) in Claude's answer to the first message | Every row says Yes | It asks for something the sheet or repo already says | Fix the sheet or the template |
| CP3 | After A7, ask the front desk what the new project is working on | It answers when access is On, and asks for access when it is Off | The answer doesn't match the sheet | Check the switch in the new project's **Project settings > General**. If the front desk asks for access to an Off project, choose no: **Always allow** turns the switch on |
| CP4 | After B2, open the repo on the **GitHub website** | Marked **Private**, with a README on `main` | Public, or no `main` | Fix it in the repo's **Settings** before anything else goes in |
| CP5 | Run the B2 command a second time | Every line says `[exists]` | Something is created again | Stop and report it |
| CP6 | After B3 (or A6, when the repository comes first), ask the project to read the new repo's README | It quotes the README | "Unable to access your repository" | Recovery in A4 |

## Doing several

Pilot **one of each type** end to end, fix this page and the template, bring the pilot's sheet up to date, then run the rest of that type one step at a time: all the setup sheets in one PR, then all the projects ([Pilot and Production Runs](../pilot-and-production-runs.md)).

## Pro Tips

- Always name the thing you ask about. "Have you created the Kitchen Forge Bench project in Claude?" is clear. "Have you created it yet?" could mean the project, the repo or the page. (First pilot)
- After the last step, say that setup is over and where to type. In the first pilot it wasn't clear whether a session had to be started inside the project first. That is now step A8.
