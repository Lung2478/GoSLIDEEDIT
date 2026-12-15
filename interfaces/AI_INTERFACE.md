# GoSLIDEEDIT AI Interface Specification (Built-In MCP and Headless CLI)

> **Language**: [繁體中文版](./AI_INTERFACE.zh-TW.md)  
> **Version**: `GoSLIDEEDIT v2.1.0` (`contractVersion: "1.5"`, `supportedTransferVersions: ["1.0", "1.1"]`)  
> **License**: [Apache License 2.0](../LICENSE) (`NOTICE`: `GoXEDIT Project (Lung2478)`)

---

## 1. Three Execution Modes and Mandatory Safety Guardrails

A single `GoSLIDEEDIT.exe` executable runs 100% offline with no Office or Python installation and exposes three modes:

1. **Desktop GUI**: Double-click `GoSLIDEEDIT.exe` or pass `.pptx` paths (`GoSLIDEEDIT.exe deck.pptx`). Local single-instance loopback communication uses a 32-byte random `authToken`.
2. **Built-In `stdio` MCP Server (Recommended for AI Clients)**: Run `GoSLIDEEDIT.exe mcp` (JSON-RPC 2.0, Protocol `2024-11-05`). All 6 tools execute in-process with zero subprocess cold-start overhead. List fields (`items[]`, `slots[]`) are capped at **20 items** by default (`truncated: true`, `totalCount`, `returnedCount`).
3. **Headless CLI**: Pass top-level subcommands (`info`, `audit`, `check`, `convert`, `batch`, `bind-slots`, `--version`, `--help`) for silent execution and UTF-8 JSON output.

### Mandatory Safety Guardrails
* **Never overwrite source files**: `convert` and `bind-slots` reject writing to the input file (writing to a different filename in the same folder is allowed). `batch` rejects writing to or inside `input_dir`. Violations return exit code `2` and `code: "NON_OVERWRITE_VIOLATION"`.
* **Protect existing single-file targets (`expected_sha256`)**: When updating an already-existing output file, pass the matching `expected_sha256` from a prior read or write. GoSLIDEEDIT checks the hash before processing and again right before `os.replace()`. Missing or mismatched hashes return exit code `2`, `code: "CONFLICT"`, and `actualSha256`.
* **Detect locked files (`FILE_LOCKED`)**: Checks for `~$*` Office lock files and catches `PermissionError`, returning exit code `2`, `code: "FILE_LOCKED"`, and `retryable: true`.
* **Atomic unique temporary writes**: All output files and `--report` JSON files write to `<target>.<pid>.<6-hex>.goslideedit.tmp` and replace the target via `os.replace()`.
* **Enforce 15 safe fonts**: `--cjk-font` (alias `--ea-font`) and `--latin-font` accept only the 15 whitelisted fonts (`Microsoft JhengHei`, `PMingLiU`, `DFKai-SB`, `Arial`, `Arial Black`, `Calibri`, `Verdana`, `Tahoma`, `Trebuchet MS`, `Impact`, `Times New Roman`, `Georgia`, `Cambria`, `Garamond`, `Courier New`). Invalid names return exit code `2` and `code: "INVALID_FONT"`.

---

## 2. Exit Code Contract

| Exit Code | Meaning | Recommended AI Action |
| :---: | :--- | :--- |
| `0` | Completed cleanly (`status: "ok"`) | Read `summary`, `fileSha256`, and report results to the user. |
| `1` | `check` found issues under the active `profile`, or `batch` hit partial errors (`partial_error`) | Inspect `items[]` for `issues` or `error`. If MCP truncated the list, re-run via CLI with `--report`. |
| `2` | Invalid arguments or guardrail block (`INVALID_FONT`, `NON_OVERWRITE_VIOLATION`, `CONFLICT`, `FILE_LOCKED`, `SLOT_NOT_FOUND`, `TABLE_COLUMN_MISMATCH`, `INVALID_ASSET_PATH`, `ASSET_HASH_MISMATCH`, `PAYLOAD_TOO_LARGE`) | Inspect `code` and `message`: for `FILE_LOCKED`, ask the user to close the file and retry; for `CONFLICT`, use the updated file as the new template and write to a new revision filename. |

