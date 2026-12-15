# GoSLIDEEDIT AI 介面技術規格（內建 MCP 與無頭 CLI）

> **語言切換**：[English](./AI_INTERFACE.md)  
> **版本**：`GoSLIDEEDIT v2.1.0`（`contractVersion: "1.5"`，`supportedTransferVersions: ["1.0", "1.1"]`）  
> **授權**：[Apache License 2.0](../LICENSE)（版權歸屬：`GoXEDIT Project (Lung2478)`）

---

## 1. 三種執行模式與安全防呆

同一支 `GoSLIDEEDIT.exe` 不需安裝 Office 或 Python，完全離線運作，提供三種模式：

1. **桌面編輯模式**：雙擊啟動或傳入 `.pptx` 路徑（`GoSLIDEEDIT.exe deck.pptx`）。本機單視窗通訊已啟用 32 位元組隨機 `authToken` 驗證。
2. **內建 MCP（模型上下文協定，讓 AI 直接呼叫本機工具的介面）模式（推薦給 AI 客戶端）**：直接執行 `GoSLIDEEDIT.exe mcp`，透過 stdio（標準輸入輸出管線）與 JSON-RPC 2.0 回應 6 個工具。所有呼叫皆在同一個行程直接執行，免除重複啟動子行程的延遲；清單回傳預設上限 20 筆（超過時附帶 `truncated: true`、`totalCount` 與 `returnedCount`）。
3. **無頭 CLI（命令列介面，不開視窗直接用指令執行）模式**：直接傳入頂層子指令（`info`、`audit`、`check`、`convert`、`batch`、`bind-slots`、`--version`、`--help`），不開視窗執行並輸出標準 UTF-8 JSON（結構化資料格式）。

### 內建強制安全規則
* **禁止覆寫來源檔**：單檔指令（`convert`、`bind-slots`）禁止輸出路徑與來源檔相同（允許在同資料夾存成不同檔名，例如 `Weekly_r02.pptx`）；`batch` 禁止把輸出目錄設在來源目錄內。違規立刻回傳退出碼 `2` 與 `code: "NON_OVERWRITE_VIOLATION"`。
* **目標檔指紋鎖（`expected_sha256`）**：單檔寫入若遇上目標檔已存在，呼叫端必須附上相符的 SHA-256（用來驗證檔案未被修改的數位指紋碼）。程式會在開始處理前與 `os.replace()` 替換前各檢查一次；未附或不符一律拒絕，並回傳退出碼 `2`、`code: "CONFLICT"` 與磁碟現有的 `actualSha256`。
* **開啟中檔案偵測（`FILE_LOCKED`）**：讀寫前檢查同目錄的 `~$` 鎖定檔並捕捉 `PermissionError`，觸發時回傳退出碼 `2`、`code: "FILE_LOCKED"` 與 `retryable: true`。
* **唯一暫存檔原子寫入**：所有輸出檔與 `--report` 報表都先寫入 `<target>.<pid>.<6碼隨機hex>.goslideedit.tmp`，再以 `os.replace()` 一次替換到位。
* **15 款安全字型白名單**：`--cjk-font`（別名 `--ea-font`）與 `--latin-font` 必須屬於 15 款安全字型（中文：`Microsoft JhengHei`、`PMingLiU`、`DFKai-SB`；西文：`Arial`、`Arial Black`、`Calibri`、`Verdana`、`Tahoma`、`Trebuchet MS`、`Impact`、`Times New Roman`、`Georgia`、`Cambria`、`Garamond`、`Courier New`），否則回傳退出碼 `2` 與 `code: "INVALID_FONT"`。

---

## 2. 退出碼規則

| 退出碼 | 狀態說明 | AI 建議後續動作 |
| :---: | :--- | :--- |
| `0` | 全部成功完成（`status: "ok"`） | 讀取 JSON 的 `summary` 與 `fileSha256`，向使用者回報結果。 |
| `1` | `check` 發現符合目前 `profile` 的問題，或 `batch` 有部分檔案失敗（`partial_error`） | 檢查 `items[]` 中的 `issues` 或 `error` 欄位；若清單超過 20 筆被截斷，改用 CLI 搭配 `--report` 讀取完整報表。 |
| `2` | 參數錯誤或觸發安全攔截（`INVALID_FONT`、`NON_OVERWRITE_VIOLATION`、`CONFLICT`、`FILE_LOCKED`、`SLOT_NOT_FOUND`、`TABLE_COLUMN_MISMATCH`、`INVALID_ASSET_PATH`、`ASSET_HASH_MISMATCH`、`PAYLOAD_TOO_LARGE`） | 依 `code` 與 `message` 調整動作：遇到 `FILE_LOCKED` 請使用者關閉檔案再重試；遇到 `CONFLICT` 則以新版檔案為基底另存新檔名。 |

