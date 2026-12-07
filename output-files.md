# Output Files

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-07 |
| Applies to | Every file a project produces for use outside the repo: print, cut, flash, view or hand to someone |

## Purpose

Every output file has one home, one predictable name and one line in the [output index](outputs/README.md), so Chris can find it months later without remembering which thread made it. This standard applies [The AOP Way](the-aop-way.md) principles 4 (decisions are written down), 8 (safe and private by default) and 11 (every capability has a cheat sheet), and [Project Organization](project-organization.md).

An **output** is a file someone uses rather than edits: an STL to print, an SVG to cut, a firmware image to flash, a PDF to print, a wiring diagram to look at. Source files (code, specs, CAD source) follow their own standards.

## Rules

### 1. Every output lands in a repo, through a PR

- Claude's working folders (the project's shared files, a chat attachment) are a **delivery tray**, not a home. Anything Chris may want again goes into its repo in a PR in the same thread that made it, and Claude's reply links to the file **on GitHub**.
- A quick try-it file can be handed over in chat first, but it gets its home before the thread is resolved.

### 2. Where each kind of output lives

Decide in this order: **belongs to one project?** It lives in that project's repo. **Reusable across projects?** It lives in `fabrication` (physical) or the repo that owns the capability.

| Output | Repo | Folder | Committed? |
|---|---|---|---|
| Enclosure, bracket or part for **one device or project** (STL, STEP, 3MF) | The project's repo | `<device>/hardware/cad/release/` | Yes |
| **General-purpose** part or personalization template | `fabrication` | `parts/<part>/release/` | Yes |
| **Remix of someone else's model** (Printables, Thingiverse, vendor) | `fabrication` (private) | `remixes/<remix>/release/` | Yes, with source and licence note |
| 2D designs for laser, CNC, plasma, Cricut (SVG, DXF) | Same rule as parts | `.../release/` | Yes |
| Embroidery files (PES) | Same rule as parts | `.../release/` | Yes |
| Machine files (G-code, `.bgcode`, `.nc`, sliced 3MF with toolpaths) | None | Made locally per job | **No** (per printer and job) |
| Firmware images (`.bin`, `.uf2`, `.hex`) | The device's repo | **GitHub Release** on the version tag | **No**, attached to the Release |
| Wiring diagrams, screenshots, previews (PNG, SVG) | The device's repo | `<device>/docs/img/` | Yes, under 1 MB each |
| Printable documents (labels, checklists as PDF) | The owning repo | Next to the Markdown source, in `docs/` | Only if there is no Markdown source |
| Test data and logs (CSV) | The device's repo | `<device>/test-results/` | Yes |
| Bench photos, videos | Google Drive | One folder per project | No; link the folder from the README |
| Spreadsheets, family-editable docs | Google Drive | One folder per project | No; link from the README |
| Home Assistant blueprints and config snippets | The owning repo | `home-assistant/` | Yes |

### 3. Every output folder has a README

The `README.md` next to `release/` says, in this order: what it is and what it fits; **status** (untested, test-printed, verified); how to make it (printer and material, or machine and settings); the **source and licence** for anything not 100 % AOP; and a version history (one line per version). GitHub code search cannot read STL or other binary files, so the README is what makes an output findable by search.

### 4. Names

```
<name>-v<MAJOR>.<MINOR>.<PATCH>[-<body>].<ext>
```

- `<name>` is the folder name: lowercase kebab-case, says what it is and what it fits, for example `wroom-32d-long-case-base-bh1750`.
- The version is in the file name because files leave the repo (USB stick, printer, slicer) and must still say which one they are. Versions follow [Naming Conventions](naming-conventions.md) section 4: `0.x` until test-fitted, `1.0.0` once verified.
- `-<body>` names one piece of a multi-part design: `-base`, `-lid`, `-button`.
- Keep every released version in `release/`; these files are small, and an older version is sometimes the one that fits. Mark the current one in the README.

### 5. Size limits

From [ADR-0003](decisions/ADR-0003-large-outputs-in-github-releases.md):

| File size | Where |
|---|---|
| Under 10 MB | Commit it |
| 10 MB to 2 GB | Attach it to the GitHub Release for the version tag, and link it from the README |
| Photos and video | Google Drive |

No Git LFS until a stated need appears (principle 9).

### 6. Licences and privacy

- A remix or download of someone else's model lives in a **private** repo until both licences are checked and recorded in its README. Never put an unverified or NC (non-commercial) licensed file in a public repo such as `wr4vr-meshcore`.
- Credit the original authors by name in the README.
- No personal details (home address, phone number, family names) in outputs that will be shared, unless the output is a personalized gift made for that person.

### 7. One index

The [output index](outputs/README.md) lists every output, **newest first**, split into one page per year so it stays fast as it grows. A PR that adds or changes an output in another repo comes with a one-line PR here that adds its row; both PRs link each other. How to find things: [Where to find outputs](cheat-sheets/where-to-find-outputs.md). The index is listed in the [AOP Hub](hub.md). The index is public (this repo is), but the files stay in private repos: each row names the file and says what it is, with no secrets in the text.

## Checklist for a new output

- [ ] File in the right repo and folder (table above), named `<name>-v<version>.<ext>`
- [ ] README next to it: what, status, how to make, source and licence, version history
- [ ] Row added at the top of this year's [output index](outputs/README.md) page
- [ ] Claude's reply links to the file on GitHub
