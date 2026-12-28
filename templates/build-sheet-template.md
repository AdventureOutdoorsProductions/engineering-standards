<!--
Build sheet template: cut lists, fabrication sheets, build lists, assembly
and wiring steps. Copy to <part path>/docs/build-sheet.md (or cut-list.md,
assembly.md).
Standard: engineering-standards/build-sheets.md
Delete this comment and every <placeholder>. Never delete a section: if it
is empty, write "None yet." or "Not applicable: <reason>." under its heading
(Documentation standard, rule 1).
-->

# <What it makes> build sheet

| | |
|---|---|
| Makes | <one line> |
| Status | <Draft / Used once / Verified> |
| Version | <part version this sheet builds, for example v0.2.0> |
| Time | <about N hours> |
| Files | <link to the part folder and the release files> |
| Last used | <YYYY-MM-DD>, <what was built> |

## Safety

| Hazard | Prevention while working |
|---|---|
| <Spinning bit, blade, laser, heat, fumes, mains, LiPo, RF, chemical> | <the rule that keeps you safe> |

PPE: <safety glasses, hearing protection, respirator, gloves, laser goggles for this wavelength>.

<If no hazard applies, replace the table and PPE line with: Not applicable: <reason>.>

## Preflight

| # | Check (what, and exactly where) | Expected | If not |
|---|---|---|---|
| 1 | <Safety: guards, e-stop, PPE, ventilation, fire extinguisher> | <exact state> | **STOP.** <how to fix> |
| 2 | <Materials and stock: type, thickness, quantity> | <exact state> | **STOP** or **Fix.** <how> |
| 3 | <Tools, bits, settings, machine profile> | <exact state> | **Fix.** <how> |
| 4 | <More than one item: process piloted end to end since its last significant change ([Pilot and Production Runs](../pilot-and-production-runs.md))> | <Yes, on YYYY-MM-DD> | **STOP.** Pilot one item first. |
| 5 | <Pilot couldn't match the real install: backup method chosen, on hand, and its quick test planned at the first setup ([Pilot and Production Runs](../pilot-and-production-runs.md) rule 9)> | <Backup: what, where it is> | **STOP.** Get the backup on hand first. |

Machine preflight: <link to the machine's preflight, if it has one>.

## <Cut list / Parts list / Steps>

| # | <Part or step> | <Qty, size, material, setting> | Notes |
|---|---|---|---|
| 1 | <...> | <...> | <...> |

## Pro Tips

- <A tip from a real build: jig, order of operations, setting that worked>
- <What to buy or cut extra of>

<On a first build with nothing learned yet: None yet.>

## Checkpoints

| Stage | Expect | Fail | Recover |
|---|---|---|---|
| <stage> | <what good looks like> | <what bad looks like> | <how to fix or start over> |
