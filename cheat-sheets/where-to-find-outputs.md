# Where to find outputs cheat sheet

How to find and download any design or output file: STL, STEP, 3MF, SVG, DXF, G-code, Fusion source, firmware, PDF, images.

| | |
|---|---|
| Standard | [Design and Output Files](../output-files.md) |
| Index | [Output index](../outputs/README.md) (newest first, one page per year) |
| Decisions | [ADR-0003](../decisions/ADR-0003-large-outputs-in-github-releases.md) (large files in Releases, no Git LFS), [ADR-0004](../decisions/ADR-0004-one-path-across-github-drive-and-das.md) (one path across GitHub, Drive, DAS) |
| Last verified | 2026-12-07, first entry (WROOM BH1750 base) |

## Key facts

**One path everywhere:** `<repo>/<folder in repo>`, the same under GitHub, Google Drive `Adventure Outdoors Productions/Engineering/` and DAS `AOP-Engineering\`.

| Kind of file | Where it lives |
|---|---|
| README, outputs under 10 MB (STL, STEP, 3MF, SVG, DXF, PES) | GitHub, `<part path>/release/` |
| Proven G-code, `.bgcode`, laser and CNC jobs | GitHub, `<part path>/release/machine-files/` |
| Firmware, anything 10 MB to 2 GB | GitHub **Releases** page of the repo, under the version tag |
| Fusion 360 and other native design files | Fusion cloud (live) + Google Drive `<part path>/source/` (each release) |
| Photos, video, spreadsheets | Google Drive `<part path>/photos/`, `video/`, `docs/` |
| Raw masters, scans, archives, over 2 GB | DAS `AOP-Engineering\<part path>\` |

| Part path pattern | Example |
|---|---|
| Part for one project | `greenhouse/<device>/hardware/cad` |
| General part | `fabrication/parts/<part>` |
| Remix family and variant | `fabrication/remixes/wroom-32d-long-case/variants/base-bh1750` |

File names: `<name>-v<version>[-<body>][-<machine>-<material>].<ext>`, for example `wroom-32d-long-case-base-veml7700-v0.2.0-core-one-plus-petg.bgcode`. Machine and material slugs: [standard section 5](../output-files.md#5-file-names).

## Common tasks

| Task | Where | Action |
|---|---|---|
| Find the newest outputs | GitHub website | Open the [output index](../outputs/README.md), then this year's page. Newest is at the top. |
| Find a file by a word in its name | GitHub website | On the year page press **Ctrl+F**, or use **Search every year** on the index page and add your word. |
| Download a file to print or cut | GitHub website | Click the file link in the index. Click the **Download raw file** button (down-arrow icon, top right of the file view). |
| Look at an STL before printing | GitHub website | Click the file link; GitHub shows a 3D preview you can rotate. |
| Check what it fits, status and print settings | GitHub website | Click the **Folder** link in the index and read its README. |
| Get firmware | GitHub website | Open the device repo, click **Releases** (right-hand side), pick the version, download the `.bin` under **Assets**. |
| Get a file from a PR that is not merged yet | GitHub website | Open the PR, **Files changed** tab, click the **...** menu on the file, **View file**, then **Download raw file**. |
| Find the Fusion or other source file | GitHub website, then Google Drive | Open the part's README, **Locations** table, click the Google Drive link, open `source/`. |
| Find the raw photos or video | File Explorer on your PC | Go to the DAS path in the README's **Locations** table. |
| Ask for a file | Claude project chat | "Where is the latest `<thing>`?" Claude answers with the GitHub link from the index. |

## Gotchas

- The index and search only see `main`. A file in an open PR is not in search until Chris merges it.
- GitHub search cannot read inside STL or other binary files. Search finds the index row and the folder README instead, which is why every output has both.
- Machine files are committed only once they have made a good part. If there is no G-code for your printer and material, slice the STL or 3MF yourself.
- Files in Claude's chat attachments or project files are a delivery tray only. If something is there and not in the index, ask Claude to give it a home.

## If stuck

- Ask Claude in the project chat with the thing's name; it checks the index, the repos and the project files.
- Older versions stay in the same `release/` folder; the README says which one is current.
