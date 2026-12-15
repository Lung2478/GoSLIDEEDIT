---
name: goslideedit-operator
description: Operate GoSLIDEEDIT.exe (v2.1.0, contract v1.5) via its built-in 6-tool MCP server (GoSLIDEEDIT.exe mcp) or Headless CLI to audit decks and named slots, run compatibility checks, bind template slots in-place without rebuilding Slide Masters, apply safe fonts, and batch-rebuild .pptx folders without overwriting source or modified target files.
---

# GoSLIDEEDIT AI Operator Skill

Use this skill whenever the user asks you to audit `.pptx` decks, check PowerPoint and Google Slides compatibility, fill named slots in a corporate `.pptx` template (`bind-slots`), apply Slide Masters or 15 safe CJK/Latin fonts, export outlines, or batch-rebuild presentation folders with **GoSLIDEEDIT.exe**.

## 1. Execution Channel Priority

1. **Built-in MCP (Preferred when configured)**: Call the 6 native tools directly (`goslideedit_info`, `goslideedit_audit`, `goslideedit_check`, `goslideedit_convert`, `goslideedit_batch`, `goslideedit_bind_slots`).
   - Zero Python required: register `GoSLIDEEDIT.exe` with `"args": ["mcp"]` (see `interfaces/mcp/mcp_config_example.json`).
   - MCP caps list outputs (`items[]`, `slots[]`) at 20 items (`truncated: true`, `totalCount`); use CLI `--report <path.json>` if full listings are needed.
2. **Headless CLI Fallback (Shell)**: Invoke `GoSLIDEEDIT.exe` with top-level subcommands (`info`, `audit`, `check`, `convert`, `batch`, `bind-slots`) and `--json --report <report.json>`.

## 2. Mandatory Safety Guardrails (NEVER VIOLATE)

1. **Never overwrite source files**: `convert` and `bind-slots` require a distinct output path (same-folder different filename is allowed); `batch` requires an output directory strictly outside `input_dir`. Violations return exit code `2` (`NON_OVERWRITE_VIOLATION`).
2. **Protect human-edited targets (`expected_sha256`)**: When writing to an already-existing single-file target, pass the matching `expected_sha256` from a prior read/write. Missing or mismatched hashes return exit code `2` (`CONFLICT`, with `actualSha256`). If a human edited the file, re-use the updated file as the new template and write to a new revision filename (e.g. `_r02.pptx`).
3. **Handle locked files cleanly**: `~$*` lock files or OS locks return exit code `2` (`FILE_LOCKED`, `retryable: true`). Ask the user to close the file and retry.
4. **Enforce 15 safe fonts**: Only pass fonts listed by `goslideedit_info` to `--cjk-font` / `--latin-font`; invalid fonts return exit code `2` (`INVALID_FONT`).
5. **Check exit codes**:
   - `0`: Success (`status == "ok"`).
   - `1`: `check` found issues under the selected `profile`, or partial batch failure.
   - `2`: Invalid input, `INVALID_FONT`, `NON_OVERWRITE_VIOLATION`, `CONFLICT`, `FILE_LOCKED`, `SLOT_NOT_FOUND`, `TABLE_COLUMN_MISMATCH`, `INVALID_ASSET_PATH`, `ASSET_HASH_MISMATCH`, or `PAYLOAD_TOO_LARGE`.

## 3. Standard Workflows

### Workflow A: In-Place Template Slot Binding (`audit` -> `bind-slots` -> `check`)
1. **Discover named slots**: Call `goslideedit_audit(input_path="<template.pptx>")` and inspect `items[0].slots[]` (shape names matching `goxedit:text=<id>`, `goxedit:table=<id>`, `goxedit:chart=<id>`, or `goxedit:timeline=<id>`).
2. **Bind slots in-place** (preserves corporate Slide Masters and untouched slides):
   - MCP: call `goslideedit_bind_slots(input_path="<template.pptx>", output_path="<runs/out.pptx>", bindings=[...])`.
   - Each binding specifies `slotId`, `kind` (`text` | `table` | `chart` | `timeline`), and payload (`text`, `transferFile` for `table-v1`/`chart-v1`/timeline JSON, `pngPath` for 300 DPI PNG replacement, or inline `table`/`chart`/`timeline` objects).
   - Optional dry-run preview: pass `dry_run=true`.
   - Default `on_missing_slot="fail"` aborts cleanly with `SLOT_NOT_FOUND` if any slot is missing.
3. **Verify output**: Call `goslideedit_check(input_path="<runs/out.pptx>")` (default `strict-intersection`, or `profile="mainstream"` for structural/bounds errors only).

### Workflow B: Folder Normalization & Outline Export (`info` -> `audit` -> `batch`/`convert` -> `check`)
1. Verify executable capabilities via `goslideedit_info()` (version `2.1.0`, `contractVersion: "1.5"`, 11 `chartTypes`).
2. Audit folder via `goslideedit_audit(input_path="<source_dir>", recursive=true)`.
3. Rebuild into a separate folder via `goslideedit_batch(input_dir="<source_dir>", output="<separate_out>", cjk_font="Microsoft JhengHei", latin_font="Calibri")`, or normalize/export a single file via `goslideedit_convert`.
4. Verify compatibility via `goslideedit_check(input_path="<separate_out>")`.

### Windows PowerShell Note
Always wait synchronously (`Start-Process -Wait -PassThru` or pipe to `| Out-Null`) and read `--report <path.json>` with `Get-Content -Encoding UTF8`.

## 4. Reference & License
- Full CLI / MCP schemas and exit codes: `interfaces/AI_INTERFACE.md` (English) or `interfaces/AI_INTERFACE.zh-TW.md` (Traditional Chinese).
- Licensed under **Apache License 2.0** (`LICENSE`, `NOTICE`).
