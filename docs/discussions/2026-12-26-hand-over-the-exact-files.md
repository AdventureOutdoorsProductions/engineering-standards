# Hand over the exact files

| | |
|---|---|
| Started | 2026-12-26 |
| Last updated | 2026-12-26 |
| Repo and part path | engineering-standards/ |
| Status | Open |
| PRs | [28](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/28) |
| Thread | Give club ready-to-print case files (WR4VR MeshCore project) |

## What started it

The Starter handheld build sheet sent club members to a designer's page with 13 case files, with notes on which to pick. Claude offered to add one more warning about file names. Chris said to hand people the right files instead, and then made that the rule for the club and for AOP.

## Context at the time

- Chris had used the front for the older board (V3) on a V4 back by accident, and a deeper lid was designed before the cause was found. The V3 files don't say "v3" in their names.
- The case's license reads CC BY-NC-SA on a third-party listing, and the original design it is based on reads the same on its designer's MakerWorld page. Claude could not open the case's own Printables page, so that check is still open.
- Design and Output Files rule 6 banned every non-commercial file from public repos, and named `wr4vr-meshcore`.

## What we considered

| Idea or option | Outcome | Why |
|---|---|---|
| Add a file name warning to the build sheet | Dropped | It leaves the reader to find the right file |
| Keep only the needed files in our repo, under our names | Chosen for the case files | Nothing to pick from, so nothing to get wrong |
| Keep the ban on non-commercial files and only link | Dropped | The license allows sharing with credit; our own rule was stricter than it |
| Allow non-commercial files in public repos under conditions | Chosen | Approved by Chris with the case files brief |
| Make "link the exact files" a rule everywhere | Chosen by Chris; wording for review in this PR | "this should be standard operating procedure" |
| Direct link to each file when it is somewhere we don't control | Added at Chris's request | A page with many similar files is where he picked the wrong one |
| Put the rule in Build Sheets only | Dropped | Chris named guides, standards and processes, so it goes in Documentation, and Build Sheets points to it |

## Where we landed

[Documentation](../../documentation.md) rule 2 says to link straight to the exact files, and only those, with exceptions for licensing, size and similar reasons. [Design and Output Files](../../output-files.md) rule 6 allows a non-commercial file in a public repo when its license allows sharing, the use is non-commercial, Chris approves, and the README gives the credit and license.

## Open questions and parked ideas

- Confirm the case's license on its Printables page before any file goes into `wr4vr-meshcore`. Done 2026-12-26: CC BY-NC-SA 4.0.
- Existing documents that send readers to pick from a longer list are fixed when they are next edited.

## What it produced

- [Documentation](../../documentation.md) v0.2, [Design and Output Files](../../output-files.md) v0.3, [Build Sheets](../../build-sheets.md) v0.2

## Related records

