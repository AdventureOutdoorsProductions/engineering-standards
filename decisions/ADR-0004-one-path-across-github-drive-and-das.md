# ADR-0004: One folder path across GitHub, Google Drive and the DAS

| | |
|---|---|
| Status | Proposed |
| Date | 2026-12-07 |
| Deciders | Chris (decision), Claude (research and recommendation) |

## Context

- AOP design work produces three kinds of files: text and small outputs (README, STL, SVG), native design files that are binary and change often (Fusion 360, LightBurn, Vectric), and very large media and archives (video, raw photos, scans).
- Chris keeps a 64 TB DAS with hundreds of thousands of files in thousands of folders; finding the right file is already hard. Google Drive holds drafts, photos and family docs. GitHub is the source of truth for technical docs.
- [ADR-0003](ADR-0003-large-outputs-in-github-releases.md) settled size limits for outputs in GitHub but not where native source, machine files or masters go, or how the three places relate.
- Git stores every version of a binary in full, so a native CAD file saved 50 times adds 50 copies to the repo forever.

## Decision

1. **Three homes, one path.** Every part has a *part path*, `<repo>/<folder in repo>`. The same path is used under `Adventure Outdoors Productions/Engineering/` in Google Drive and under `AOP-Engineering\` on the DAS.
2. **GitHub** holds READMEs, code source, outputs under 10 MB and **proven** machine files under 10 MB (`release/machine-files/`). Larger outputs and firmware go on the GitHub Release (ADR-0003).
3. **Google Drive** holds native design source (`source/`), versioned at each release, and shareable photos, video and docs.
4. **The DAS** holds full-resolution masters, raw media, scans, archives and anything over 2 GB. Existing DAS files stay where they are; only new or re-activated work uses `AOP-Engineering\`.
5. **Fusion 360** designs live in the Fusion cloud and are exported as `<part>-v<version>.f3d` to Drive at each release.
6. File names carry the version, and machine files also carry the machine and material slugs, so a file on a USB stick or printer still says what it is.

## Alternatives considered

- **Native CAD in GitHub.** Keeps everything in one place, but binary files that change often bloat history, and Fusion files can pass 10 MB. Git LFS would help but needs setup on every PC and counts against the 10 GiB monthly bandwidth (ADR-0003).
- **Never commit machine files (the v0.1 rule).** Smallest repo, but a proven G-code for the print farm or a laser job that worked would have to be re-sliced and re-checked each time. Committing only proven files keeps repeat jobs one click away.
- **Different folder trees per place.** Each place could be organized its own way, but then finding a project in one place does not tell you where it is in the others. One path removes that guesswork.
- **Reorganize the whole DAS now.** Too large to do safely, and most of it is not active. A filename search tool finds old files; the tree applies to new work.

## Consequences

- From a part's README, the Drive folder is one click away and the DAS folder is a known path.
- A release takes three small steps: commit outputs, export native source to Drive, add the index row.
- Folder names must be chosen carefully up front, because renaming means renaming in three places.
- Machine and material slugs need a list, kept in the standard, that grows as machines are added.

## Links

- [Design and Output Files](../output-files.md)
- [ADR-0003](ADR-0003-large-outputs-in-github-releases.md)
- [Configuration and Paths](../configuration-and-paths.md) (no drive letters in repos)
