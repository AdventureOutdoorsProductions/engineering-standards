# GitHub Repository Settings (owner-only steps)

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-28 |
| Who | Chris (org owner). Claude cannot change these settings. |
| Standard | [CI and repository security](../ci-and-repo-security.md) |

Every step happens on the **GitHub website** (github.com), signed in as the org owner. Do one step, check the result, then go to the next. GitHub moves buttons now and then; if a name below does not match, look for the closest match on the same page.

Org repos, checked 2026-12-07. `ha-config` was added 2026-12-28. Use this table to know which parts apply to each repo.

| Repo | Visibility | Part B3: secret scanning | Part C: ruleset on `main` | Part C5: checks to require |
|---|---|---|---|---|
| engineering-standards | Public | Yes, turn it on | Enforced | None (no CI) |
| .github | Public | Yes, turn it on | Enforced | None (no CI) |
| portfolio | Public | Yes, turn it on | Enforced | None (no CI) |
| greenhouse | Private | Not available; CI scan instead | Create it; not enforced on Free | `Firmware build result`, `trufflehog`, `Settings guard` |
| zigbee-devices | Private | Not available; CI scan instead | Create it; not enforced on Free | `Firmware build result`, `trufflehog`, `Settings guard` |
| esphome-devices | Private | Not available; CI scan instead | Create it; not enforced on Free | `ESPHome validate result`, `trufflehog` |
| meshcore | Private | Not available; no CI scan yet | Create it; not enforced on Free | None (no CI yet) |
| ham-shack | Private | Not available; no CI scan yet | Create it; not enforced on Free | None (no CI yet) |
| aop-ai | Private | Not available; no CI scan yet | Create it; not enforced on Free | None (no CI yet) |
| ha-config | Private | Not available; CI scan instead | Create it; not enforced on Free | `trufflehog` |

Parts A, B2 (Dependabot) and D apply to every repo. For a repo with "None" in the last column, skip step C5.

If a repo is added or gets CI, update this table in the same PR.

---

## Part A. Org-wide settings (once)

**A1. Open the org settings.**
On the **GitHub website**, go to `https://github.com/AdventureOutdoorsProductions`, then click **Settings** (top bar of the org page).
- Expect: the org settings page with a left sidebar.
- Fail: no Settings tab. Recover: you are not signed in as an owner; sign in with the owner account.

**A2. Make the Actions token read-only by default.**
In the left sidebar, click **Actions**, then **General**. Scroll to **Workflow permissions**, choose **Read repository contents and packages permissions**, leave **Allow GitHub Actions to create and approve pull requests** unticked, and click **Save**.
- Expect: a green "saved" banner.

**A3. Allow only actions from GitHub, verified creators and named actions.**
On the same page, under **Policies**, choose **Allow AdventureOutdoorsProductions, and select non-AdventureOutdoorsProductions, actions and reusable workflows**. Tick **Allow actions created by GitHub**. In the box **Allow specified actions and reusable workflows**, paste:
```
trufflesecurity/trufflehog@*
```
Click **Save**.
- Expect: saved banner.
- Fail later: a workflow fails with "action is not allowed". Recover: add that action's `owner/name@*` here.

**A4. Turn on the security features for all repos.**
In the left sidebar, click **Code security**, then **Configurations**. Choose **GitHub recommended** and click **Apply to** → **All repositories**. Confirm.
- Expect: every repo listed with the configuration attached. On private repos, only the free features (dependency graph, Dependabot alerts and security updates) take effect; secret scanning applies to the public repos.
- Fail: GitHub asks for a paid plan. Recover: cancel, and do Part B for each repo by hand instead.

