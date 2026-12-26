# Design and Output Files

| | |
|---|---|
| Status | Draft v0.3 |
| Last reviewed | 2026-12-26 |
| Applies to | Every design file and every output: models, CAD source, machine files, firmware, documents, images |

## Purpose

Every design and output file has one home, a predictable folder and file name, and one line in the [output index](outputs/README.md), so a file can be found months later without remembering which thread made it. Files live in three places, GitHub, Google Drive and the DAS, and **the folder path is the same in all three**, so finding a project in one place tells you where it is in the others. Decision: [ADR-0004](decisions/ADR-0004-one-path-across-github-drive-and-das.md). Size limits: [ADR-0003](decisions/ADR-0003-large-outputs-in-github-releases.md).

| Word | Means | Examples |
|---|---|---|
| **Output** | A file someone uses rather than edits | STL, STEP, 3MF, SVG, DXF, PES, firmware `.bin`, PDF |
| **Machine file** | An output prepared for one machine and material | G-code, `.bgcode`, `.nc`, sliced 3MF project, laser job |
| **Native source** | The file a design tool edits | Fusion `.f3d`/`.f3z`, Blender `.blend`, FreeCAD `.FCStd`, LightBurn `.lbrn2`, xTool `.xcs`, Vectric `.crv`, Inkscape master SVG |
| **Code source** | Text that generates a part | `spec.yaml`, `part.py` (build123d) |

## Rules

### 1. One path everywhere

Every part, design or device has a **part path**: its repo, then its folder inside the repo.

```
<repo>/<folder path in the repo>
fabrication/remixes/wroom-32d-long-case/variants/base-bh1750
```

| Place | Root | Full path for the example |
|---|---|---|
| GitHub | the repo | `fabrication/remixes/wroom-32d-long-case/variants/base-bh1750/` |
| Google Drive | `Adventure Outdoors Productions/Engineering/` | `Adventure Outdoors Productions/Engineering/fabrication/remixes/wroom-32d-long-case/variants/base-bh1750/` |
| DAS | `AOP-Engineering\` at the top of the DAS | `AOP-Engineering\fabrication\remixes\wroom-32d-long-case\variants\base-bh1750\` |

- Make the Drive or DAS folder only when there is something to put in it. No empty mirrors.
- The GitHub folder is always created first, because it holds the README that points to the other two.
- Never write the DAS drive letter or a full local path in a repo ([Configuration and Paths](configuration-and-paths.md)). Write it as `DAS: AOP-Engineering\<part path>`.

### 2. What lives where

| File | Where | Folder |
|---|---|---|
| README, specs, code source (`spec.yaml`, `part.py`) | GitHub | `<part>/` |
| Outputs under 10 MB (STL, STEP, 3MF, SVG, DXF, PES, PDF) | GitHub | `<part>/release/` |
| **Proven machine files** under 10 MB (G-code, `.bgcode`, `.nc`, sliced 3MF, laser jobs) | GitHub | `<part>/release/machine-files/` |
| Outputs and machine files from 10 MB to 2 GB | GitHub Release on the version tag | linked from the README |
| Firmware images | GitHub Release on the version tag | linked from the README |
| Preview pictures, wiring diagrams (under 1 MB each) | GitHub | `<part>/img/` |
| **Photos and hand drawings from Chris** that drove a design ("for Claude" emails, test fits, measurements) | GitHub | `<part>/photos/`, drawings in `hand-drawn/` ([Photos and Drawings from Chris](photo-intake.md)) |
| **Native source** (Fusion, Blender, LightBurn, Vectric and so on), any size | Google Drive | `<part path>/source/` |
| Video, photo sets too big or too many for GitHub, spreadsheets, family-editable docs | Google Drive | `<part path>/photos/`, `video/`, `docs/` |
| Full-resolution masters, raw video, 3D scans, archives, anything over 2 GB | DAS | `<part path>\` |

- **Machine files:** commit one only when it has made a good part (a "proven" file), so it can be sent straight to a printer, the print farm or a machine again. Untried machine files are made locally and not committed. Claude does not write CNC, mill or plasma G-code until that machine has a preflight and an air-cut checkpoint; those files come from Chris's CAM.
- **Fusion 360:** the live design stays in the Fusion cloud, which keeps its own history. At each release, export `<part>-v<version>.f3d` to the Drive `source/` folder. The Fusion project and design use the part name.
- **Other native source:** keep the working file as `<part>.<ext>` in Drive `source/`, and save a copy named `<part>-v<version>.<ext>` at each release.
- **The DAS is not a backup.** Anything that lives only on the DAS needs a second copy somewhere else.

### 3. Every part folder has a README

The `README.md` says, in this order: what it is and what it fits; **status** (Untested, Test-fitted, Verified, Superseded); how to make it (machine, material, settings); **source and licence** for anything not 100 % AOP; a **Locations** table; and a version history (one line per version).

```markdown
## Locations

