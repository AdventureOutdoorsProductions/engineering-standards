# Name assemblies by the part you see every day (proposed)

| | |
|---|---|
| Date | 2026-12-14 |
| Thread | Climate battery fabrication (greenhouse PR 39) |
| Decision | Proposed only: naming-conventions section 7. Chris reviews; becomes a rule when merged |

## Summary

While fabricating the CB1 headers, the header and riser marks (`CB4-HN` + `CB4I`) needed a pairing table to match the halves. Chris's rule: name the assembly after the piece that comes out of the ground and shows every day, and put that name on both halves. For this build it is already applied in the greenhouse docs (build card, cut list, cut-length diagram). This PR proposes it as a general naming rule.

Also carried over (owed from 2026-12-13): Chris's note on "board line", to the [approved-languages record](2026-12-13-approved-languages.md).

## Transcript (verbatim)

**Chris**, 2026-12-14 17:07 ET

> i hope its 8 x 6' and 8 x 4'

**Chris**, 2026-12-14 17:12 ET

> judas, Im glad I asked.  I get what you did there now, but it wasnt clear by the name.
> i would have just used the pipes name that comes out of the ground that I will see every day in the greenhouse and used the same name on both halves.  then you jist match up the names, easy

**Claude**, 2026-12-14 17:20 ET (summary)

> For tonight: write the riser name on each header's tape (CB4-HN gets CB4I, CB4-HS gets CB4R, CB2-HN gets CB2I, CB2-HS gets CB2R). Greenhouse docs updated for this build. Proposed the general rule here as naming-conventions section 7, for your review.

**Chris**, 2026-12-14 17:15 ET

> to me the real names of those 4 finished headers are:
> CB4R
> CB4I
> CB2R
> CB2I
> 
> So i will just quickly add a 4 digit version, double check it and then at weld time i just match up

## 2026-12-16 12:39Z: "crown" retired, corrugated pipe build language v0.1

Chris (verbatim):

> when you say crown, I think of a thing on TOP of someones head.  And I think you mean it that way, but only if the person is laying down.  To me I would add a description to what you are saying, that the crown it the crest of the pipe on the lateral hole side. NOT the crest on top of the pipe, like someone standing with a crown on.

Claude: under principle 13, added `languages/corrugated-pipe-build.md` v0.1 (ridge, valley, pitch, hole side, hole-side face, top, assembly). Lateral lengths are measured hole-side face to hole-side face. "Crown" is retired in favour of "ridge" or "top". The greenhouse build docs were changed the same way in greenhouse PR 39.
