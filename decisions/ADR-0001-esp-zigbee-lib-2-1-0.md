# ADR-0001: Use esp-zigbee-lib 2.1.0 (latest stable), pinned

| | |
|---|---|
| Status | Accepted |
| Date | 2026-12-05 |
| Deciders | Chris (decision), Claude (research and recommendation) |

## Context

- AOP Zigbee devices run on the Seeed XIAO ESP32-C5 with ESP-IDF v6.1.1 and join Home Assistant ZHA through a Sonoff ZBDongle-E coordinator on channel 20.
- The first device to join ZHA was Espressif's on/off light example on `esp-zigbee-lib` 1.6.9 with `esp-zboss-lib`. It was a stand-in to prove the C5 could join, not a chosen platform.
- Earlier C5 join failures had looked like a library problem. The cause was an unattached antenna (the XIAO C5 has no onboard antenna).
- `esp-zigbee-lib` 2.1.0 is the latest stable release. Espressif's 2.x HA temperature sensor end-device example matches the first real device (a DS18B20 sensor). 2.x needs no separate `esp-zboss-lib`.
- The sensor is meant to run on battery eventually, so it must be a Zigbee end device, not a router.

## Decision

- New AOP Zigbee devices use `espressif/esp-zigbee-lib` **2.1.0**, pinned exactly (`"==2.1.0"`) in `main/idf_component.yml`, with `dependencies.lock` committed. No `esp-zboss-lib`.
- Device projects start from Espressif's official example at the same release (the temperature sensor uses the 2.1.0 HA temperature sensor end-device example).
- Battery devices are end devices; routers are only for mains or USB-powered devices.
- Upgrades are deliberate, tested changes: one commit that changes only the version, then `idf.py erase-flash`, re-pair, and rerun checkpoints CP4 to CP13.

## Alternatives considered

- **Stay on 1.6.9, the version that had already joined ZHA.** Rejected: it was only a stand-in, the failures it seemed to avoid were the antenna, and it would mean a 1.x to 2.x migration later.
- **Use a version range (`~2.1.0` or `^2.0.0`).** Rejected: an upgrade could arrive silently and change behavior between builds.

## Consequences

- Builds are reproducible, and the library version is visible in the manifest and lock file.
- The 1.6.9 on/off example stays in `greenhouse/zigbee-devices/zigbee-learning/` as a diagnostic fallback only, to separate hardware or radio faults from library faults.
- 2.x keeps Zigbee network data in the `nvs` partition (no `zb_storage`), so workflow checkpoint CP5 must reflect that.
- 2.1.0 end-device behavior on battery (sleep, parent loss) is not yet proven; soak-test it before relying on battery operation.
- A newer stable release does not trigger an upgrade by itself; it needs a new ADR or a tested upgrade PR.

## Links

- [Firmware and Software](../firmware-and-software.md) section 3
- [XIAO ESP32-C5 Zigbee Workflow](../processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md)
- Greenhouse temperature sensor firmware: `greenhouse/zigbee-devices/xiao-c5-temp-sensor/fw/`
- [espressif/esp-zigbee-sdk](https://github.com/espressif/esp-zigbee-sdk)
