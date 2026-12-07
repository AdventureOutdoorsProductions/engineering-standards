# Version Control Practices

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org |

## Purpose

Git history is the long-term memory of every project. These rules keep that history small, readable and safe to change, so that work can be picked up again months later, by Chris or by an AI agent.

## Rules

### 1. Branches and pull requests

- `main` always holds work that has been reviewed. Do not commit to `main` directly.
- All work happens on a short-lived branch, merged by a pull request (PR).
- Branch names: `<type>/<short-topic>` (`feat/`, `fix/`, `docs/`, `chore/`), as in [Naming Conventions](naming-conventions.md) section 2. Example: `feat/ds18b20-temp-sensor`.
- A PR describes **what** changed, **why**, and **how it was tested** (for firmware: which checkpoints passed; see [Firmware and Software](firmware-and-software.md)).
- Solo work: self-review the PR diff on GitHub before merging. Reading the diff is the review step that catches committed build output and secrets.
- Merge with **squash merge** unless the individual commits are worth keeping. *(Proposed default; change if you prefer merge commits.)*

### 2. Never rewrite shared history without a decision

- No force-push to `main`, ever.
- History rewrites (for example `git filter-repo` to remove large files) need an explicit, written decision, a backup clone, and a note in the repo's lessons learned.

### 3. Commit only source, never generated output

Commit what a person wrote or chose. Do not commit what a tool can regenerate.

| Commit | Do not commit |
|---|---|
| Source code, `CMakeLists.txt`, Kconfig files | `build/`, object files, `.bin`, `.elf`, `.map` |
| Dependency manifests **and** lock files (`idf_component.yml`, `dependencies.lock`) | Downloaded dependencies (`managed_components/`, `node_modules/`, `venv/`) |
| Configuration defaults (`sdkconfig.defaults`) | Generated config (`sdkconfig`, `sdkconfig.old`) |
| Documentation, images that document something | Logs, temp files, editor caches, OS files (`.DS_Store`, `Thumbs.db`) |

- Every project folder that produces build output has a `.gitignore` **before** the first build is committed.
- In `.gitignore`, comments go on their **own line**. A `#` after a pattern (`*.exe # comment`) becomes part of the pattern and the rule silently stops working.
- Why this rule exists: in the greenhouse repo, one commit of the Zigbee on/off example added 1,680 files (the ESP-IDF `build/` and `managed_components/` trees), and the repo's history is now about 60 MiB. Removing them from the current tree is easy; removing them from history needs a rewrite.

### 4. Secrets never enter Git

- No Wi-Fi passwords, Zigbee network keys, API tokens, Home Assistant long-lived tokens or private keys in any file, including `sdkconfig`.
- Put secrets in an ignored local file and commit a template with empty values, as in [Configuration and Paths](configuration-and-paths.md).
- If a secret is committed: rotate it first, then clean up. Deleting the file does not remove it from history.

### 5. Commit messages

- First line: [Conventional Commits](naming-conventions.md#3-commits-conventional-commits) format, imperative mood, 72 characters or less. Example: `feat(temp-sensor): add DS18B20 driver with Kconfig GPIO option`.
- Body (optional): why the change was made, and anything a future reader would otherwise have to rediscover.
- One logical change per commit. For firmware, a library, ESP-IDF or Zigbee descriptor change is always its own commit.

### 6. Large and binary files

- Documentation images: compress before committing; aim for under 1 MB each.
- Outputs (STL, STEP, SVG and so on) under 10 MB are committed in the owning repo's `release/` folder. Firmware images and anything from 10 MB to 2 GB go on the GitHub Release; native design source (Fusion and so on), photos and video go in Google Drive; masters and anything over 2 GB on the DAS. No Git LFS. See [Design and Output Files](output-files.md), [ADR-0003](decisions/ADR-0003-large-outputs-in-github-releases.md) and [ADR-0004](decisions/ADR-0004-one-path-across-github-drive-and-das.md).

### 7. Releases

- Tag a version when a device or system reaches a working state worth returning to: `<project>-v<MAJOR>.<MINOR>.<PATCH>`, for example `temp-sensor-v1.0.0` ([Naming Conventions](naming-conventions.md) section 4). Repo-wide tags may drop the project prefix.
- Attach built firmware images to the GitHub Release, not to the repo tree.

## Checklist for a new repository

- [ ] README with purpose and status
- [ ] `.gitignore` for each toolchain in use
- [ ] Default branch `main`
- [ ] Branch protection on `main` (require a PR) *(proposed; not yet enabled on any AOP repo)*
- [ ] First change merged through a PR
