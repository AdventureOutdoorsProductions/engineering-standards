# Configuration and Paths

| | |
|---|---|
| Status | Draft v0.2 |
| Last reviewed | 2026-12-05 |
| Applies to | Every repository in the AdventureOutdoorsProductions GitHub org |

## Purpose

A fresh clone must work on any machine after a short, documented local setup. Nothing committed may depend on one person's computer.

## Rules

### 1. Never commit machine-specific values

- No drive letters (`D:\...`), user profile paths (`C:\Users\<name>\...`, `/home/<name>/...`), COM ports (`COM5`, `/dev/ttyACM0`) or host names of one machine in committed files.
- Committed files use repo-relative paths:
  - VS Code: `${workspaceFolder}`
  - PowerShell: `$PSScriptRoot`
  - Scripts and docs: paths relative to the repo root

### 2. Committed template, gitignored local override

- For every set of local settings, commit a **template** that lists every setting, with a comment saying what it is, when to change it, and an example value.
- Each user copies the template to a **local file**, which is gitignored, and edits it.

| Template (committed) | Local copy (gitignored) |
|---|---|
| `.env.example` | `.env` |
| `config.example.psd1` | `config.local.psd1` |

Example `.env.example` entry:

```
# Serial port the board is attached to. Change when you plug into a different USB port.
# Example: COM5 (Windows) or /dev/ttyACM0 (Linux)
ESPPORT=
```

### 3. Use each tool's own mechanism

| Tool | Where settings go |
|---|---|
| ESP-IDF | `IDF_PATH` and `IDF_TOOLS_PATH` come from the installer's environment, never from the repo. Project options go in `sdkconfig.defaults` and `Kconfig.projbuild`. Serial port comes from the `ESPPORT` environment variable or `idf.py -p <PORT>`. |
| VS Code | Workspace settings (`.vscode/settings.json`, committed) hold only portable settings such as `idf.customExtraVars` for `IDF_TARGET`. Machine-specific ones (ESP-IDF install path `idf.currentSetup`, serial port `idf.port`) go in **user** settings, put there by hand. Never commit `idf.port`, not even `"detect"`: a workspace value overrides the user setting. Do not rely on `idf.saveScope`: with ESP-IDF v6.1.1 the extension still rewrote the project's `.vscode/settings.json` (adding `idf.currentSetup` and `"idf.port": "COM6"`) when **ESP-IDF: Select Current ESP-IDF Version** ran or a status-bar item (port, version) was clicked, with `"idf.saveScope": 1` set. Don't use the extension's status-bar pickers; build, flash and monitor with `idf.py` in the ESP-IDF terminal, and run `git status` after any extension change ([LL-0001](lessons-learned.md#ll-0001-idfsavescope-does-not-keep-idfcurrentsetup-out-of-the-repo)). If it appears there, move the line to user settings and `git restore` the project file. |
| PowerShell | `param()` with defaults read from environment variables or `config.local.psd1`. Build paths from `$PSScriptRoot`. Check every path with `Test-Path` before use. |

### 4. Secrets follow the same pattern

Wi-Fi credentials, Home Assistant tokens, API keys and Zigbee network keys go only in the gitignored local file. The template lists the setting with an empty value. See [Version Control Practices](version-control-practices.md) section 4 for what to do if one is committed.

### 5. Document every setting; fail fast

- Every repo README has a **Local setup** section that lists every setting, which template it lives in, and the copy step.
- Scripts check required settings at the start and stop with a clear message naming the missing setting and the file to set it in. Example (PowerShell):

  ```powershell
  if (-not $env:ESPPORT) { throw "ESPPORT is not set. Copy .env.example to .env and set ESPPORT." }
  ```

### 6. `.gitignore` covers local files

- Ignore every local override: `.env`, `config.local.psd1`, `*.local.*`, and similar.
- Never ignore the templates (`.env.example`, `config.example.psd1`).

### 7. Guard committed VS Code settings

Every repo that commits `.vscode/` settings runs a guard that fails on `idf.currentSetup`, `idf.port`, drive-letter paths (`D:\`, `C:/`) and COM ports in tracked `.vscode/*.json` and `*.code-workspace` files (templates named `*.example.*` are skipped):

- **CI (required):** a workflow with no path filter, so it always reports and can be a required check.
- **Pre-commit hook (optional):** `.githooks/pre-commit`, turned on once per clone with `git config core.hooksPath .githooks`. It checks the staged copy, so the bad line never reaches a commit.

Both call one PowerShell script, so the rules live in one place. Reference implementation: `tools/Test-CommittedSettings.ps1`, `.githooks/pre-commit` and `.github/workflows/settings-guard.yml` in the greenhouse repo.

## Checklist

- [ ] `git grep -nE '[A-Za-z]:\\|C:/Users|/home/|COM[0-9]'` finds nothing machine-specific
- [ ] Every local setting is in a template with a comment and example
- [ ] Local files are gitignored; templates are committed
- [ ] README has a Local setup section
- [ ] `idf.currentSetup` and `idf.port` are only in VS Code user settings; the settings guard passes in CI
- [ ] Scripts fail fast on missing settings