| Place | Link or path |
|---|---|
| GitHub | this folder |
| Google Drive | [source and photos](<Drive folder link>) |
| DAS | `AOP-Engineering\fabrication\remixes\wroom-32d-long-case\variants\base-bh1750\` |
```

Leave out a row when nothing is there. GitHub search cannot read STL or other binary files, so the README is what makes a part findable.

### 4. Folder names

- Lowercase kebab-case, saying what it is and what it fits: `wroom-32d-long-case`, `greenhouse-light-sensor-cap`.
- **Families:** when several variants share an interface that never changes (same lid, carrier and snap fit, for example), use one family folder:

```
<family>/
├── README.md        The shared interface and the rule that it never changes; variants table
├── upstream/        Unchanged original files, for a remix (with their source and licence)
├── common/release/  Parts every variant uses (lid, carrier)
└── variants/
    └── <variant>/   One folder per variant, named for what it adds: base-veml7700, base-ds18b20-2wire
        ├── README.md
        ├── release/
        └── img/
```

- Each variant's file names start with the family name, so a file still says what it is once it leaves the folder.

### 5. File names

```
<name>-v<MAJOR>.<MINOR>.<PATCH>[-<body>][-<machine>-<material>].<ext>
```

| Part | Rule | Example |
|---|---|---|
| `<name>` | The folder name; for a variant, family + variant | `wroom-32d-long-case-base-veml7700` |
| Version | [SemVer](naming-conventions.md#4-versions-and-tags-semver): `0.x` until test-fitted, `1.0.0` once verified | `v0.1.0` |
| `<body>` | One piece of a multi-part design | `-lid`, `-carrier`, `-button` |
| `<machine>-<material>` | Machine files only, using the slugs below | `-core-one-plus-petg` |

Full example: `wroom-32d-long-case-base-veml7700-v0.2.0-core-one-plus-petg.bgcode`.

Keep every released version in `release/`; they are small, and an older version is sometimes the one that fits. The README marks the current one.

**Machine slugs:** `xl` (Prusa XL), `core-one-plus` (Prusa Core ONE+), `mk3s-plus` (Prusa MK3S+, print farm), `cc2` (Elegoo Centauri Carbon 2), `onefinity` (Onefinity Elite Journeyman), `crossfire` (Langmuir Crossfire PRO), `c500` (NestWorks C500), `p2s` (xTool P2S), `f2-mopa` (xTool F2 Ultra MOPA), `f2-uv` (xTool F2 Ultra UV), `cricut` (Cricut Joy Xtra), `se625` (Brother SE625). Add a slug here when a machine is added.

**Material slugs:** the material, then the thickness for sheet stock: `pla`, `petg`, `asa`, `tpu`, `pa-cf`; `ply-3mm`, `acrylic-3mm`, `steel-16ga`.

### 6. Licences and privacy

- A remix or download of someone else's model lives in a **private** repo until every source licence is checked and recorded in its README. Never put an unverified file in a public repo such as `wr4vr-meshcore`.
- An **NC (non-commercial)** licensed file may go in a public repo only when all of these are true: its license allows sharing, our use is non-commercial, Chris has approved it, and the folder's README gives the credit and the license.
- That README also says the folder is under the file's own license, not the repo's, and whether the files were changed or only renamed.
- Credit the original authors by name in the README.
- No personal details (home address, phone number, family names) in outputs that will be shared, unless the output is a personalized gift made for that person.

### 7. One index

The [output index](outputs/README.md) lists every output, **newest first**, with one page per year so it stays fast as it grows. Each row links the file on GitHub (or its Release asset) and the folder, whose README links Drive and names the DAS path. A PR that adds an output in another repo comes with a one-line PR here that adds its row. How to find things: [Where to find outputs](cheat-sheets/where-to-find-outputs.md). The index is listed in the [AOP Hub](hub.md). The index is public (this repo is), but the files stay in private repos: each row names the file and says what it is, with no secrets in the text.

### 8. Existing files on the DAS

Hundreds of thousands of existing files stay where they are. Only new work uses `AOP-Engineering\`. When an old project becomes active again, give it a part path and move its active files into the tree then (principle 9: a stated need drives change). For finding things across the whole DAS, use a filename search tool rather than reorganizing.

## Checklist for a new part or output

- [ ] Part path chosen; GitHub folder made with a README (status, how to make, source and licence, Locations, versions)
- [ ] Outputs in `release/`, proven machine files in `release/machine-files/`, named `<name>-v<version>[-<body>][-<machine>-<material>].<ext>`
- [ ] Native source in Drive `<part path>/source/`, exported or copied with the version at each release
- [ ] Row added at the top of this year's [output index](outputs/README.md) page
- [ ] Claude's reply links to the file on GitHub
