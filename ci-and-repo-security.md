# CI and Repository Security

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org |
| Decision | [ADR-0002](decisions/ADR-0002-github-actions-ci-and-repo-security.md) |

## Purpose

[The AOP Way](the-aop-way.md) says main always works and every change goes through a reviewed PR. CI is how "works" gets checked on every PR without anyone having to remember. Repository security settings stop secrets and unsafe changes from reaching main.

## 1. CI checks by repository type

| Repo holds | Workflow file | Check to require | What it proves |
|---|---|---|---|
| ESP-IDF firmware (XIAO ESP32-C5) | `.github/workflows/firmware-build.yml` | **Firmware build result** | Every C5 project compiles with the pinned ESP-IDF (v6.1.1, `espressif/idf:v6.1.1` image) for `esp32c5` |
| ESPHome device YAML (ESP32-WROOM-32) | `.github/workflows/esphome-validate.yml` | **ESPHome validate result** | Every node YAML passes `esphome config` with the pinned ESPHome version |
| Repo with VS Code settings committed | `.github/workflows/settings-guard.yml` | **Settings guard** | No `idf.currentSetup`, drive-letter paths or COM ports in committed `.vscode` settings ([Configuration and paths](configuration-and-paths.md)) |
| Private repo, any content | `.github/workflows/secret-scan.yml` | **trufflehog** | No credentials in the PR's commits (TruffleHog OSS) |
| Public repo | none needed | n/a | GitHub's own secret scanning and push protection (free on public repos) |

Rules:

- A check that is required must report on **every** PR. Path-filtered workflows end with a small "result" job that passes when the build was skipped because nothing relevant changed. Never mark a path-filtered job itself as required, or PRs that do not touch it wait forever.
- Builds run in the vendor's official container or with the vendor's pinned tool version, never "latest".
- CI never needs real secrets. ESPHome validation uses dummy values generated from the committed `secrets.example.yaml`.
- Firmware binaries are kept as run artifacts for 14 days for convenience. Releases (tags) are the place for binaries that matter.
- New project in an existing repo: add its folder to the workflow's `matrix`. New repo: copy the workflow from a sibling repo.

## 2. Pinning and updates

- Every third-party action is pinned to a full commit SHA with the version in a comment, for example `actions/checkout@3d3c42e... # v7.0.1`. A tag can be moved; a SHA cannot.
- Every repo with workflows has `.github/dependabot.yml` for `github-actions`, monthly, grouped into one PR. ESPHome repos also add `pip` for `requirements.txt`.
- ESP-IDF components (`idf_component.yml`) are not supported by Dependabot. They are upgraded by hand, as their own tested PR ([ADR-0001](decisions/ADR-0001-esp-zigbee-lib-2-1-0.md)).
- A Dependabot PR is an ordinary PR: CI must pass and Chris merges it. Firmware-affecting upgrades also need a bench test before merge.

## 3. Workflow security

- Top-level `permissions: contents: read`. Grant more only to the job that needs it.
- Trigger on `pull_request`, never `pull_request_target`.
- Pass `${{ }}` values into `run:` scripts through `env:`, not by pasting them into the script.
- No self-hosted runners for now.

## 4. Repository settings (Chris, on the GitHub website)

These are settings only an owner can change. The one-at-a-time steps are in [GitHub repository settings](processes-and-procedures/github-repo-settings.md).

| Setting | Public repos (Free plan) | Private repos (Free plan) |
|---|---|---|
| Ruleset on `main`: require PR, block force push and deletion, require checks | Available | **Not enforced on Free.** Needs GitHub Team. Until then, the PR rule is followed by agreement and CI still reports on every PR |
| Secret scanning and push protection | Available, turn on | Not available on Free; TruffleHog workflow instead |
| Dependabot alerts and security updates | Turn on | Turn on |
| Actions default `GITHUB_TOKEN` permissions | Read only | Read only |

Required approvals stay at **0**: Chris is the only reviewer, and GitHub does not let the PR author approve their own PR. The PR itself is the review.

## Links

- [ADR-0002](decisions/ADR-0002-github-actions-ci-and-repo-security.md)
- [GitHub repository settings](processes-and-procedures/github-repo-settings.md)
- [Version control practices](version-control-practices.md)
- [Configuration and paths](configuration-and-paths.md)
