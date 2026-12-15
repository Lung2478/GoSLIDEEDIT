# GoSLIDEEDIT — Offline Single-File Presentation Editor with Built-In CLI and MCP

> **Language & Guides**: [繁體中文版](./README.zh-TW.md) | [Quick Start Guide](./QUICK_START.en.md) | [AI Interface Specification](./interfaces/AI_INTERFACE.md) | [Apache License 2.0](./LICENSE)

**GoSLIDEEDIT** (`v2.1.0`) is a single-file Windows presentation editor from the **GoXEDIT** offline toolkit. Run it without Microsoft Office, Python, macros, or an internet connection. The same executable includes a desktop editor, a headless command-line interface (CLI), and a built-in Model Context Protocol (MCP) server for AI agents.

Every presentation follows the compatibility intersection of **Microsoft PowerPoint** and **Google Slides** by default. You can also opt into structural-only checking (`--profile mainstream`) when needed.

---

## Download and Verify (Windows 10 / 11)

1. Download **`GoSLIDEEDIT.exe`** from the [latest GitHub Release](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest) and double-click to run. No installation is required.
2. Each release bundle also includes:
   * `QuickStart_GoSLIDEEDIT.pptx` (11-slide interactive practice deck)
   * `QUICK_START.en.md` and `QUICK_START.zh-TW.md`
   * `LICENSE`, `NOTICE`, `THIRD_PARTY_NOTICES.txt`, and `SHA256SUMS.txt`
   * `interfaces/` (AI specifications, agent skill, MCP config, and batch scripts)
3. Verify the executable checksum in PowerShell before running it:

```powershell
Get-FileHash .\GoSLIDEEDIT.exe -Algorithm SHA256
```

Compare the output against `SHA256SUMS.txt` from the same release.

---

## Key Capabilities

### 1. Keep Layouts Consistent Across PowerPoint and Google Slides
* **15 safe fonts with separate CJK and Latin binding**: Pick from 12 Western fonts and 3 Traditional Chinese fonts. GoSLIDEEDIT writes `<a:latin>`, `<a:ea>`, and `<a:cs>` tags together so line breaks stay fixed on other PCs and in Google Slides.
* **4 safe transitions and 8 basic animations**: When you open an external `.pptx` file with single-vendor effects, GoSLIDEEDIT downgrades them safely and lists every change in the compatibility panel.
* **2x visual snapshots and Remake Assistant**: External SmartArt, native Excel charts, and complex groups are kept as clean 2x PNG snapshots so nothing disappears. Select any snapshot to extract its text or rebuild it into editable elements.

### 2. Build Native Vector Charts and Timelines
* **11 business chart types**: Create vertical bar, horizontal bar, stacked bar, stacked horizontal bar, 100% stacked bar, line, area, pie, donut, scatter, and dual-axis combo charts.
* **3-layout timeline and Gantt generator**: Switch one dataset between a swimlane Gantt chart, a milestone timeline, and a chevron roadmap, with bidirectional Markdown, CSV, and Mermaid `gantt` support.
* **Zero-drift vector groups**: Charts and timelines compile to native OpenXML group shapes (`<p:grpSp>`) with embedded data, so they look identical across platforms and remain editable.

### 3. Edit and Deliver Presentations Offline
* Draw freeform polygons (`<a:custGeom>`) and attach straight or curved connectors to 8 magnetic anchors on any shape.
* Import corporate Slide Masters from existing `.pptx` templates, switch among 6 theme palettes, and run deck-wide Find and Replace (`Ctrl+F` / `Ctrl+H`).
* Open multiple `.pptx` files as tabs inside one window, secured by a 32-byte random `authToken` on local loopback IPC.
* Add text or image watermarks and export multi-page PDF files (`Ctrl+P`) without modifying the source `.pptx` file.

### 4. Automate Presentations Safely with Built-In CLI and MCP
* **Zero-Python MCP server (`GoSLIDEEDIT.exe mcp`)**: Connect Antigravity, Claude Desktop, or Cursor directly to 6 built-in tools (`goslideedit_info`, `goslideedit_audit`, `goslideedit_check`, `goslideedit_convert`, `goslideedit_batch`, `goslideedit_bind_slots`).
* **In-place template slot binding (`bind-slots`)**: Update named shapes (`goxedit:text=`, `goxedit:table=`, `goxedit:chart=`, `goxedit:timeline=`) directly inside corporate `.pptx` templates while keeping Slide Masters and untouched slides intact.
* **Built-in safety guardrails**: GoSLIDEEDIT refuses to overwrite source files (`NON_OVERWRITE_VIOLATION`), checks `expected_sha256` before updating existing outputs (`CONFLICT`), detects open Office lock files (`FILE_LOCKED`), and writes atomically through unique temporary files.

---

## AI Automation Entry Points (`interfaces/`)

* **CLI and MCP Reference**: [`interfaces/AI_INTERFACE.md`](./interfaces/AI_INTERFACE.md)
* **AI Agent Skill**: [`interfaces/skills/goslideedit-operator/SKILL.md`](./interfaces/skills/goslideedit-operator/SKILL.md)
* **MCP Configuration Example**: [`interfaces/mcp/mcp_config_example.json`](./interfaces/mcp/mcp_config_example.json)
* **Safe Batch Rebuild Scripts**: [`interfaces/examples/batch_rebuild.ps1`](./interfaces/examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./interfaces/examples/batch_rebuild.py)

Run these commands in PowerShell to inspect, update, and verify a deck:

```powershell
# 1. Query version, contract version, 15 safe fonts, and 11 chart types
Start-Process -FilePath .\GoSLIDEEDIT.exe -ArgumentList 'info','--json','--report','.\info.json' -Wait -PassThru
Get-Content -Encoding UTF8 .\info.json

# 2. Audit compatibility and list named slots (slots[])
.\GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json | Out-Null

# 3. Fill named slots in-place without rebuilding corporate Slide Masters
.\GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind.json | Out-Null

# 4. Verify the output file (default: strict-intersection; optional: --profile mainstream)
.\GoSLIDEEDIT.exe check .\runs\Weekly_W50.pptx --json --report .\check.json | Out-Null
```

---

## License, Repository Scope, and Disclaimer

Distributed executables (`GoSLIDEEDIT.exe`), documentation, and `interfaces/` are licensed under the **[Apache License 2.0](./LICENSE)**. Individuals and organizations may use, distribute, and integrate them free of charge. See [`NOTICE`](./NOTICE) for copyright and trademark attribution, and [`THIRD_PARTY_NOTICES.txt`](./THIRD_PARTY_NOTICES.txt) for bundled third-party components.

* **Zero-source release repository**: This public repository hosts version metadata, user guides, legal notices, `interfaces/`, and [GitHub Releases](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest) downloads. Application source code is maintained privately.
* **Provided "AS IS"**: Under Apache License 2.0, GoSLIDEEDIT is provided without warranties of any kind. Back up important presentations before running automated conversions or slot updates.
* **Trademarks**: `Microsoft PowerPoint` and `Microsoft Office` are trademarks of Microsoft Corporation. `Google Slides` and `Google Workspace` are trademarks of Google LLC. GoXEDIT is not affiliated with or endorsed by either company.
