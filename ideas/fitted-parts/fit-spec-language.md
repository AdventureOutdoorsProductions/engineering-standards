# Fit spec language (draft v0.1)

How Chris describes a fitted part, and how Claude reads it. Say it in sentences, or write it as YAML; Claude always writes the YAML back so both agree before modelling. Numbers are millimetres unless a unit is given.

Values marked *calibrate* are starting points until the printer tolerance coupon (CP1) replaces them.

## 1. Directions and faces

Every device is described **lying flat, components up, looking down from above**.

| Word | Means |
|---|---|
| `front` | The end with the main connector (USB on a dev board). If a device has no connector, its reference file names the front. |
| `back` | Opposite the front |
| `left`, `right` | As seen from above with the front toward you |
| `top`, `bottom` | Component side up, solder side down |
| `along`, `across`, `up` | Length (front to back), width (left to right), height |

Positions on a face are measured from the device feature, never from the box wall, so they stay right when the wall thickness changes.

## 2. Fit classes

Clearance **per side** between the part and the device.

| Word | Clearance per side | Use |
|---|---|---|
| `press` | 0.05 *calibrate* | Holds by friction, needs a push |
| `snug` | 0.15 *calibrate* | No rattle, drops in with a nudge |
| `slip` (default) | 0.25 *calibrate* | Drops in and out freely |
| `loose` | 0.50 | Room for wires, glue or a clone board that's a bit bigger |

## 3. Wall, floor and size words

| Word | Value | Notes |
|---|---|---|
| `wall: thin / normal / sturdy` | 1.2 / 2.0 / 3.0 | normal is default; thin is about three 0.4 mm lines |
| `floor` | same as wall unless given | |
| `headroom` | space above the tallest component | default 3 |
| `under` | space below the board for solder joints and pins | default 3, standoffs make it |
| `round: outside` | outer edge fillet, default 1.5 | `round: none` for sharp |

## 4. Feature words

Each feature names the device feature it serves (`for:`) and the face it goes through (`face:`), if that isn't obvious.

| Word | What Claude makes | Main options |
|---|---|---|
| `opening` | A cut-out lined up with a device feature | `for`, `margin` (default 1 around the feature), `plug` (adds room for the cable's overmould, default on for USB), `chamfer` |
| `button` | Access to a push button | `style: hole / flexure / plunger`; flexure is a printed spring tab, default for a lid |
| `light` | Window or light pipe over an LED | `style: hole / thin-skin / pipe`; thin-skin leaves 0.4 mm to glow through |
| `vent` | Air slots near a hot part | `over: <feature>`, `pattern: slots / holes / grille`, `area`, `face` |
| `standoff` | Post the device sits or screws on | `for: mount_holes`, `screw: M2 / M2.5 / M3`, `insert: heat-set / self-tap / none` |
| `ledge` / `rail` | Board rests on a ledge or slides in rails | `height` |
| `clip` | Snap catch holding the board | `count`, `at: <face>` |
| `cable` | Exit for a wire bundle | `size`, `strain-relief: yes/no` |
| `ears` / `mount` | Mounting tabs or a hole pattern on the outside | `screw`, `pattern: <device or spacing>` |
| `label` | Raised or engraved text | `text`, `face`, `depth` |

## 5. Parts and closures

A part file can hold several parts: `base`, `lid`, `adapter`, `spacer`, `bracket`.

| Word | Means |
|---|---|
| `closure: snap` | Lip on the lid with snap bumps; default for small boxes |
| `closure: screws M3 inserts` | Corner bosses with heat-set inserts in the base, countersunk holes in the lid |
| `closure: slide` | Lid slides in grooves from the back |
| `closure: friction` | Plain lip, `snug` fit |
| `split: <height or plane>` | Where the base ends and the lid starts |
| `carries: <device>` | This part holds another device (a fan, a display), using that device's own reference file |

## 6. Printing

| Word | Means |
|---|---|
| `print: flat-down` | Largest flat face on the bed, no supports (default) |
| `print: as-is` | Use the orientation in the file |
| `material: PLA / PETG / ASA` | PETG default for outdoors or warm places |
| `printer: <profile>` | Which measured profile supplies the clearances |

## 7. Reference device file

Measured once per device, stored in the device library. Example (values are placeholders until CP2):

```yaml
device: esp32-wroom-32d-devkit-30pin
source: printables-1202580.step     # or measured, or maker drawing
pcb: {along: 51.5, across: 28.3, thick: 1.6}   # placeholder, measure
front: usb
features:
  usb:          {face: front, type: micro-usb, center: [0, 0, 2.9], size: [8.0, 3.0]}
  btn_en:       {face: top, at: [-18.5, -10.5], cap: 3.5, height: 2.0}
  btn_boot:     {face: top, at: [-18.5, 10.5],  cap: 3.5, height: 2.0}
  led_power:    {face: top, at: [-14.0, 0.0]}
  hot_regulator: {face: top, at: [-20.0, 6.0], size: [6.5, 3.5]}
  headers:      {face: bottom, rows: 2, pitch: 2.54, pins: 15, length: 8.5}
tallest: 3.2    # tallest component above the PCB, the WROOM can
```

## 8. Examples

**Sentence form**

> Slip-fit box for the 30-pin WROOM, normal wall. USB opening at the front with plug room. Flexure buttons in the lid for EN and BOOT, thin-skin light over the power LED, slot vents over the regulator on the top. Board on four M2.5 standoffs, snap lid, two M3 ears on the back. PETG, flat-down.

**The same, as Claude writes it back**

```yaml
part: wroom-enclosure
device: esp32-wroom-32d-devkit-30pin
fit: slip
wall: normal
material: PETG
parts:
  base:
    features:
      - opening: {for: usb, plug: yes}
      - standoff: {for: mount_holes, screw: M2.5, insert: self-tap}
      - ears: {face: back, screw: M3, count: 2}
  lid:
    closure: snap
    features:
      - button: {for: btn_en, style: flexure}
      - button: {for: btn_boot, style: flexure}
      - light: {for: led_power, style: thin-skin}
      - vent: {over: hot_regulator, pattern: slots, face: top}
print: flat-down
```

**A change request**

> v2: USB opening 1 mm lower, slots longer, ears on the left instead of the back.

**A multi-part adapter**

> Lid for the same base that carries a 40 mm fan blowing in, with a finger guard and the screws on 32 mm spacing.

```yaml
part: wroom-fan-lid
fits: wroom-enclosure.base
parts:
  lid:
    closure: snap
    carries: {device: fan-40x10, face: top, airflow: in, guard: grille, screw: M3, spacing: 32}
```

## 9. Rules Claude follows

- Never guesses a feature position: it comes from the device file or a measurement, and every assumption is listed in the read-back.
- Every opening is checked against the device model, not by eye.
- Each version keeps its spec, code, STEP and STL together, and the change request goes in the commit message.
