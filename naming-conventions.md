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

### 7. Physical parts and assemblies (PROPOSED, not yet approved)

> **Status: proposed 2026-12-14, awaiting Chris's review.** Not a rule until this PR is merged. Until then, follow the project's existing marks.

**Name an assembly after the part you will see every day once it is installed**, and write that name on every piece of the assembly.

- The everyday-visible part is the one that stays in sight after the build: for example, the riser that comes out of the ground, not the header buried under it.
- Each piece keeps its own **part mark** (for example `CB4-HN`) for cut lists and hole tables. Its tape or label also carries the **assembly name** (for example `CB4I`). Then the halves match by name, with no lookup table.
- Diagrams, cut lists and build cards show the assembly name first: "CB4I assembly: header CB4-HN + riser CB4I".
- Why (Chris, 2026-12-14): "i would have just used the pipes name that comes out of the ground that I will see every day in the greenhouse and used the same name on both halves. then you jist match up the names, easy". The CB1 header and riser marks (`CB4-HN` + `CB4I`) only made sense with a pairing table.

Example (greenhouse CB1). Chris: "to me the real names of those 4 finished headers are: CB4R CB4I CB2R CB2I". The header part marks are only part names inside them:

| Finished part (assembly) | Pieces inside it | Where it shows |
|---|---|---|
| CB4I | header CB4-HN + riser CB4I | CB4 intake riser, NW corner |
| CB4R | header CB4-HS + riser CB4R | CB4 return riser, SE corner |
| CB2I | header CB2-HN + riser CB2I | CB2 intake riser, NE corner |
| CB2R | header CB2-HS + riser CB2R | CB2 return riser, SW corner |
