# Photos and Drawings from Chris ("for Claude" intake)

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-11 |
| Applies to | Every photo, screenshot, scan or hand drawing Chris sends Claude for a project |
| Extends | [Design and Output Files](output-files.md) (part path, naming, ADR-0003 size limits, [ADR-0004](decisions/ADR-0004-one-path-across-github-drive-and-das.md)) |

## Purpose

Chris takes photos on his phone (bench test-fits, measurements on a ruler, hand drawings on engineering paper, drone shots, app screenshots) and emails them to Claude because that is the fastest way off the phone. Each one is part of the design record: it led to a discussion, and the discussion led to a decision, a number in a doc, a diagram or a built part. So every attachment lands in GitHub, in the repo and folder of the part it drove, named so it can be found and read without the email. Email is only the delivery tray.

## How Chris sends

1. On the phone, in the camera or gallery app: select the photos, **Share**, then **Outlook**.
2. Send from and to his personal **Outlook (live.com)** mailbox, never Gmail.
3. Subject starts with **`for Claude`**, then a few words on what it is, for example `for Claude - VEML7700 measurements`. The words help Claude pick the right part.
4. Tell Claude in the project chat that there is something to process (one line is enough).

Body text is optional. The phone's mail app may shrink large photos (often to 2000 x 1500); that is fine for reference. If full resolution matters (a drawing to scale, a measurement), say so, and Claude will ask for the original another way.

## Rules

### 1. Every attachment, every page, opened

Claude opens **every** attachment of every "for Claude" email and looks at it, not just the first few. A multi-page drawing is read page by page. Nothing is skipped because it looks like a duplicate until it has been compared.

### 2. Hand drawings are the design baseline

A to-scale hand drawing from Chris **is** the design until Chris agrees to a change. Before designing, listing or building from it, Claude compares the design against every page and raises **every** deviation with Chris (a decision card, one item each, with a recommendation). The agreed result is recorded in the part's README or ADR. Claude never silently "improves" a drawing, and never uses some pages and ignores others.

### 3. Committed the same day, in the part it drove

| What | Where (in the part folder) |
|---|---|
| Photos and screenshots (test fits, measurements, site, app views) | `<part>/photos/` |
| Hand drawings | `<part>/` diagrams folder, in `hand-drawn/` (existing folders such as `site-source/` stay as they are) |

- The part is the one the photo is evidence for: the family folder when it shows the shared parts, the variant folder when it shows one variant, the project folder when it shows the site or building.
- If no folder fits yet, make the part folder with a short README (what it is, status). A photo never waits in email for a home.
- Commit in a PR the **same day** the email is processed, following the [PR rules](version-control-practices.md).
- Files up to 10 MB are committed as received, not recompressed (ADR-0003). Video and anything larger go to Drive `<part path>/video/` or the DAS, linked from the folder README.

### 4. File names

```
<YYYY-MM-DD>-<what it shows>[-NN].<ext>
```

| Part | Rule | Example |
|---|---|---|
| Date | The day the photo was **taken** (camera file name or screenshot name), not the day it was emailed | `2026-12-07` |
| What it shows | Lowercase kebab-case: subject, then view | `test-fit-lid-button-hole` |
| `-NN` | Only for a series of the same view | `-01`, `-02` |

Example: `2026-12-07-test-fit-header-pins-into-base.jpg`. The original camera file name is kept in the README table, not in the file name.

### 5. A README that says what each one shows and what it drove

Every `photos/` (or `hand-drawn/`) folder has a `README.md` with:

- **Received:** date and time sent (ET), and the email subject.
- A table: **File** (linked), **Original** (camera file name), **Shows** (one line).
- **What these drove:** the decision, document, diagram or part each photo led to, with links.

The doc or decision that a photo drove links back to it (for example, a status line "test-fitted ([photos](photos/))"). Photos are inputs, not outputs: they do not get rows in the [output index](outputs/README.md).

### 6. The ledger

Claude keeps an intake ledger in the AOP project memory: one row per "for Claude" email (sent time, subject, what was in it, where it was committed and in which PR). A row stays open until its files are on `main`. When Chris asks "did you get my photos?", the ledger is the answer.

### 7. Privacy

Most photos go to **private** repos. Before a photo goes into a public repo (`engineering-standards`, `portfolio`, `.github`, `wr4vr-meshcore`), check it for faces, house numbers, licence plates, screens and paperwork, and leave it out or crop it if in doubt.

## Preflight

Run before processing a batch.

| # | Check | Expected | If not |
|---|---|---|---|
| 1 | Mailbox | Searching Chris's Outlook (Microsoft 365 connector), not Gmail | **STOP**, switch |
| 2 | Search | Subject contains `for Claude`, since the last ledger row; each email shows twice (Inbox and Sent), count it once | Fix: widen the date range |
| 3 | Ledger | Every email found has a ledger row, or is new | Fix: add the missing rows first |
| 4 | Attachments | Attachment count per email matches the number opened | **STOP**, open the rest |
| 5 | Open PRs | No open PR already holds these files (check the target repos' open PRs) | Fix: add to that PR or skip the duplicates |
| 6 | Repo visibility | Target repo is private, or rule 7 was applied | **STOP** |

## Procedure

1. Run the preflight.
2. For each email: download each attachment as a file (`read_resource` with `?as=file`) and look at every one.
3. Decide the part each photo belongs to (rule 3). Hand drawings: compare against the current design and raise every deviation (rule 2) before doing anything else with them.
4. Copy and rename (rule 4), write or extend the folder README (rule 5), and link back from what it drove.
5. One PR per repo, Conventional Commit `docs(<scope>): commit Chris's <what> photos`.
6. Update the ledger rows with the folder and PR, and tell Chris in one line per PR.

## Checkpoints

| # | Expect | Fail | Recover |
|---|---|---|---|
| P1 | Ledger has a row for every email found | An email has no row | Add it, process it |
| P2 | Every attachment is in a repo folder with a README row | A file is missing | Commit it in a follow-up PR |
| P3 | Each README says what the photos drove, and that doc links back | A one-way link | Add the missing link |
| P4 | Every deviation from a hand drawing was raised and answered | A silent change | Raise it now; the drawing wins until Chris decides |
