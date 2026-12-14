# GoSLIDEEDIT Official AI Interface Specification (Built-in MCP + Headless CLI)

> **Language / 語言導覽**：[繁體中文規格](#繁體中文規格) | [English Specification](#english-specification)  
> **Version**: `GoSLIDEEDIT v2.1.0` (`contractVersion: "1.5"`, `supportedTransferVersions: ["1.0", "1.1"]`)  
> **License**: Licensed under the [Apache License 2.0](../LICENSE) (`NOTICE`: `GoXEDIT Project (Lung2478)`).

---

## 繁體中文規格

### 1. 單一執行檔三模態與安全鐵律

同一支 `GoSLIDEEDIT.exe`（`v2.1.0`）免安裝、不需要系統 Python、100% 離線運作，鎖定 **Microsoft PowerPoint 與 Google Slides 雙平台交集相容規範**（並支援選用 `--profile mainstream` 結構檢查），提供三種執行模式：

1. **桌面 GUI 模式**：雙擊啟動或傳入 `.pptx` 檔案路徑（`GoSLIDEEDIT.exe deck.pptx`），本機單視窗通訊已啟用 32 位元組隨機 `authToken` 認證。
2. **內建 `stdio` MCP Server 模式（推薦給 AI 客戶端）**：直接執行 `GoSLIDEEDIT.exe mcp`，於行程內（In-Process）以 JSON-RPC 2.0 回應 **6 個工具**，零子行程冷啟動延遲；清單回傳預設上限 **20 筆**（超過附 `truncated: true`、`totalCount`、`returnedCount`）。
3. **無頭命令列模式（Headless CLI）**：直接傳入頂層子指令（`info` / `audit` / `check` / `convert` / `batch` / `bind-slots` 或 `--version` / `--help`），零視窗靜默執行並輸出標準 UTF-8 JSON。

**內建強制安全防呆（對齊 GoXEDIT 契約 v1.5）**：
* **來源檔防覆寫（Non-Overwrite Guardrail）**：單檔指令（`convert`、`bind-slots`）禁止輸出路徑等於來源檔（允許同資料夾不同檔名，如 `Weekly_r02.pptx`）；`batch` 禁止輸出目錄等於或位於來源目錄內；違規立即回傳退出碼 `2` 與 `code: "NON_OVERWRITE_VIOLATION"`。
* **目標檔指紋鎖（`expected_sha256`）**：單檔寫入時若目標檔已存在，呼叫端必須附上相符的 `expected_sha256`（寫前驗證且 `os.replace()` 前複核一次）；未附或不符一律拒絕並回傳退出碼 `2`、`code: "CONFLICT"` 與磁碟現有 `actualSha256`。
* **檔鎖偵測（`FILE_LOCKED`）**：讀寫前檢查同目錄 `~$` 鎖定檔並捕捉 `PermissionError`，觸發時回傳退出碼 `2`、`code: "FILE_LOCKED"`、`retryable: true`。
* **唯一暫存檔原子寫入**：所有輸出檔與 `--report` JSON 先寫入 `<target>.<pid>.<6碼隨機hex>.goslideedit.tmp`，再以 `os.replace()` 原子替換。
* **15 款安全字型白名單**：`--cjk-font`（別名 `--ea-font`）與 `--latin-font` 必須屬於 15 款安全字型（中文：`Microsoft JhengHei`、`PMingLiU`、`DFKai-SB`；西文：`Arial`、`Arial Black`、`Calibri`、`Verdana`、`Tahoma`、`Trebuchet MS`、`Impact`、`Times New Roman`、`Georgia`、`Cambria`、`Garamond`、`Courier New`），否則回傳退出碼 `2`（`code: "INVALID_FONT"`）。

### 2. 退出碼契約 (Exit Code Contract)

| 退出碼 | 語意說明 | AI 建議動作 |
| :---: | :--- | :--- |
| `0` | 全部成功完成（`status: "ok"`） | 讀取 JSON `summary`、`fileSha256` 與結果摘要向使用者回報。 |
| `1` | `check` 檢出符合當前 `profile` 的問題，或批次部分檔案失敗（`partial_error`） | 檢視 `items[]` 中之 `issues` 或 `error` 欄位；若清單被截斷可改用 CLI `--report`。 |
| `2` | 參數錯誤、`INVALID_FONT`、`NON_OVERWRITE_VIOLATION`、`CONFLICT`、`FILE_LOCKED`、`SLOT_NOT_FOUND`、`TABLE_COLUMN_MISMATCH`、`INVALID_ASSET_PATH`、`ASSET_HASH_MISMATCH`、`PAYLOAD_TOO_LARGE` | 依 `code` 與 `message` 調整參數（例如 `FILE_LOCKED` 提示使用者關檔重試；`CONFLICT` 改以新版為基底另存）。 |

### 3. 內建零依賴 MCP Server（`GoSLIDEEDIT.exe mcp`）

無須安裝 Python 或額外腳本，貼上 [`interfaces/mcp/mcp_config_example.json`](./mcp/mcp_config_example.json) 即可掛載：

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

| MCP 工具名稱 | 對應 CLI 子指令 | 關鍵參數 | 功能摘要 |
| :--- | :--- | :--- | :--- |
| `goslideedit_info` | `info` | `run_id?` | 查詢版本（`2.1.0`）、`contractVersion`（`1.5`）、Apache-2.0、15 款安全字型與 11 類向量圖表 |
| `goslideedit_audit` | `audit` | `input_path`, `recursive?`, `profile?`, `run_id?` | 唯讀盤點頁數、元件統計、`fileSha256`、命名槽位 `slots[]` 與相容通知（MCP 上限 20 筆） |
| `goslideedit_check` | `check` | `input_path`, `recursive?`, `profile?`, `run_id?` | 唯讀驗證相容性（預設 `strict-intersection`；選用 `mainstream` 只抓結構錯誤與溢框） |
| `goslideedit_convert` | `convert` | `input_file`, `output`, `format?`, `apply_master?`, `cjk_font?`, `latin_font?`, `expected_sha256?`, `dry_run?`, `run_id?` | 單檔正規化或匯出 `txt`/`json` 大綱至獨立 `output`（已存在目標檔必驗 `expected_sha256`） |
| `goslideedit_batch` | `batch` | `input_dir`, `output`, `format?`, `recursive?`, `apply_master?`, `cjk_font?`, `latin_font?`, `dry_run?`, `run_id?` | 資料夾遞迴安全重製 `.pptx` 或整批匯出大綱至獨立 `output` 目錄 |
| `goslideedit_bind_slots` | `bind-slots` | `input_path`, `output_path`, `bindings[]`, `expected_sha256?`, `on_missing_slot?`, `dry_run?`, `run_id?` | 原地局部 XML 修補命名槽位（`<p:cNvPr name="goxedit:(text\|table\|chart)=<id>"/>`），保留企業母片與未改動投影片 |

### 4. Headless CLI 六大子指令範例

> **Windows PowerShell 擷取提醒**：因 `GoSLIDEEDIT.exe` 採無黑框視窗子系統封裝，互動式 PowerShell 請搭配 `Start-Process -Wait -PassThru` 或管線 `| Out-Null` 等待結束，並加上 `--report <path.json>` 後以 `Get-Content -Encoding UTF8` 讀取。

```powershell
# 1. info — 查詢版本、契約版號、15 款安全字型與 11 類圖表
GoSLIDEEDIT.exe info --json --report .\info.json

# 2. audit — 唯讀盤點 .pptx 結構、fileSha256 與 goxedit:* 命名槽位清單
GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json

# 3. check — 唯讀檢查（預設 strict-intersection；可加 --profile mainstream 只查結構錯誤）
GoSLIDEEDIT.exe check .\legacy_decks --profile mainstream --json --report .\check.json

# 4. convert — 單檔安全正規化（目標檔若已存在須附 --expected-sha256）
GoSLIDEEDIT.exe convert .\legacy.pptx --output .\clean.pptx --cjk-font "Microsoft JhengHei" --latin-font "Calibri" --json --report .\convert.json

# 5. batch — 資料夾遞迴批次安全重製至獨立輸出目錄
GoSLIDEEDIT.exe batch .\legacy_decks --output .\rebuilt_decks --json --report .\batch_result.json

# 6. bind-slots — 原地填入文字、v1.1 表格與 300 DPI PNG / 11 類向量圖表槽位（保留企業母片）
GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind_result.json
```

---

## English Specification

### 1. Three-Mode Single Executable & Safety Guardrails
`GoSLIDEEDIT.exe` (`v2.1.0`, `contractVersion: "1.5"`) runs 100% offline with zero Office or Python installation:
* **Desktop GUI**: Double-click or pass `.pptx` paths (`GoSLIDEEDIT.exe deck.pptx`), secured with a 32-byte random `authToken` for single-instance loopback IPC.
* **Built-in `stdio` MCP Server**: Run `GoSLIDEEDIT.exe mcp` (JSON-RPC 2.0, Protocol `2024-11-05`) — executes all **6 tools** in-process with zero cold-start subprocess overhead and a 20-item list cap. See [`interfaces/mcp/mcp_config_example.json`](./mcp/mcp_config_example.json).
* **Headless CLI**: Top-level subcommands (`info`, `audit`, `check`, `convert`, `batch`, `bind-slots`) returning structured UTF-8 JSON.

**Mandatory Safety Guardrails**:
* **Source Non-Overwrite**: `convert` and `bind-slots` forbid writing onto the input file (same-folder different filename is allowed); `batch` forbids writing onto or inside `input_dir` (exit code `2`, `NON_OVERWRITE_VIOLATION`).
* **Optimistic Target Lock (`expected_sha256`)**: Updating an existing single-file target requires a matching `expected_sha256` checked before processing and right before `os.replace()`; mismatches return exit code `2`, `CONFLICT`, and `actualSha256`.
* **File Lock Detection**: Detects `~$*` lock files and `PermissionError` -> exit code `2`, `FILE_LOCKED`, `retryable: true`.
* **Atomic Unique Temp Writes**: Writes to `<target>.<pid>.<6-hex>.goslideedit.tmp` then `os.replace()`.
* **Standard Exit Codes**: `0` = ok; `1` = `check` issues found or partial batch error; `2` = invalid arguments, `INVALID_FONT`, `NON_OVERWRITE_VIOLATION`, `CONFLICT`, `FILE_LOCKED`, `SLOT_NOT_FOUND`, `TABLE_COLUMN_MISMATCH`, `INVALID_ASSET_PATH`, `ASSET_HASH_MISMATCH`, or `PAYLOAD_TOO_LARGE`.

### 2. CLI & MCP Command Matrix

| CLI Subcommand | Built-in MCP Tool | Key Arguments | Purpose |
| :--- | :--- | :--- | :--- |
| `GoSLIDEEDIT.exe info` | `goslideedit_info` | `--run-id`, `--json`, `--report` | Version (`2.1.0`), `contractVersion` (`1.5`), Apache-2.0, 15 safe fonts, 11 chart types |
| `GoSLIDEEDIT.exe audit <path>` | `goslideedit_audit` | `--no-recursive`, `--profile`, `--max-items`, `--run-id`, `--report` | Read-only audit: slides, elements, `fileSha256`, `slots[]`, compatibility notices |
| `GoSLIDEEDIT.exe check <path>` | `goslideedit_check` | `--no-recursive`, `--profile strict-intersection\|mainstream`, `--max-items`, `--run-id`, `--report` | Read-only compatibility gate (`0` clean / `1` issues) |
| `GoSLIDEEDIT.exe convert <file> --output <dest>` | `goslideedit_convert` | `--format`, `--apply-master`, `--cjk-font`, `--latin-font`, `--expected-sha256`, `--dry-run`, `--run-id` | Normalize single `.pptx` or export outline to distinct destination |
| `GoSLIDEEDIT.exe batch <dir> --output <dir>` | `goslideedit_batch` | `--format`, `--no-recursive`, `--apply-master`, `--cjk-font`, `--latin-font`, `--dry-run`, `--run-id` | Recursive folder rebuild or outline export into separate output directory |
| `GoSLIDEEDIT.exe bind-slots <tpl> --output <dest> --slots-json <file>` | `goslideedit_bind_slots` | `bindings[]`, `--expected-sha256`, `--on-missing-slot fail\|warn`, `--dry-run`, `--run-id` | In-place XML patching of `goxedit:(text\|table\|chart)=<id>` slots preserving corporate masters |

### 3. Agent Skill & Batch Examples
* Agent Skill: [`interfaces/skills/goslideedit-operator/SKILL.md`](./skills/goslideedit-operator/SKILL.md)
* Batch Examples: [`interfaces/examples/batch_rebuild.ps1`](./examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./examples/batch_rebuild.py)