---

## 3. Built-In MCP Server (`GoSLIDEEDIT.exe mcp`)

Register the executable directly with [`interfaces/mcp/mcp_config_example.json`](./mcp/mcp_config_example.json). No Python runtime or wrapper script is required:

```json
{
  "mcpServers": {
    "goslideedit": {
      "command": "C:\\path\\to\\GoSLIDEEDIT.exe",
      "args": ["mcp"]
    }
  }
}
```

### CLI and MCP Command Matrix

| Built-In MCP Tool | CLI Subcommand | Key Arguments | Purpose |
| :--- | :--- | :--- | :--- |
| `goslideedit_info` | `info` | `--run-id`, `--json`, `--report` | Query version (`2.1.0`), `contractVersion` (`1.5`), Apache-2.0 license, 15 safe fonts, and 11 chart types |
| `goslideedit_audit` | `audit <path>` | `--no-recursive`, `--profile`, `--max-items`, `--run-id`, `--report` | Read-only audit: slides, element counts, `fileSha256`, named `slots[]`, and compatibility notices |
| `goslideedit_check` | `check <path>` | `--no-recursive`, `--profile strict-intersection\|mainstream`, `--max-items`, `--run-id`, `--report` | Read-only compatibility gate (`0` clean / `1` issues) |
| `goslideedit_convert` | `convert <file> --output <dest>` | `--format`, `--apply-master`, `--cjk-font`, `--latin-font`, `--expected-sha256`, `--dry-run`, `--run-id` | Normalize one `.pptx` or export a `txt`/`json` outline to a distinct path |
| `goslideedit_batch` | `batch <dir> --output <dir>` | `--format`, `--no-recursive`, `--apply-master`, `--cjk-font`, `--latin-font`, `--dry-run`, `--run-id` | Recursively rebuild a folder of `.pptx` files or export outlines to a separate directory |
| `goslideedit_bind_slots` | `bind-slots <tpl> --output <dest> --slots-json <file>` | `bindings[]`, `--expected-sha256`, `--on-missing-slot fail\|warn`, `--dry-run`, `--run-id` | Patch named slots (`<p:cNvPr name="goxedit:(text\|table\|chart\|timeline)=<id>"/>`) in-place while keeping corporate Slide Masters intact |

---

## 4. Headless CLI Examples (PowerShell)

> **Windows PowerShell tip**: Because `GoSLIDEEDIT.exe` uses the Windows GUI subsystem (no flashing console window), wait for exit with `Start-Process -Wait -PassThru` or `| Out-Null`, write output via `--report <path.json>`, and read it with `Get-Content -Encoding UTF8`.

```powershell
# 1. info: query version, contract version, 15 safe fonts, and 11 chart types
GoSLIDEEDIT.exe info --json --report .\info.json

# 2. audit: inspect .pptx structure, fileSha256, and goxedit:* named slots
GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json

# 3. check: validate compatibility (default: strict-intersection; optional: --profile mainstream)
GoSLIDEEDIT.exe check .\legacy_decks --profile mainstream --json --report .\check.json

# 4. convert: normalize a single deck (pass --expected-sha256 if updating an existing output)
GoSLIDEEDIT.exe convert .\legacy.pptx --output .\clean.pptx --cjk-font "Microsoft JhengHei" --latin-font "Calibri" --json --report .\convert.json

# 5. batch: recursively rebuild a folder into a separate output directory
GoSLIDEEDIT.exe batch .\legacy_decks --output .\rebuilt_decks --json --report .\batch_result.json

# 6. bind-slots: patch text, v1.1 table, PNG/vector chart, or timeline slots in-place
GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind_result.json
```

---

## 5. Related Files

* **AI Agent Skill**: [`interfaces/skills/goslideedit-operator/SKILL.md`](./skills/goslideedit-operator/SKILL.md)
* **Safe Batch Examples**: [`interfaces/examples/batch_rebuild.ps1`](./examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./examples/batch_rebuild.py)
