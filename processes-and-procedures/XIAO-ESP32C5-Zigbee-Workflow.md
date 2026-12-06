# XIAO ESP32-C5 Zigbee: Repeatable Engineering Procedure

Procedure for developing Zigbee devices on the **Seeed Studio XIAO ESP32-C5** that join **Home Assistant ZHA** through a **Sonoff ZBDongle-E** coordinator, using **ESP-IDF** in **VS Code**.

| | |
|---|---|
| Last reviewed | 2026-12-05 |
| ESP-IDF | v6.1.1 |
| Zigbee library | `espressif/esp-zigbee-lib` 2.1.0 (control build: 1.6.9) |
| Coordinator | Sonoff ZBDongle-E (EmberZNet NCP) |
| Host | Home Assistant + ZHA |

> **Status of the claims in this document:** items marked **(unverified)** were not confirmed against a primary source or on hardware when this was written. See [Verification status](#9-verification-status).

## Contents

0. [Hardware prerequisite: attach the antenna](#0-hardware-prerequisite-attach-the-antenna)
1. [Recommended architecture](#1-recommended-architecture)
2. [New project creation workflow](#2-new-project-creation-workflow)
3. [Validation checkpoints](#3-validation-checkpoints)
4. [Radio diagnostics when a join fails](#4-radio-diagnostics-when-a-join-fails)
5. [Known pitfalls](#5-known-pitfalls)
6. [Home Assistant ZHA onboarding](#6-home-assistant-zha-onboarding)
7. [Golden repeatable workflow](#7-golden-repeatable-workflow)
8. [References](#8-references)
9. [Verification status](#9-verification-status)

---

## 0. Hardware prerequisite: attach the antenna

**The board has no onboard antenna.** The only way the radio reaches the air is the tiny **U.FL connector** on the top face, between the **R** (reset) and **B** (boot) buttons. Verified on the bench: with the **USB-C port toward you**, **R** is to the **right** of the antenna connector and **B** is to the **left** (mnemonic: **Reset = Right**). Seeed ships the antenna in the box, but it is easy to miss. The XIAO FPC Antenna A-01 is a thin black flag with a short black cable, and in the retail packaging it can be wrapped around black foam.

A board with no antenna attached still boots and can even join Wi-Fi at close range, so it looks healthy while Zigbee fails. In the original bring-up of this procedure, a week of troubleshooting ended when the antenna was found wrapped around the packaging foam and attached.

- [ ] Antenna found in the packaging
- [ ] Plug lined up over the U.FL socket and pressed **straight down** until it snaps flat
- [ ] Antenna adhesive side stuck down clear of metal; cable not coiled around the board
- [ ] Do not run Wi-Fi or Zigbee tests without the antenna attached

The bundled antenna is a 2.4 GHz part, which is correct for Zigbee.

---

## 1. Recommended architecture

| Layer | Standard | Why |
|---|---|---|
| ESP-IDF | **v6.1.1**, selected explicitly in the extension | Seeed's C5 router build compiled unchanged on v5.5.1 and v6.1.1, and joined ZHA. Arduino-ESP32's v6.1.1 library build bundles esp-zigbee-lib 2.1.0 and includes C5. |
| Zigbee library | `espressif/esp-zigbee-lib` **2.1.0**, exact pin, **no** `esp-zboss-lib` | Espressif positions 2.x for new designs and 1.x as bug-fix-only. |
| Control build | Seeed's unmodified 1.6.9 C5 router project | The only C5 project with a documented ZHA join. Used to separate hardware faults from code faults. |
| Role | **End Device** for battery sensors; **Router** only for mains/USB-powered devices | A router must stay powered, so a battery device cannot be one. The 1.6.9 control build is a router; soak-test end devices because of the parent-loss report on 2.0.5 (see Section 5). |
| Sensor model | **Temperature Measurement cluster (0x0402)** | ZHA ignores Analog Input sensors without unit/type information. |
| Coordinator | ZBDongle-E on EmberZNet NCP, **frozen** during device bring-up | A controlled variable. Do not change it while debugging a device. |
| Project origin | Copy the official example at the **same version** as the library | Never hand-author partitions or `CONFIG_ZB_*` options. |

### 1.1 1.6.9 vs 2.x

**2.x is the standard for new projects; 1.6.9 is the control build.** The two are **not interchangeable**:

- 2.x replaced the ZBOSS-based stack with Espressif's own stack
- APIs were renamed from `esp_zb_*` to `ezb_*`
- The 1.x `zb_storage` partition is gone: the 2.1.0 example keeps Zigbee network data in the regular `nvs` partition (its table has `nvs`, `otadata`, `phy_init`, `factory`, `zb_fct`)
- `esp-zboss-lib` is no longer a dependency

One library major per project. Switching a board between majors requires `idf.py erase-flash`.

### 1.2 Source conflicts and how this document resolves them

1. Espressif's SDK README recommends **ESP-IDF v5.5.6**. Seeed's build and Arduino-ESP32's bundle both work on **v6.1.1**. This procedure uses v6.1.1. If a defect reproduces only on 6.1.1, rebuild the identical project under v5.5.6 as the bisect step.
2. Seeed's ESP-IDF wiki guide targets IDF v5.3.2+ and the 1.x-era example layout (`esp_zigbee_HA_sample`, `esp-zboss-lib ~1.6`). Treat Seeed's repo project (not the wiki page) as current.
3. Espressif says 2.x for new designs, but the only published C5 + ZHA success found is on 1.6.9. This is why [Stage 0](#71-stage-0-controls) exists.

---

## 2. New project creation workflow

**P0. Workspace.** One project per VS Code window. Do not use multi-root workspaces: a stale `IDF_TARGET` leaks into the bootloader sub-build.

**P1. Pin the target in three places.**

- `.vscode/settings.json`:
  ```json
  { "idf.customExtraVars": { "IDF_TARGET": "esp32c5" } }
  ```
- `sdkconfig.defaults`:
  ```
  CONFIG_IDF_TARGET="esp32c5"
  ```
- One run of `idf.py set-target esp32c5` in the terminal (P5)

**P2. Select ESP-IDF v6.1.1** in the extension, then open a **fresh** ESP-IDF terminal.

**P3. Source.** Clone `esp-zigbee-sdk` at the release tag matching the library version. Copy the example folder (temperature sensor) into your workspace, outside the SDK and IDF trees. Delete any `build/`, `sdkconfig`, `managed_components/`, `dependencies.lock` that came with it.

**P4. Pin dependencies** in `main/idf_component.yml`:

```yaml
dependencies:
  espressif/esp-zigbee-lib: "==2.1.0"
  idf:
    version: ">=5.5.0"
```

Remove any `esp-zboss-lib` line. In `sdkconfig.defaults`, keep the example's own `CONFIG_ZB_*` lines unchanged, add `CONFIG_IDF_TARGET="esp32c5"`, and set flash size to 8 MB (the XIAO C5's actual flash size).

**P5. Set target and resolve** (run in the terminal, not the GUI):

```
idf.py set-target esp32c5
idf.py reconfigure
```

`set-target` clears the build directory and regenerates `sdkconfig` from scratch.

**P6. Commit** `sdkconfig.defaults`, `partitions.csv`, `main/idf_component.yml`, `dependencies.lock`. Git-ignore `build/`, `sdkconfig`, `managed_components/`.

**P7. Build.** **P8. Flash and monitor.** Validate each with [Section 3](#3-validation-checkpoints).

---

## 3. Validation checkpoints

Every checkpoint has an **expected result**, a **failure signature**, and a **recovery**. Do not proceed past a failed checkpoint.

### CP0: Toolchain identity

```
idf.py --version
idf.py --list-targets
```

- **Expect:** `ESP-IDF v6.1.1`; the target list contains `esp32c5`.
- **Fail:** another version, or no `esp32c5`.
- **Recover:** reselect v6.1.1 in the extension, open a new terminal, rerun.

### CP1: Environment target

```powershell
echo $env:IDF_TARGET        # PowerShell
echo $IDF_TARGET            # bash
```

- **Expect:** empty or `esp32c5`.
- **Fail:** `esp32`. ESP-IDF then errors that `sdkconfig`'s target differs from the environment variable.
- **Recover:** fix `idf.customExtraVars`, close **all** terminals, open a new one. Last resort: `Remove-Item Env:IDF_TARGET` (PowerShell) or `unset IDF_TARGET` (bash).

### CP2: Target set

- **Expect:**
  - Output: `Set Target to: esp32c5, new sdkconfig will be created.`
  - `sdkconfig` contains `CONFIG_IDF_TARGET="esp32c5"`
  - `build/project_description.json` has `"target": "esp32c5"`
- **Fail:** any other target, or a wrong-chip message.
- **Recover:** delete `build/` and `sdkconfig`, fix CP1, rerun `idf.py set-target esp32c5` in the terminal.

### CP3: Dependencies resolved

Inspect `dependencies.lock` and `managed_components/`.

- **Expect:** `espressif/esp-zigbee-lib` at **2.1.0**; **no** `esp-zboss-lib`.
- **Fail:** another version, or zboss present.
- **Recover:** fix the manifest, delete `managed_components/` and `dependencies.lock`, rerun `idf.py reconfigure`.

### CP4: Build

- **Expect:**
  - `Building ESP-IDF components for target esp32c5`
  - `riscv32-esp-elf` compiler paths
  - Build completes; image fits the app partition
- **Fail A:** compiler paths show `xtensa-*`. The target resolved to `esp32`. Stop and redo CP1 and CP2.
- **Fail B:** `IDF_TARGET 'esp32c5' in CMake cache does not match currently selected IDF_TARGET '…'`. Stale environment. Close other workspace folders, fix CP1, `idf.py fullclean`, rebuild.
- **Fail C:** missing `esp_zigbee_core.h` or unresolved `esp_zb_*` symbols. 1.x code against the 2.x library (or the reverse). Use code from the example of the same library version.

### CP5: Partition table

- **Expect (2.x):** the custom partition table matches the same-version example: an `nvs` partition (which holds the Zigbee network data), and **no** `zb_storage`.
- **Expect (1.x control build only):** `zb_storage` present with `fat` subtype.
- **Fail:** a 1.x table (`zb_storage`) used with 2.x, or a 2.x table with 1.x.
- **Recover:** copy `partitions.csv` from the same-version example, then `idf.py -p <PORT> erase-flash` and reflash.

### CP6: Flash

```
idf.py -p <PORT> flash monitor
```

- **Expect:** esptool identifies an ESP32-C5; flash completes; ROM boot banner appears.
- **Fail A:** chip/target mismatch. Back to CP1 and CP2.
- **Fail B:** no port or timeout. Enter download mode manually (hold BOOT, tap RESET; standard XIAO procedure, not re-verified for C5) and flash again.

### CP7: Stack start

- **Expect:** stack initializes in the configured role; first boot reports factory-new; network steering starts. Exact log strings vary by example. The invariant is *init → factory-new check → steering*.
- **Fail:** reset loop or NVS/partition error. Go to CP5.
- **Fail:** stack runs but never steers. The example's signal handler gates steering on a factory-new check, and a board holding old network data fails it. Run `erase-flash`.

> A startup line like `Zigbee signal=23 status=ESP_FAIL` is typically `PRODUCTION_CONFIG_READY` reporting that no factory production config exists. This is normal for a dev board **(unverified: confirm in `esp_zigbee_type.h`)**.

### CP8: Join

Open ZHA **Add device** first, then reset the board.

- **Expect:** join-success log with PAN ID, channel and short address; ZHA shows the device and completes the interview.
- **Fail:** repeated join failures with a status code.
- **Recover:** permit join must be open **before** the board starts steering. The board must be within a few meters of the dongle for the first join. After three failed windows, run [Section 4](#4-radio-diagnostics-when-a-join-fails), then the [Stage 0](#71-stage-0-controls) controls.

### CP9: Descriptor sanity

On the ZHA device page:

- **Expect:** correct manufacturer and model; device type matches the role being built (**End Device** for battery sensors such as the temperature sensor; Router only for mains/USB-powered routers); power source matches (battery or mains); Temperature Measurement cluster (0x0402) listed.
- **Fail:** garbled model/manufacturer. ZCL strings need a correct length prefix.
- **Recover:** fix the code, remove the device in ZHA, `erase-flash`, re-pair.

### CP10: Data path

- **Expect:** the temperature entity updates and is within 0.5 °C of a reference thermometer.
- **Fail:** `85.0`, `0`, or `unavailable`. See the DS18B20 row in [Section 5](#5-known-pitfalls).

### CP11: Persistence

Power-cycle the board.

- **Expect:** non-factory-new boot; the device returns online in ZHA without permit join or a new interview.
- **Fail:** factory-new on every boot. Zigbee network data is not persisting in `nvs` (2.x) or `zb_storage` (1.x); go to CP5.

### CP12: Repeatability proof

Remove from ZHA → `erase-flash` → flash → pair.

- **Expect:** clean join with identical descriptors.
- **Fail:** anything different from CP8 to CP10. That is a bug in your process; fix it before calling the project done.

### CP13: Leave and rejoin

Two paths back to factory-new, both implemented in the firmware.

**A. Leave from ZHA.** Remove the device on its ZHA device page while the board is powered and the serial monitor is attached.

- **Expect:** the board logs the leave, erases its Zigbee network data and reboots (or resets the stack) factory-new, then starts network steering. With ZHA **Add device** open, it re-pairs cleanly with the same descriptors as CP9.
- **Fail:** the board keeps its old network data and never steers, or reboots into a non-factory-new state.
- **Recover:** handle the leave signal in the firmware's Zigbee signal handler by erasing Zigbee NVRAM and restarting steering. Check the exact signal and API names in the same-version example **(unverified for 2.1.0)**.

**B. Local factory reset.** After the board has booted, long-press the XIAO **BOOT** button (GPIO28).

- **Expect:** the board logs the reset, erases Zigbee NVRAM and re-enters network steering. ZHA still lists the old device until you remove it; re-pairing with **Add device** open gives the same descriptors as CP9.
- **Fail:** no log on long-press, or the board still rejoins with old network data.
- **Recover:** confirm the button is read on GPIO28 (per Seeed's wiki) and that the press is only read after boot, so the ROM bootloader's download mode is not triggered.

---

## 4. Radio diagnostics when a join fails

Run in this order. Stop at the first test that fails.

### 4.1 Antenna and distance

- Antenna attached and snapped flat (see [Section 0](#0-hardware-prerequisite-attach-the-antenna))
- Board about 30 cm from the dongle
- ZHA **Add device** open, **then** reset the board

### 4.2 Do not trust ZHA debug logs for "no attempt seen"

A joining device's beacon requests are answered inside the dongle's firmware. Host-side logs (zigpy, bellows) do not record them, and the host typically sees nothing until an association completes. An empty ZHA log does **not** prove the board is silent.

### 4.3 Wi-Fi 2.4 GHz scan (tests the 2.4 GHz receive path)

Build ESP-IDF's `examples/wifi/scan` for `esp32c5`.

- **Pass:** neighboring 2.4 GHz networks appear on channels 1 to 11 with sensible RSSI (roughly -40 to -75 dBm nearby).
- A later Wi-Fi connect failure prints a disconnect reason. `NO_AP_FOUND` means it cannot hear the AP; `AUTH_FAIL` means it heard it and was rejected.
- A successful **5 GHz** connection does **not** test the 2.4 GHz path (the chip has separate `ANT_2G` and `ANT_5G` pins).

### 4.4 Zigbee active scan from the board (decisive test)

In the 1.6.9 control build, call once from the signal handler on `DEVICE_FIRST_START` / `DEVICE_REBOOT`:

```c
static void scan_cb(esp_zb_zdp_status_t status, uint8_t count, esp_zb_network_descriptor_t *nwk)
{
    ESP_LOGI("SCAN", "status=%d networks=%d", status, count);
    for (uint8_t i = 0; i < count; i++) {
        ESP_LOGI("SCAN", "PAN 0x%04x permit_join=%d", nwk[i].short_pan_id, nwk[i].permit_joining);
    }
}

/* ... in the signal handler ... */
esp_zb_zdo_active_scan_request(ESP_ZB_TRANSCEIVER_ALL_CHANNELS_MASK, 5, scan_cb);
```

Check the channel-mask macro name in your library's headers **(unverified for your pinned version)**. In 2.x this API is replaced by `ezb_nwk_scan()`.

Run with ZHA **Add device** open:

| Result | Meaning |
|---|---|
| Your ZHA PAN appears with `permit_join=1` | TX and RX work. The problem is in the join step (security, steering logic, stale state). |
| Other Zigbee networks appear, but not yours | RX works. Check distance, antenna, and whether permit join is really open. |
| `networks=0`, antenna attached, board 30 cm from the dongle | First real evidence of a radio fault. Repeat on the 1.6.9 control build. Still zero: contact Seeed for a replacement. |

---

## 5. Known pitfalls

| Pitfall | Cause | Standing rule |
|---|---|---|
| **No antenna attached** | Board has no onboard antenna; the included FPC antenna is separate and easy to miss | [Section 0](#0-hardware-prerequisite-attach-the-antenna) is the first check on every new board |
| `IDF_TARGET=esp32` in new terminals | ESP-IDF defaults to `esp32` when nothing sets a target. The VS Code extension can export `IDF_TARGET=esp32` when no `sdkconfig` exists and `customExtraVars` is unset (known extension issue; check its GitHub tracker for fix status). | Always do the three-place pin in P1 |
| Target reverts after deleting `sdkconfig` | Deleting it drops the target back to `esp32` | Never delete `sdkconfig` without rerunning `set-target` |
| Xtensa vs RISC-V toolchain mismatch | The C5 is RISC-V. Xtensa paths appear only when the target resolves to `esp32`. | A symptom of the rows above; use the CP4 compiler-path check |
| Mixing 1.x and 2.x | API rename, `zb_storage` removed (2.x uses `nvs`), ZBOSS removed | One library major per project; `erase-flash` when switching a board |
| Stale network data | Old NVRAM makes the device skip steering | Erase flash before any re-pair |
| ZHA caches the interview | Changed endpoints, clusters or strings after pairing leave ZHA with the old descriptors | Any descriptor change means remove from ZHA, erase, re-pair |
| Analog Input for temperature | ZHA drops it without unit/type information | Use cluster 0x0402 |
| End device + BLE on 2.0.5 | Reported to go factory-new after a lost parent poll | Soak-test every end device before relying on it; no ED + BLE without a long soak test |
| Out-of-range first join | A joining device needs direct radio contact | Pair within a few meters of the dongle |
| Dongle serial saturation | At 115200 baud without flow control, heavy OTA traffic reset the NCP for one user; a software-flow-control build fixed it | Freeze coordinator firmware; log its version; do not change it mid-bring-up |
| XIAO C5 board facts | User LED is GPIO27. BOOT is GPIO28 (per Seeed's wiki). Flash is 8 MB. | Do not copy GPIO0 or 4 MB values from generic examples |
| DS18B20 behavior | Reads +85.0 °C on power-up; conversion takes up to ~750 ms at 12-bit; needs a 4.7 kΩ pull-up to 3.3 V | Reject exactly 85.0 on the first read; read in a separate task from the Zigbee task; send ZCL values in 0.01 °C units |

---

## 6. Home Assistant ZHA onboarding

1. **Freeze the coordinator.** ZBDongle-E on EmberZNet NCP at 115200 baud. Record the firmware version.
2. **Enable debug logging** before pairing:
   ```yaml
   logger:
     default: info
     logs:
       homeassistant.components.zha: debug
       zigpy: debug
       bellows: debug
   ```
3. **Prepare the device:** freshly erased (CP12 state), antenna attached, within a few meters of the dongle, serial monitor attached.
4. **ZHA → Add device** (currently under Settings → Connectivity → Zigbee). The window is time-limited.
5. **Then** reset the board. Watch the monitor for CP7 and CP8.
6. **Wait for the interview to finish.** Do not power-cycle mid-interview.
7. **Verify CP9 and CP10** on the device page. Name the device and area only after CP9 passes.
8. **Run CP11, CP12 and CP13** once per project version before calling it done.

---

## 7. Golden repeatable workflow

### 7.1 Stage 0: controls

Run once, and again after any change to ESP-IDF, dongle firmware, or the Home Assistant major version.

- [ ] Antenna attached and snapped flat
- [ ] Flash Seeed's **unmodified 1.6.9** C5 router and join ZHA
- [ ] Flash your **unmodified 2.1.0** example and join ZHA

**Gate:**

- 1.6.9 joins but 2.1.0 fails: hardware and coordinator are fine; the fault is the 2.x stack on C5 or ZHA. Report it to the `esp-zigbee-sdk` repo, and ship that project on 1.6.9 using the 1.x-layout example.
- Both fail: fix RF, dongle or ZHA before touching code. Start with [Section 4](#4-radio-diagnostics-when-a-join-fails).

### 7.2 Per-project checklist

- [ ] **Antenna attached** ([Section 0](#0-hardware-prerequisite-attach-the-antenna))
- [ ] P0: new window, single folder
- [ ] P1: three-place target pin
- [ ] P2: ESP-IDF v6.1.1 selected, fresh terminal
- [ ] P3: example copied from the SDK at the matching tag; generated files removed
- [ ] P4: library pinned `==2.1.0`, zboss removed, 8 MB flash
- [ ] P5: `set-target esp32c5` then `reconfigure`
- [ ] P6: lock file and defaults committed
- [ ] CP0 to CP3 pass **before** the first build
- [ ] CP4 to CP6 pass on the **unmodified** example
- [ ] CP7 to CP9 pass on the **unmodified** example
- [ ] Only now add your sensor code and edits
- [ ] CP10 to CP13 pass after the edits
- [ ] Any library, ESP-IDF or descriptor change is a separate commit followed by a rerun of CP4 to CP13

### 7.3 Bring-up log

Keep one row per run in the project repo.

| Date | ESP-IDF | Lib version | Target | Role | Dongle firmware | HA / ZHA | Device IEEE | Checkpoints passed | Notes |
|---|---|---|---|---|---|---|---|---|---|
| | | | esp32c5 | End Device / Router | | | | | |

---

## 8. References

- Espressif ESP-Zigbee SDK: https://github.com/espressif/esp-zigbee-sdk
- ESP-Zigbee SDK 2.x migration guide: https://docs.espressif.com/projects/esp-zigbee-sdk/en/latest/esp32/migration-guide/v2.x/overview.html
- Seeed C5 Zigbee router project (known-good control, 1.6.9): https://github.com/Seeed-Studio/xiao-esphome-projects/pull/76
- Seeed XIAO ESP32-C5 Zigbee (ESP-IDF) guide: https://wiki.seeedstudio.com/xiao_esp32c5_zigbee_idf/
- Seeed XIAO ESP32-C5 Wi-Fi usage (antenna attachment): https://wiki.seeedstudio.com/xiao_esp32c5_wifi_usage/
- Arduino-ESP32 on ESP-IDF v6.1.1 (bundles esp-zigbee-lib 2.1.0): https://github.com/espressif/arduino-esp32/pull/13136
- ESPHome report on 2.0.5 end-device parent loss: https://github.com/esphome/esphome/issues/22013
- ZBDongle-E OTA / NCP reset thread: https://community.home-assistant.io/t/solved-sonoff-zbdongle-e-ota-updates-crash-zha-with-ncp-reset/1003119

---

## 9. Verification status

| Item | Status |
|---|---|
| Antenna omission as the cause of a failed join (this board) | **Confirmed on hardware** |
| Seeed C5 router on 1.6.9 joins ZHA | Reported by Seeed's project; same-board join confirmed on hardware |
| esp-zigbee-lib 2.1.0 builds on ESP-IDF 6.1.1 for C5 | Supported by Arduino-ESP32's bundled build; not built locally |
| C5 + esp-zigbee-lib 2.x + ZHA join | **Not verified.** No published report found. The Stage 0 gate resolves it per project. |
| Exact 2.x Kconfig names, example paths, release tag names | **Not verified.** Copy from the same-version example. |
| 2.1.0 example: no `zb_storage`, Zigbee data in `nvs`, no `esp-zboss-lib` | Taken from the official 2.1.0 HA temperature sensor example (greenhouse PR 2); not yet run on hardware |
| `esp_zb_zdo_active_scan_request` channel-mask macro name | **Not verified** for the pinned version |
| Signal 23 = `PRODUCTION_CONFIG_READY` | **Not verified** in a header |
| BOOT = GPIO28 | **Verified** in Seeed's XIAO ESP32-C5 wiki (not checked against the schematic) |
| Leave-signal handling API names in 2.1.0 (CP13 A) | **Not verified** |
| Manual download-mode steps for C5 | Standard XIAO procedure; **not re-verified** for C5 |
| VS Code extension `IDF_TARGET` behavior fix status | **Not verified** whether shipped |