---

## 3. 內建 MCP 伺服器（`GoSLIDEEDIT.exe mcp`）

不需安裝 Python 或額外腳本，直接套用 [`interfaces/mcp/mcp_config_example.json`](./mcp/mcp_config_example.json) 即可掛載：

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

### MCP 工具與 CLI 子指令對照表

| MCP 工具名稱 | 對應 CLI 子指令 | 主要參數 | 功能說明 |
| :--- | :--- | :--- | :--- |
| `goslideedit_info` | `info` | `run_id?` | 查詢版本（`2.1.0`）、`contractVersion`（`1.5`）、Apache-2.0、15 款安全字型與 11 類圖表 |
| `goslideedit_audit` | `audit` | `input_path`, `recursive?`, `profile?`, `run_id?` | 唯讀盤點頁數、元件統計、`fileSha256`、命名槽位 `slots[]` 與相容通知（MCP 上限 20 筆） |
| `goslideedit_check` | `check` | `input_path`, `recursive?`, `profile?`, `run_id?` | 唯讀驗證相容性（預設 `strict-intersection`；選用 `mainstream` 只查結構錯誤與溢框） |
| `goslideedit_convert` | `convert` | `input_file`, `output`, `format?`, `apply_master?`, `cjk_font?`, `latin_font?`, `expected_sha256?`, `dry_run?`, `run_id?` | 單檔正規化或匯出 `txt`/`json` 大綱至獨立路徑（目標檔已存在時必驗 `expected_sha256`） |
| `goslideedit_batch` | `batch` | `input_dir`, `output`, `format?`, `recursive?`, `apply_master?`, `cjk_font?`, `latin_font?`, `dry_run?`, `run_id?` | 遞迴安全重製資料夾內的 `.pptx` 或整批匯出大綱至獨立輸出目錄 |
| `goslideedit_bind_slots` | `bind-slots` | `input_path`, `output_path`, `bindings[]`, `expected_sha256?`, `on_missing_slot?`, `dry_run?`, `run_id?` | 原地修補命名槽位（`<p:cNvPr name="goxedit:(text\|table\|chart\|timeline)=<id>"/>`），保留企業母片與未改動頁面 |

---

## 4. CLI 六大子指令範例（PowerShell）

> **Windows PowerShell 使用提醒**：`GoSLIDEEDIT.exe` 採無黑框視窗子系統封裝。在互動式 PowerShell 呼叫時，請搭配 `Start-Process -Wait -PassThru` 或管線 `| Out-Null` 等待程式結束，並加上 `--report <path.json>` 後以 `Get-Content -Encoding UTF8` 讀取結果。

```powershell
# 1. info：查詢版本、契約版號、15 款安全字型與 11 類圖表
GoSLIDEEDIT.exe info --json --report .\info.json

# 2. audit：唯讀盤點簡報結構、fileSha256 與 goxedit:* 命名槽位清單
GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json

# 3. check：唯讀檢查（預設 strict-intersection；可加 --profile mainstream 只查結構錯誤）
GoSLIDEEDIT.exe check .\legacy_decks --profile mainstream --json --report .\check.json

# 4. convert：單檔安全正規化（目標檔若已存在須附 --expected-sha256）
GoSLIDEEDIT.exe convert .\legacy.pptx --output .\clean.pptx --cjk-font "Microsoft JhengHei" --latin-font "Calibri" --json --report .\convert.json

# 5. batch：資料夾遞迴安全重製至獨立輸出目錄
GoSLIDEEDIT.exe batch .\legacy_decks --output .\rebuilt_decks --json --report .\batch_result.json

# 6. bind-slots：原地填入文字、v1.1 表格、300 DPI PNG 或向量圖表，以及時間軸／甘特圖槽位
GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind_result.json
```

---

## 5. 相關檔案

* **AI 代理人操作技能檔**：[`interfaces/skills/goslideedit-operator/SKILL.md`](./skills/goslideedit-operator/SKILL.md)
* **安全批次重製範例腳本**：[`interfaces/examples/batch_rebuild.ps1`](./examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./examples/batch_rebuild.py)
