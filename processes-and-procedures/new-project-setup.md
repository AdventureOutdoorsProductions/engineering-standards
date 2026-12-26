# Set Up a New Project

| | |
|---|---|
| Status | Draft v0.1, not yet run for real |
| Last reviewed | 2026-12-26 |
| Applies to | Giving a capability or a long-lived system its own Claude project and, once it has files to keep, its own repository |
| Standards | [Project Organization](../project-organization.md) rules 1 and 8, [Design and Output Files](../output-files.md) rule 1, [AI Sessions and Handover](../ai-sessions-and-handover.md) |

Two parts, done at different times:

- **Part A, the Claude project.** Done up front, so an idea has a place to land. About two minutes by hand.
- **Part B, the repository.** Done when there is a first file to keep. One script, then a pull request from Claude.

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

## Preflight

Confirms the names are settled and the script can only touch the right account, so nothing has to be renamed or deleted afterwards.

| | |
|---|---|
| When to run | Checks 1 to 3 before Part A. All of them before Part B. |
| Time | About 3 minutes |
| Safety-critical | No |
| Last verified | None yet. The first pilot fills this in. |

Look, don't touch: a check observes and changes nothing. Do not start until every **STOP** item passes.

| # | Check (what, and exactly where) | Expected | If not |
|---|---|---|---|
| 1 | Safety | Not applicable: no tools, heat, power or chemicals. | |
| 2 | **GitHub website:** the setup sheet for this project | Merged, name and description approved by Chris | **STOP.** Finish and merge the sheet first. |
| 3 | **Browser:** the account shown at the bottom left of [claude.ai/code](https://claude.ai/code) | The personal Claude account | **STOP.** Switch accounts. |
| 4 | **PowerShell:** `gh --version` | A version number | **Fix.** Run `winget install --id GitHub.cli`, then open a new PowerShell window. |
| 5 | **PowerShell:** `gh auth status --hostname github.com` | The personal GitHub account is marked active | **STOP.** Run `gh auth login --hostname github.com` and sign in with the personal account. |
| 6 | **File Explorer:** `config.local.psd1` in this repo's folder | Present, with `GitHubLogin` filled in | **Fix.** Copy `config.example.psd1` to that name and fill it in. |
| 7 | **PowerShell**, in this repo's folder: `git status` | On `main`, up to date, clean | **Fix.** Run `git switch main`, then `git pull`. |

**Recovery:** a Claude project made by mistake can be archived in its **Project settings > Advanced**. A script run that stops partway is safe to run again: it skips what exists. The script never deletes anything. Deleting a repository is Chris's decision, on the GitHub website.

**After the run:** if this preflight missed something or said something wrong, fix it in the next PR and update **Last verified**.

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

## Part B. Create the repository

Start when there is a first file to keep. Until then the project works in the repositories it already has.

**B1. Preview.** In **PowerShell**, in this repo's folder, run the command below with the sheet's values. `-WhatIf` runs every check and creates nothing.

```powershell
.\tools\New-AopRepo.ps1 -Name '<repo-name>' -Description '<one line>' -WhatIf
```

- Fail: "running scripts is disabled on this system". Recover: run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, which lets scripts made on this PC or cloned with Git run and still blocks unsigned downloads.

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

**B5. Settings.** Chris follows [GitHub repository settings](github-repo-settings.md) for the new repo. The script has already added the labels in step D6.

**B6. Drive and DAS folders.** Not yet. Each is made with its first file, at the same path as the repo ([Design and Output Files](../output-files.md) rule 1). For the DAS, run the B2 command again with `-IncludeDasFolder`.

## Checkpoints

| | Do | Expected | Failure | Recovery |
|---|---|---|---|---|
| CP1 | After A6, open **Project settings > General** in the new project | The instructions match the sheet | Empty or shortened | Paste the block by hand (A6) |
| CP2 | Read Claude's answer to the first message | It names the scope, the public and private rules and the next step without help | It asks for something the sheet or repo already says | Fix the sheet or the template |
| CP3 | After B2, open the repo on the **GitHub website** | Marked **Private**, with a README on `main` | Public, or no `main` | Fix it in the repo's **Settings** before anything else goes in |
| CP4 | Run the B2 command a second time | Every line says `[exists]` | Something is created again | Stop and report it |
| CP5 | After B3, ask the project to read the new repo's README | It quotes the README | "Unable to access your repository" | Recovery in A4 |

## Doing several

Pilot **one** end to end, fix this page and the template, then run the rest one step at a time: all the setup sheets in one PR, then all the projects ([Pilot and Production Runs](../pilot-and-production-runs.md)).

## Pro Tips

None yet.
