# Hardware Documentation

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | Every physical device or system in an AOP repository |

## Purpose

Anyone should be able to rebuild, repair or re-order parts for a device from its repo alone, years later.

## Required documents

Each device folder ([Project Organization](project-organization.md) section 3) holds these, under `hardware/` unless noted.

| Document | Location | Contents |
|---|---|---|
| Bill of materials | `hardware/bom.md` (or `.csv`) | Every part, see section 1 |
| Pin and wiring table | `hardware/wiring.md` | See section 2 |
| Wiring diagram | `hardware/wiring.md` | Mermaid diagram, or an image in `hardware/` |
| Enclosure and CAD | `hardware/cad/` | Source files (for example `.f3d`, `.step`) and print files (`.stl`, `.3mf`), with a README naming the tool and version |
| Bench photos | Google Drive | Linked from the device README, see section 4 |
| Power notes | Device `README.md` | See section 5 |

## 1. Bill of materials

| Ref | Part | Qty | Supplier (link) | Unit cost | Notes |
|---|---|---|---|---|---|
| U1 | Seeed XIAO ESP32-C5 | 1 | Seeed Studio (product page link) | $ | Needs external 2.4 GHz antenna |
| R1 | 4.7 kΩ resistor | 1 | (product page link) | $ | DS18B20 pull-up to 3.3 V |

- Include the date the costs were checked, and a total.
- Link the exact product page, not a search result. Note substitutes that are known to work.

## 2. Pin and wiring table

| Signal | Board pin | GPIO | Connects to | Notes |
|---|---|---|---|---|
| 1-Wire data | D0 | GPIO1 (LP_GPIO1) | DS18B20 DQ | 4.7 kΩ pull-up to 3.3 V |
| 3.3 V | 3V3 | | DS18B20 VDD, pull-up | |
| GND | GND | | DS18B20 GND | |

GPIO numbers in the table must match the Kconfig defaults in the firmware ([Firmware and Software](firmware-and-software.md) section 5).

## 3. Wiring diagram

Prefer Mermaid, because it diffs and renders on GitHub:

```mermaid
flowchart LR
  XIAO["XIAO ESP32-C5"] -- "D0 / GPIO1" --> DQ["DS18B20 DQ"]
  XIAO -- 3V3 --> VDD["DS18B20 VDD"]
  XIAO -- GND --> GND["DS18B20 GND"]
  R1["4.7 kΩ"] --- DQ
  R1 --- VDD
```

Use an image (exported PNG or SVG, under 1 MB) when the layout matters, such as a perfboard or connector pinout.

## 4. Photos and media

- Bench photos and videos live in Google Drive, in one folder per device. Link the folder from the device README.
- Commit a photo to `images/` only when it documents something the text needs (for example the finished wiring). Compress it to under 1 MB.

## 5. Power and battery notes

State in the device README:

- Power source: USB, mains adapter or battery (cell type and capacity).
- Measured current: active, transmitting and sleeping, with the meter used.
- Expected battery life and how it was estimated.
- Protection: fuse, reverse-polarity, LiPo protection circuit, charge method.
- Safety notes for mains or LiPo, following [The AOP Way](the-aop-way.md) principle 8.
