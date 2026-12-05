# Firmware and Software

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | All firmware; ESP32 Zigbee devices in detail. Host software (scripts, Home Assistant config) only sections 1, 2 and 7. |
| Detailed procedure | [XIAO ESP32-C5 Zigbee Workflow](processes-and-procedures/XIAO-ESP32C5-Zigbee-Workflow.md) |

## Purpose

Every firmware project must build the same way on any machine, months later, and reach a known-good state before custom code is added. This standard says **what** is required. The workflow document says **how**, step by step.

## Rules

### 1. Pin everything that changes behavior

- **Toolchain:** name the exact ESP-IDF version in the project README and in `.vscode/settings.json` (`idf.currentSetup`).
- **Libraries:** pin exact versions in `main/idf_component.yml` (`"==1.6.9"`, not `"~1.6.0"`). Commit `dependencies.lock`.
- **Target:** pin the chip in three places (VS Code `idf.customExtraVars`, `sdkconfig.defaults`, and one `idf.py set-target`), as in workflow step P1.
- **Coordinator:** record the coordinator firmware version. Do not change it while bringing up a device.

### 2. Commit configuration intent, not generated state

- Commit: `sdkconfig.defaults`, `partitions.csv`, `main/idf_component.yml`, `dependencies.lock`, `Kconfig.projbuild`.
- Do not commit: `build/`, `managed_components/`, `sdkconfig`, `sdkconfig.old`.
- Any setting you changed in `menuconfig` must be copied into `sdkconfig.defaults`, or it is lost.
- See [Version Control Practices](version-control-practices.md) section 3.

### 3. Start from a known-good baseline

- A new device project starts as a copy of a project that **has already joined ZHA on this hardware**, at the same library version. Never hand-write partition tables or `CONFIG_ZB_*` options.
- The current known-good baseline is `greenhouse/zigbee-devices/zigbee-learning/HA_on_off_light`:

| Item | Value (from its `dependencies.lock` and `sdkconfig`) |
|---|---|
| ESP-IDF | v6.1.1 |
| `espressif/esp-zigbee-lib` | 1.6.9 |
| `espressif/esp-zboss-lib` | 1.6.9 |
| Target | `esp32c5` (Seeed XIAO ESP32-C5) |
| Role | End device (`CONFIG_ZB_ZED=y`) |
| Coordinator | Sonoff ZBDongle-E, Home Assistant ZHA |

- **Known conflict:** the workflow document recommends esp-zigbee-lib **2.1.0** in the router role for new designs. A C5 + 2.x + ZHA join has **not** been verified, while 1.6.9 has. Until a 2.x project passes the workflow's Stage 0 gate on this hardware, **1.6.9 is the baseline**. Update this table when that changes.
- Do not mix library majors (1.x and 2.x) in one project. Switching a board between them requires `idf.py erase-flash`.

### 4. Device-specific values are Kconfig options

- GPIO pins, report intervals, thresholds and similar per-build values go in `main/Kconfig.projbuild`, with defaults that match the reference wiring. No hard-coded pin numbers in `.c` files.
- Use XIAO ESP32-C5 values, not generic example values: 8 MB flash, user LED on GPIO27. *(The baseline example's `sdkconfig` still says 2 MB flash; set 8 MB in `sdkconfig.defaults` for new projects.)*

### 5. Use standard Zigbee clusters ZHA understands

- Report measurements with the standard ZCL cluster for the quantity (for example Temperature Measurement 0x0402, in 0.01 °C units), not Analog Input.
- Set a real manufacturer name and model identifier.
- Changing endpoints, clusters or descriptor strings after pairing means: remove the device from ZHA, `erase-flash`, re-pair.

### 6. Prove it with the checkpoints before calling it done

- Run workflow checkpoints CP0 to CP9 on the **unmodified** baseline before adding custom code, then CP10 to CP12 after.
- Record each run in the device's `test-results/` folder using the bring-up log table (workflow section 7.3).
- A library, ESP-IDF or descriptor change is its own commit, followed by a rerun of CP4 to CP12.

### 7. Each project has a README that someone else can follow

The firmware README states, exactly:

- Hardware and wiring (including the antenna; the XIAO C5 has no onboard antenna)
- ESP-IDF version and how to select it
- Build and flash commands in order, starting with `idf.py set-target <chip>`
- How to pair with ZHA
- Current version and known limitations

### 8. Power design is decided up front

- State the intended power source (USB, mains, battery) in the device README from the start, because it fixes the Zigbee role: routers must stay powered; battery devices are sleepy end devices.
- Battery work (light/deep sleep, poll intervals, parent-loss handling) is a separate, measured step after a powered version works. *(Proposed; based on the reported end-device parent-loss issue listed in the workflow's pitfalls.)*

## Versioning

Firmware uses semantic versions (`MAJOR.MINOR.PATCH`). Put the version in the project's `CMakeLists.txt` (`PROJECT_VER`), the Zigbee Basic cluster software build ID *(proposed)*, and the Git tag (see [Version Control Practices](version-control-practices.md) section 7).
