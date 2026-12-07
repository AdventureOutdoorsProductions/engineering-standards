# Idea brief: Fitted parts from plain-language specs

| | |
|---|---|
| Status | Approved (Chris, PR 8, 2026-12-07) |
| Date | 2026-12-07 |
| Size | Medium |
| Idea issue | none yet |

## The idea

Chris describes a part in plain words ("slip-fit box for the WROOM board, USB open at the front, poke-through for both buttons, vent over the regulator, snap lid"). Claude turns that into a short **fit spec**, models the part in code against a reference model of the device, checks it, and hands back STEP + STL files and preview pictures. Chris prints, test-fits and answers in the same words ("USB opening 1 mm lower").

## Why

Fitting enclosures, covers and adapters to a device is the slowest part of Chris's making, and he does it all the time. The 2026-12-07 STL remix (BH1750 features moved onto the longer WROOM base) showed that Claude can do this kind of modelling with Python tools. A shared vocabulary makes each request fast and unambiguous instead of a back-and-forth about what "near the end" means.

## Goals

- A **fit spec language**: a small vocabulary plus a YAML format, usable as plain sentences or as YAML. Draft with examples: [fit-spec-language.md](fit-spec-language.md).
- A **reference device library**: each device (board, fan, display) measured once and stored with named features (`usb`, `btn_boot`, `led_power`, `hot_regulator`, `mount_holes`), reused by every part that fits it.
- A **printer profile** with measured clearances, so "slip fit" means the same thing on Chris's printer every time.
- A repeatable **workflow, preflight and cheat sheet** (principles 10 and 11).
- Multi-part assemblies: base + lid, and adapters that carry a fan, display or sensor.
- Board revisions: adapt an existing enclosure to a new revision of a device (for example Pi 4 to Pi 5 hole and port changes) by swapping the reference device file.

## Non-goals

- Organic or artistic shapes, threads finer than M3 modelled in plastic, or anything load-bearing for people.
- Replacing Fusion 360. The STEP output opens in Fusion if Chris wants to tweak by hand.
- Publishing remixes of other people's models before their licence is checked.

## Done when

- [ ] CP1 Printer profile: a tolerance coupon is printed and measured, and the clearances are recorded.
- [ ] CP2 Reference device: the WROOM-32D board is in the device library, checked against Chris's caliper measurements (clones vary).
- [ ] CP3 Pilot print: the WROOM enclosure (below) is printed; the board drops in, USB plugs in fully, both buttons press, the lid closes.
- [ ] CP4 Round trip: one change request written in the fit spec language comes back as a new version within one reply.
- [ ] CP5 Docs: fit spec language, preflight and cheat sheet merged; decision record for the toolchain merged.

## Approach

**Toolchain (recommended): [build123d](https://github.com/gumyr/build123d) 0.14.0** (latest stable on PyPI, 2026-12-07), Python 3.13, pinned in `requirements.txt`. It is a code-CAD library on the same OpenCascade kernel as CadQuery, writes **STEP** (exact solids, opens in Fusion) and **STL**, and handles fillets, shells and booleans that mesh tools can't. **trimesh + manifold3d** (proven in the remix thread) stay as the second tool for checks and for editing STL-only models. OpenSCAD is not recommended: its last stable release is from 2021, against principle 7.

Proved on 2026-12-07 in Claude's cloud environment: build123d 0.14.0 installed and built a placeholder box (slip-fit cavity, USB opening, floor vents, four standoffs), exported STEP + STL, passed a watertight check and rendered a preview ([spike-preview.png](spike-preview.png)). Board size was a placeholder, not measured.

**Workflow per part**

1. Chris says what he wants, in sentences or YAML, and names the device(s). He attaches the device model (STEP preferred, STL fine) or Claude fetches the maker's drawing. Printables blocks Claude's automated access, so files from there come as attachments.
2. Claude writes the fit spec back in YAML and lists anything it assumed. Chris says "go" or corrects it.
3. Claude builds the part, then runs the checks: watertight, minimum wall, no collision with the device model, every opening lines up with its named feature, lid fits base, flat face down for printing.
4. Claude delivers STEP + STL per part, preview pictures (outside, inside with the device ghosted, a cross-section through each opening), and the print settings.
5. Chris prints and test-fits, and answers with change requests in the same language. The spec and the code go in the repo with each version.

**Where it lives (recommended):** a new repo **`fabrication`** (domain name, per naming conventions) for the shared parts: `devices/` (reference device library), `profiles/` (printer and filament clearances), `lib/` (the generator), `parts/` (general-purpose parts), `cheat-sheets/`. A part made for a specific project, such as a greenhouse sensor case, lives in that project's `hardware/cad/` (per the hardware documentation standard) and uses the shared library. The fit spec language becomes a standard in engineering-standards once the pilot proves it. Chris creates the repo on the GitHub website when he approves this brief; until then, this brief lives here in `ideas/`.

**Preflight (draft checks):** printer profile measured with this printer and filament type; reference device checked against calipers; device model licence noted; spec read back and approved; openings checked against the device model, not by eye.

**Cheat sheet:** the vocabulary on one page (fit classes, wall names, feature words, face names), plus "how to ask for a change".

**First pilot: WROOM-32D enclosure.** Base + snap lid for Chris's 30-pin ESP32-WROOM-32 board (he has 14). USB opening at the front with plug clearance, two flexure-button pass-throughs for EN and BOOT, a light window over the power LED, slot vents over the 3.3 V regulator, M2.5 screw or clip mounting ears. Pilot 2 (after CP4): a lid variant that carries a 40 mm fan or a 0.96" OLED, to prove multi-part adapters.

## Risks and safety

- Board clones differ by a millimetre or more (USB height, button position): CP2 measures Chris's actual board.
- Previews from the cloud are plain renders, not Fusion-quality. They are for checking, not presentation.
- Licences: some Printables models are non-commercial or share-alike. Fine for personal use; checked before anything is shared.
- Heat: PLA softens around 55 to 60 °C. Enclosures near heat sources, or in the greenhouse in summer, use PETG or ASA (the spec names the material).
- No mains, LiPo or RF risks in the pilot. A part that ever holds mains or a LiPo gets its own safety review.

## Rough budget and parts

No purchase. Filament for a tolerance coupon and two or three pilot prints, plus calipers Chris already uses.

## Open questions

Each has Claude's recommended answer; Chris corrects what's wrong.

- **Which printer and slicer?** Recommended: Chris names them; Claude makes one printer profile per printer + filament type.
- **Default material?** Recommended: PETG for anything that lives outdoors or near warmth, PLA for bench and indoor parts.
- **USB connector on the 30-pin boards: micro-USB or USB-C?** Recommended: Chris checks one board; the device library can hold both variants.
- **Which reference model?** Recommended: Chris downloads the STEP from Printables 1202580 (the parametric Fusion model) and attaches it; Claude checks it against his caliper measurements.
- **Lid closure default?** Recommended: snap-fit for small electronics boxes, M3 screws into heat-set inserts when the lid comes off often or the box is outdoors.