**A5. Make new repos get the same settings.**
On the same **Configurations** page, set the recommended configuration as the **default for new repositories** (the option may be under the configuration's **⋯** menu).

---

## Part B. Per repo: security (skip if A4 worked)

Do B1 to B3 for each repo, starting with greenhouse.

**B1. Open the repo's security settings.**
Go to `https://github.com/AdventureOutdoorsProductions/<repo>`, click **Settings**, then **Advanced Security** (or **Code security**) in the left sidebar.

**B2. Turn on Dependabot.**
Click **Enable** for **Dependency graph** (if shown), **Dependabot alerts**, and **Dependabot security updates**.
- Expect: each shows **Disable** afterwards, meaning it is on.

**B3. Public repos only: turn on secret scanning.**
Click **Enable** for **Secret Protection** (or **Secret scanning**), then for **Push protection**.
- Expect: both on. A push containing a token is now blocked before it lands.

---

## Part C. Per repo: protect `main` with a ruleset

On GitHub Free, rulesets are **enforced only on public repos**. For private repos GitHub lets you create the ruleset but shows that it is not enforced. Create it anyway: it starts working the day the org moves to GitHub Team, and it documents the rule.

Do C1 to C6 for each repo. For repos that have CI, merge this thread's CI PR first, so the check names exist.

**C1. Open rulesets.**
In the repo, click **Settings**, then **Rules** → **Rulesets** in the left sidebar. Click **New ruleset** → **New branch ruleset**.

**C2. Name and target it.**
Ruleset name: `protect-main`. Enforcement status: **Active**. Under **Target branches**, click **Add target** → **Include default branch**.

**C3. Leave the bypass list empty.**
Do not add yourself. Main must go through a PR for everyone, including the owner.

**C4. Tick these rules.**
- **Restrict deletions**
- **Block force pushes**
- **Require a pull request before merging**, with **Required approvals = 0** (you cannot approve your own PRs; the PR itself is the review). Tick **Require conversation resolution before merging**.

**C5. Add required checks (repos with CI only).**
Tick **Require status checks to pass**, click **Add checks**, and type each name from the table at the top (for example `Firmware build result`, then `trufflehog`, then `Settings guard`). Pick the entries that show **GitHub Actions** as the source.
- Fail: the check name is not offered. Recover: the CI PR is not merged yet, or no PR has run it yet; come back after one PR has run.
- Never add `Build zigbee-devices/...` or `Detect firmware changes`. They are skipped on PRs that do not touch firmware, and a skipped required check blocks the PR.

**C6. Save.**
Click **Create**.
- Expect: the ruleset listed as **Active** (public repos) or with a note that it is not enforced on this plan (private repos).
- Check: try to push straight to main from VS Code. On a public repo it is rejected.
- Recover if something blocks all merges: open the ruleset and set Enforcement status to **Disabled**, then fix the rule.

---

## Part D. Idea board (GitHub Projects)

**D1. Create the project.**
Go to `https://github.com/orgs/AdventureOutdoorsProductions/projects` and click **New project**. Pick the **Board** template. Name it `AOP Idea Board`. Click **Create project**.

**D2. Set the columns to the AOP lifecycle.**
The board's columns come from the **Status** field. Click the **⋯** at the top of a column → **Edit details** to rename, or **+** at the right to add. Make these columns, in order:
`Idea`, `Brief`, `Design`, `Build`, `Verify`, `Release`, `Improve`, `Parked`.
Delete the template's `Todo`, `In Progress` and `Done`.

**D3. Add a Repo field to the view.**
Click the view's **▾** menu → **Fields** and tick **Repository** and **Labels**, so each card shows where it lives.

**D4. Auto-add new ideas.**
Click **⋯** (top right of the project) → **Workflows** → **Auto-add to project**. Click **Edit**, pick the repo `.github`, set the filter to `is:issue label:idea`, and click **Save and turn on workflow**.
- Note: GitHub Free allows one auto-add workflow per project. Ideas from other repos can be added by hand with the issue's **Projects** sidebar.

**D5. Set new items to Idea.**
Still under **Workflows**, open **Item added to project**, set Status to **Idea**, and turn it on.

**D6. Create the labels the issue forms use.**
The org issue forms apply the labels `idea` and `task`, but only if each repo has them. For each repo: **Issues** tab → **Labels** → **New label**, name `idea`, then again for `task`.
- Faster for every future repo: org **Settings** → **Repository** → **Repository defaults** (or **Repository labels**) → add `idea` and `task` there. That only affects repos created afterwards.

**D7. Test it.**
In the `.github` repo, click **Issues** → **New issue** → **Idea**, fill it in, and submit.
- Expect: the issue appears on **AOP Idea Board** in the **Idea** column within a minute.
- Fail: it does not appear. Recover: check D4's filter, and that the issue has the `idea` label (D6).

---

## Links

- [CI and repository security](../ci-and-repo-security.md)
- [ADR-0002](../decisions/ADR-0002-github-actions-ci-and-repo-security.md)
- [GitHub's plans](https://docs.github.com/en/get-started/learning-about-github/githubs-plans)