- [Ready-to-print case files for the club](https://github.com/AdventureOutdoorsProductions/wr4vr-meshcore/blob/main/docs/discussions/2026-12-26-ready-to-print-case-files.md): the rest of this discussion, with its transcript ([PR 10](https://github.com/AdventureOutdoorsProductions/wr4vr-meshcore/pull/10))
- [Heltec V4 Starter build sheet](https://github.com/AdventureOutdoorsProductions/wr4vr-meshcore/blob/main/docs/discussions/2026-12-23-heltec-v4-starter-build-sheet.md)
- The wrong-front mix-up (private): [Form for changing an existing part](https://github.com/AdventureOutdoorsProductions/fabrication/blob/main/docs/discussions/2026-12-23-form-for-changing-an-existing-part.md)

## Looking back

None yet.

## Transcript

Only the messages about this topic are here. The same chat also covered unrelated merges and personal plans, which are left out and marked.

**Claude**, 2026-12-26 15:05 ET

> [redacted: unrelated merges and personal plans]
>
> 3. Should I make two small fixes: a warning in the build sheet that the V3 case files aren't labeled "v3", and a handover note that the deeper lid isn't needed? I recommend yes.

**Chris**, 2026-12-26 15:09 ET

> 1 and 2 done.
>
> on 3,
> well, I think the way we should handle that, is provide access to the club members to a place in the repo, where they can download and use the files of our choosing and we can keep them limited to the front , the rear, and the buttons, and call the files what we want to.  I'm not a fan of telling someone a standard and then leaving up to them to follow directions on which needle in the hay stack to find and use, when I can just hand them the needle
> on the last 2 bullets PR 9 for meshcore and PR 9 for fabrication, those were both already merged

**Claude**, 2026-12-26 15:09 ET

> Agreed, handing them the needle is better: I'm checking that the case's license lets us republish the files, then I'll draft a short brief for your OK. Thanks for the merges, that clears all four PRs.

**Claude**, 2026-12-26 15:11 ET, decision card

> Approve the case files brief, including the change to our standard?
>
> - **Approve both** (recommended): I open a PR to let approved non-commercial files into public repos. The case files follow once you merge it.
> - **Keep the standard, link only**: No case files go in our repo. The build sheet links to the designer's page and names the three files to download.
>
> Why: The license allows free sharing with credit, but our own rule bans non-commercial files in public repos.

**Claude**, 2026-12-26 15:11 ET

> Yes, we can likely hand members just the front, rear and buttons: the case's license allows free, non-commercial sharing with credit to the designers. The idea brief has the folder, our file names and the build sheet changes.
>
> Printables blocked me, so I read the license on [another listing](https://3dgo.app/models/printables/1326866). I'll ask you to confirm it on the [Printables page](https://www.printables.com/model/1326866-h1-enhanced-h1-case-for-heltec-v3heltec-v4-by-muzi) before any files go in.

**Chris**, 2026-12-26 15:14 ET (read as "Approve both")

> yes, and this should be standard operating procedure whether for the Ham Radio Club or just for the AOP way.  If I am mentioning something that is a standard and will providing a link/s to the file/s mentioned, unless I am not allowed to due to licensing or file size or some other reasonable reason, then we should just narrow the list down to the ones directly mentioned in the guide/standard/process/etc and give direct links to specific file/s that are either in our repo's, Google Drive, local drive, etc.  No wishy washy go to this Printables project and when you get the 50 stl files, ONLY select these 3 and oh btw look out for the file names some are missing the version, etc.  NO, no, no.  Just print these 3 files, if you want to customize the front, start with this file and if you want to customize the back start with this file...

**Claude**, 2026-12-26 15:14 ET

> Got it: "just print these 3 files" becomes the rule for the club and for AOP. I'm writing it into the engineering standards for your review, with exceptions for licensing, file size and similar reasons.
>
> I'm also taking your yes as approval of the case files brief, and I'll look at adding one starting file each for customizing the front and the back. [redacted: personal plans]

**Claude**, 2026-12-26 15:15 ET

> The new rule is written up, and nothing here is urgent. Two pull requests wait on you, both on the GitHub website:
>
> 1. Review and merge [engineering-standards PR 28](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/28). It makes "hand over the exact files" the rule for AOP and the club, and lets approved non-commercial files like this case go in a public repo. The new wording to read is Documentation rule 2.
> 2. [redacted: unrelated pull request]
>
> The case files stay at three. To customize the front or the rear, members start with that same file and add their text in the slicer. After you merge PR 28, I'll need you to check the license on Printables and get me the three original files.

**Chris**, 2026-12-26 15:15 ET

> In the event we have to point them to an uncontrolled location, we should always try to provide them with a direct link to a file, and if multiple a link to each one (especially when there are many others that might accidentally get used (as I accidentally did)

**Claude**, 2026-12-26 15:15 ET

> Agreed. When the files live somewhere we don't control, the rule will call for a direct link to each file, not just the project page. Please hold off merging [engineering-standards PR 28](https://github.com/AdventureOutdoorsProductions/engineering-standards/pull/28) until I confirm that's in the wording.
