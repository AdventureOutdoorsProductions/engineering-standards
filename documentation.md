# Documentation

| | |
|---|---|
| Status | Draft v0.2 (first two rules; more to come) |
| Last reviewed | 2026-12-26 |
| Applies to | Rule 1: every AOP document made from a template or a standard pattern. Rule 2: every document that tells someone to use a file, AOP or club |

## Purpose

Documents that follow the same pattern should look the same every time, so they are quick to read and so writing one makes you think about every part of the pattern. A reader who needs a file gets that file, not a search for it.

## Rules

### 1. Patterned documents keep every section, even when empty

A **patterned document** is any document made from a template or whose sections a standard lists: build sheets, cheat sheets, preflights, READMEs, idea briefs, decision records, test plans.

- Every section the pattern lists is **always present**, with its **normal heading**, in its **normal order**.
- An empty section is never deleted. It says why it is empty, in one line:
  - `None yet.` when nothing has been learned or added so far (for example Pro Tips on a first build).
  - `Not applicable: <reason>.` when the section cannot apply (for example Safety on a paper template: "Not applicable: no tools, heat, power or chemicals.").
- Never leave a section blank, and never write a filler that pretends to be content.

Why: keeping the heading forces the question during design. Writing "Not applicable: no hazards" means someone actually checked for hazards; a missing Safety heading means no one may have asked.

Templates follow this rule: their instructions say to fill in or mark empty, never to delete a section.

### 2. Hand over the exact file

When a guide, standard, build sheet or procedure tells someone to use a file, it links **straight to that file**, and lists **only** the files that job needs. This applies to AOP documents and to club documents we write.

- **Link the file, not the haystack.** Never send the reader to a project page or folder to pick from a longer list, with notes about which names to look for or avoid. If a file needs a warning so people don't pick the wrong one, hand over the right one instead.
- **Say what each file is for:** "Print these three", then "To customize the front, start with this file".
- **Clear names.** Our copy is named by [Design and Output Files](output-files.md) rule 5, so the name says what the file is and what it fits.
- **Somewhere the reader can open.** The file is in its home ([Design and Output Files](output-files.md) rule 2): a repo or its Release, Google Drive, or the DAS. A public or club document links only to places its readers can reach without asking, so not to a private repo or the DAS. A DAS file is given as `DAS: AOP-Engineering\<part path>`, never with a drive letter.
- **When we can't host the file** (its license doesn't allow it, it is too large, or its source has to stay the only copy, such as a vendor's firmware flasher), say why in one line and follow the next point.
- **When the file is somewhere we don't control** (a designer's or vendor's page), still link directly to the file, not to the page it is on. If the job needs several files, give **one direct link for each**. This matters most when the page has many similar files, because that is where the wrong one gets used. Only if the site offers no direct links, link the page and give the exact name of each file needed, and no others.
- **Credit still goes in.** A link to the original project belongs with the credit and license, not in the steps.

Why: in December 2026 a radio case wouldn't close because the front was for an older board. The download page mixed both versions, and the older files didn't say so in their names. A warning in the build sheet would have left every reader to avoid the same mistake. Three clearly named files remove it.

Existing documents change when they are next edited.
