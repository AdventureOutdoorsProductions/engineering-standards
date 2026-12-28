# Give Home Assistant its own project

| | |
|---|---|
| Started | 2026-12-26 |
| Last updated | 2026-12-28 |
| Repo and part path | engineering-standards/processes-and-procedures/ |
| Status | Open |
| PRs | [36](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/36) |
| Thread | Move Home Assistant into its own project |

Summary only. The full record, with its transcript, is in a private repo: see Related records.

## What started it

Home Assistant is getting its own Claude project and its own repository, `ha-config`, set up with the [new project procedure](../../processes-and-procedures/new-project-setup.md).

## Context at the time

The repository was created on 2026-12-28, in the first real run of `New-AopRepo.ps1`. The procedure asks for a row in the repository settings table for each new repo.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Add a row for `ha-config` | Chosen | Step B4 of the procedure |
| Bring the other missing repos into the table | Parked | Their settings haven't been checked, and it is a separate change |

## Where we landed

The [settings table](../../processes-and-procedures/github-repo-settings.md) lists `ha-config`: private, secret scan by CI, `trufflehog` as the check to require.

## Open questions and parked ideas

- `fabrication`, `imagination-forge` and `wr4vr-meshcore` are not in the settings table yet.

## What it produced

- One row in [GitHub Repository Settings](../../processes-and-procedures/github-repo-settings.md)

## Related records

- [Give Home Assistant its own project](https://github.com/AdventureOutdoorsProductions/esphome-devices/blob/main/docs/discussions/2026-12-26-home-assistant-gets-its-own-project.md) (private): the full record
- [Automate setting up new projects](2026-12-26-automate-new-project-setup.md)

## Looking back

None yet.

## Transcript

Not applicable: it is in the full record.
