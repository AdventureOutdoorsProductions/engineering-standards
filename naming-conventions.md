# Naming Conventions

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-05 |
| Applies to | Repositories, branches, commits, versions, Home Assistant and network names |

## Purpose

Predictable names make things findable months later, by search or by eye.

## Rules

### 1. Repositories

- Lowercase kebab-case, named for the **domain**, not the technology: `greenhouse`, `engineering-standards`, `ha-config`. Not `esp32-stuff`.
- Folders inside a repo follow the same style. Devices are `<board>-<function>`, for example `xiao-c5-temp-sensor` ([Project Organization](project-organization.md) section 3).

### 2. Branches

`<type>/<short-topic>`, lowercase kebab-case.

| Type | Use |
|---|---|
| `feat/` | New capability: `feat/ds18b20-temp-sensor` |
| `fix/` | Bug fix: `fix/zigbee-rejoin-after-leave` |
| `docs/` | Documentation only: `docs/naming-conventions` |
| `chore/` | Maintenance, dependencies, tooling: `chore/bump-esp-zigbee-lib-2-1-1` |

AI-agent branches may use the agent's own prefix (for example `claude/...`).

### 3. Commits: Conventional Commits

```
<type>(<optional scope>): <imperative summary, 72 characters or less>
```

- Types: `feat`, `fix`, `docs`, `chore`, `refactor`, `test`, `build`, `ci`.
- Scope is the device or area: `feat(temp-sensor): report battery voltage`.
- A breaking change adds `!`: `feat(temp-sensor)!: move to endpoint 10`.
- Body: why the change was made. See [Version Control Practices](version-control-practices.md) section 5.

### 4. Versions and tags: SemVer

- Firmware and releasable software use `MAJOR.MINOR.PATCH`. MAJOR: breaks pairing, wiring or config (for example a Zigbee descriptor change). MINOR: new feature. PATCH: fix.
- `0.x` versions are pre-release; `1.0.0` is the first version that passes all checkpoints on the bench.
- Git tags: `<project>-v<version>`, for example `temp-sensor-v1.0.0`. Use the device's short name, unique within the repo.

### 5. Home Assistant entities

`<domain>.<area>_<device>_<measurement>`, lowercase snake_case.

| Example | Area | Device | Measurement |
|---|---|---|---|
| `sensor.greenhouse_ds18b20_temperature` | greenhouse | ds18b20 | temperature |
| `sensor.greenhouse_ds18b20_battery` | greenhouse | ds18b20 | battery |
| `switch.greenhouse_fan_power` | greenhouse | fan | power |

- When an area has two of the same device, add a location: `sensor.greenhouse_bench_ds18b20_temperature`.
- Rename the entity in Home Assistant right after pairing, before using it in automations.

### 6. Hostnames

`<role>-<location>`, lowercase kebab-case, letters, digits and hyphens only: `ha-greenhouse`, `nas-shop`, `ai-lab`.

- Never put a person's name, an IP address or a secret in a hostname.
