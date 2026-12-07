# Decision Records (ADRs)

A decision record captures one decision: the context, what was decided, what else was considered, and the consequences. Write one when someone would otherwise have to rediscover why something is the way it is ([The AOP Way](../the-aop-way.md) principle 4).

## Rules

- File name: `decisions/ADR-NNNN-kebab-title.md`, numbered in order and never reused. Each repo keeps its own `decisions/` folder; org-wide decisions go here.
- Start from the [decision record template](https://github.com/AdventureOutdoorsProductions/.github/blob/main/templates/decision-record.md): `# ADR-NNNN: Title`, a Status / Date / Deciders table, then Context, Decision, Alternatives considered, Consequences, Links.
- Status: `Proposed`, `Accepted`, or `Superseded by ADR-NNNN`. Do not rewrite an accepted ADR; write a new one that supersedes it.
- Claude drafts; Chris decides and is listed as a decider.

## Index

| ADR | Title | Status |
|---|---|---|
| [ADR-0001](ADR-0001-esp-zigbee-lib-2-1-0.md) | Use esp-zigbee-lib 2.1.0 (latest stable), pinned | Accepted |
| [ADR-0002](ADR-0002-github-actions-ci-and-repo-security.md) | GitHub Actions CI, pinned actions, and free-tier repo security | Accepted |
| [ADR-0003](ADR-0003-large-outputs-in-github-releases.md) | Large outputs go in GitHub Releases, not Git LFS | Proposed |
| [ADR-0004](ADR-0004-one-path-across-github-drive-and-das.md) | One folder path across GitHub, Google Drive and the DAS | Proposed |
