# Where to find outputs cheat sheet

How to find and download any file a project produced: STL, STEP, SVG, DXF, firmware, PDF, images.

| | |
|---|---|
| Standard | [Output Files](../output-files.md) |
| Index | [Output index](../outputs/README.md) (newest first, one page per year) |
| Decisions | [ADR-0003](../decisions/ADR-0003-large-outputs-in-github-releases.md) (large files in Releases, no Git LFS) |
| Last verified | 2026-12-07, first entry (WROOM BH1750 base) |

## Key facts

| Kind of file | Where it lives |
|---|---|
| Part for one device or project | That project's repo, `<device>/hardware/cad/release/` |
| General part, personalization template | `fabrication` repo, `parts/<part>/release/` |
| Remix of someone else's model | `fabrication` repo, `remixes/<remix>/release/` |
| Firmware (`.bin`) | The device repo's **Releases** page, under the version tag |
| G-code | Nowhere: slice it fresh for the printer and job |
| Photos, video, spreadsheets | Google Drive, linked from the project README |

File names: `<name>-v<version>[-<body>].<ext>`, for example `wroom-32d-long-case-base-bh1750-v0.1.0.stl`.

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
| Ask for a file | Claude project chat | "Where is the latest `<thing>`?" Claude answers with the GitHub link from the index. |

## Gotchas

- The index and search only see `main`. A file in an open PR is not in search until Chris merges it.
- GitHub search cannot read inside STL or other binary files. Search finds the index row and the folder README instead, which is why every output has both.
- Files in Claude's chat attachments or project files are a delivery tray only. If something is there and not in the index, ask Claude to give it a home.

## If stuck

- Ask Claude in the project chat with the thing's name; it checks the index, the repos and the project files.
- Older versions stay in the same `release/` folder; the README says which one is current.
