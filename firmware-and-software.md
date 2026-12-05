# Firmware and Software

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | All firmware; ESP32 Zigbee devices in detail. Host software (scripts, Home Assistant config) only sections 1, 2 and 8. |
| Detailed procedure | [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md) |

## Purpose

Every firmware project must build the same way on any machine, months later, and reach a known-good state before custom code is added. This standard says **what** is required. The workflow document says **how**, step by step.

## Rules

### 1. Pin everything that changes behavior

- **Toolchain:** name the exact ESP-IDF version in the project README. The install path (`idf.currentSetup`, `IDF_PATH`) is machine-specific and stays out of the repo; see [Configuration and Paths](configuration-and-paths.md).
- **Libraries:** pin exact versions in `main/idf_component.yml` (`"==2.1.0"`, not `"~2.1.0"` or `"^2.0.0"`). Commit `dependencies.lock`.
- **Target:** pin the chip in three places (VS Code `idf.customExtraVars`, `sdkconfig.defaults`, and one `idf.py set-target`), as in workflow step P1.
- **Coordinator:** record the coordinator firmware version. Do not change it while bringing up a device.

### 2. Commit configuration intent, not generated state

- Serial ports come from `ESPPORT` or `idf.py -p`, never from committed files.
- Commit: `sdkconfig.defaults`, `partitions.csv`, `main/idf_component.yml`, `dependencies.lock`, `Kconfig.projbuild`.
- Do not commit: `build/`, `managed_components/`, `sdkconfig`, `sdkconfig.old`.
- Any setting you changed in `menuconfig` must be copied into `sdkconfig.defaults`, or it is lost.
- See [Version Control Practices](version-control-practices.md) section 3.

### 3. Use the latest stable Zigbee library, pinned

- New projects use the **latest stable `espressif/esp-zigbee-lib`**, currently **2.1.0**, pinned exactly in `main/idf_component.yml`. 2.x needs no `esp-zboss-lib` (the official 2.1.0 example lists none); add a companion library only if the same-version official example declares it.
- **Upgrades are deliberate, tested changes:** one commit that changes only the library version (and `dependencies.lock`), then `idf.py erase-flash`, a re-pair, and a rerun of checkpoints CP4 to CP13. Never let a version range pull in an upgrade silently.
- Do not mix library majors (1.x and 2.x) in one project. Switching a board between them requires `idf.py erase-flash`.

| Item | Current standard |
|---|---|
| ESP-IDF | v6.1.1 |
| `espressif/esp-zigbee-lib` | 2.1.0 (latest stable) |
| Target | `esp32c5` (Seeed XIAO ESP32-C5) |
| Role | End device for battery devices; router only for mains/USB-powered devices |
| Coordinator | Sonoff ZBDongle-E, Home Assistant ZHA |

### 4. Start from the official example, not a blank project

- A new device project starts as a copy of Espressif's official `esp-zigbee-sdk` example for the device type, at the **same release as the pinned library** (for a temperature sensor: the HA temperature sensor end-device example). Never hand-write partition tables or `CONFIG_ZB_*` options.
- **Diagnostic fallback only:** `greenhouse/zigbee-devices/zigbee-learning/HA_on_off_light` (esp-zigbee-lib 1.6.9, ESP-IDF 6.1.1) has joined ZHA on this hardware. If a new 2.x device will not join, flash that example to separate a hardware, radio or coordinator fault from a library or code fault. Do not base new projects on it.
- Check the antenna first. Earlier C5 join failures were caused by an unattached antenna, not by the library (workflow section 0).

### 5. Device-specific values are Kconfig options

- GPIO pins, report intervals, thresholds and similar per-build values go in `main/Kconfig.projbuild`, with defaults that match the reference wiring. No hard-coded pin numbers in `.c` files.
- Use XIAO ESP32-C5 values, not generic example values: 8 MB flash, user LED on GPIO27. Set 8 MB flash in `sdkconfig.defaults`; examples often default to a smaller size (the 1.6.9 on/off example used 2 MB).

### 6. Use standard Zigbee clusters ZHA understands

- Report measurements with the standard ZCL cluster for the quantity (for example Temperature Measurement 0x0402, in 0.01 °C units), not Analog Input.
- Set a real manufacturer name and model identifier.
- Changing endpoints, clusters or descriptor strings after pairing means: remove the device from ZHA, `erase-flash`, re-pair.

### 7. Prove it with the checkpoints before calling it done

- Run workflow checkpoints CP0 to CP9 on the **unmodified** official example before adding custom code, then CP10 to CP13 after. CP13 needs firmware that handles a ZHA leave and a BOOT-button factory reset.
- Record each run in the device's `test-results/` folder using the bring-up log table (workflow section 7.3).
- A library, ESP-IDF or descriptor change is its own commit, followed by a rerun of CP4 to CP13.

### 8. Each project has a README that someone else can follow

The firmware README states, exactly:

- Hardware and wiring (including the antenna; the XIAO C5 has no onboard antenna)
- ESP-IDF version and how to select it
- Build and flash commands in order, starting with `idf.py set-target <chip>`
- How to pair with ZHA
- Current version and known limitations

### 9. Power design is decided up front

- State the intended power source (USB, mains, battery) in the device README from the start, because it fixes the Zigbee role: routers must stay powered; battery devices are end devices.
- Battery work (sleep, poll intervals, parent-loss handling) is a separate, measured step after a USB-powered end device works. *(Proposed; the workflow's pitfalls list a reported end-device parent-loss issue on 2.0.5, so soak-test 2.1.0 before relying on battery operation.)*

## Versioning

Firmware uses semantic versions (`MAJOR.MINOR.PATCH`). Put the version in the project's `CMakeLists.txt` (`PROJECT_VER`), the Zigbee Basic cluster software build ID *(proposed)*, and the Git tag (see [Version Control Practices](version-control-practices.md) section 7).
