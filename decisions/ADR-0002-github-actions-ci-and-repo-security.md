# ADR-0002: GitHub Actions CI, pinned actions, and free-tier repo security

| | |
|---|---|
| Status | Accepted (Chris merged it, 2026-12-06) |
| Date | 2026-12-05 |
| Deciders | Chris (decision), Claude (research and recommendation) |

## Context

- AOP repos hold ESP-IDF firmware (XIAO ESP32-C5, ESP-IDF v6.1.1, esp-zigbee-lib 2.1.0) and ESPHome device YAML (ESP32-WROOM-32). Until now nothing checked that a PR still builds.
- "Main always works" and "every change goes through a reviewed PR" are AOP Way principles.
- The org is on GitHub Free. On Free, rulesets and branch protection are enforced only on public repos, and GitHub secret scanning is available only on public repos. greenhouse, esphome-devices, zigbee-devices, meshcore, ham-shack and aop-ai are private.
- Chris is the only reviewer and is the author of record on PRs opened from Claude sessions, so a required approval would block every merge.

## Decision

1. **GitHub Actions on GitHub-hosted Ubuntu runners** for CI in every repo that has buildable content.
2. **ESP-IDF builds run in Espressif's `espressif/idf:v6.1.1` container** with `idf.py set-target esp32c5 build`. **ESPHome configs are validated with `esphome config`**, using the ESPHome version pinned in the repo's `requirements.txt` and dummy secrets from the committed example file.
3. **Path-filtered builds end in a "result" job** that always reports and is the required check.
4. **Every action is pinned to a commit SHA**; Dependabot proposes monthly, grouped updates (plus `pip` in ESPHome repos).
5. **Secret scanning:** GitHub's native scanning and push protection on public repos; a TruffleHog OSS workflow on private repos.
6. **Rulesets on `main`** (require PR, 0 approvals, required checks, no force push, no deletion) on every repo where the plan enforces them. Private repos rely on the working agreement until the org moves to GitHub Team.
7. GitHub Projects idea board at the org level, columns following the AOP lifecycle.

## Alternatives considered

- **`espressif/esp-idf-ci-action`.** Works, but is a wrapper around the same container with more inputs to pin. The plain container is the proven path and is what a local Docker build would use.
- **Full ESPHome compile in CI.** Catches more (C++ errors in lambdas), but takes several minutes per node and downloads a toolchain per board. Validation first; add compile for nodes with lambdas later if validation proves not enough.
- **Gitleaks action.** Requires a paid licence key for organization accounts. TruffleHog OSS is free.
- **GitHub Team (about $4 per user per month).** Gives enforced rulesets on private repos and makes required checks real. Not needed yet; revisit if a broken main ever slips through.
- **Tag-pinned actions (`@v7`).** Simpler, but a moved tag can change what runs. SHA pins plus Dependabot keep both safety and freshness.

## Consequences

- Every PR shows a build or validation result before Chris merges.
- About 5 to 10 minutes of Actions time per firmware PR. Private repos on Free get 2,000 minutes a month, which is ample at current volume.
- Dependabot PRs arrive monthly and need a merge like any other PR.
- On private repos nothing technically stops a merge with a red check. The rule is: do not merge red.

## Links

- [CI and repository security](../ci-and-repo-security.md)
- [GitHub repository settings](../processes-and-procedures/github-repo-settings.md)
- [ADR-0001](ADR-0001-esp-zigbee-lib-2-1-0.md)
- [GitHub's plans](https://docs.github.com/en/get-started/learning-about-github/githubs-plans)
- [GitHub security features](https://docs.github.com/en/code-security/getting-started/github-security-features)
