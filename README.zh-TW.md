# GoSLIDEEDIT — 離線單檔簡報編輯器（內建 CLI 與 MCP）

> **導覽**：[English](./README.md) | [快速上手指南](./QUICK_START.zh-TW.md) | [AI 介面規格](./interfaces/AI_INTERFACE.zh-TW.md) | [授權條款](./LICENSE)

**GoSLIDEEDIT**（`v2.1.0`）是 **GoXEDIT** 離線工具家族的 Windows 單檔簡報編輯器。免安裝 Office、免裝 Python、不連網，也不含任何巨集。同一支執行檔內建桌面編輯器、無頭 CLI（命令列介面，不開視窗直接用指令執行）與零依賴 MCP（模型上下文協定，讓 AI 直接呼叫本機工具的標準介面）伺服器。

程式預設遵守 **Microsoft PowerPoint** 與 **Google Slides** 的共同相容規則，也能視需求改用 `--profile mainstream` 只檢查檔案結構與溢框問題。

---

## 下載與校驗執行檔（Windows 10 / 11）

1. 到本倉庫的 [最新釋出頁面](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest) 下載 **`GoSLIDEEDIT.exe`**，雙擊即可啟動，不需安裝。
2. 每次發佈皆隨附以下檔案：
   * `QuickStart_GoSLIDEEDIT.pptx`（11 頁互動練習簡報）
   * `QUICK_START.zh-TW.md` 與 `QUICK_START.en.md`（中英文快速上手指南）
   * `LICENSE`、`NOTICE`、`THIRD_PARTY_NOTICES.txt` 與 `SHA256SUMS.txt`
   * `interfaces/`（AI 介面規格、技能檔、MCP 設定與批次範例腳本）
3. 執行前，可在 PowerShell 檢查檔案的 SHA-256（用來確認檔案沒有遭竄改的數位指紋碼），並與同版本的 `SHA256SUMS.txt` 比對：

```powershell
Get-FileHash .\GoSLIDEEDIT.exe -Algorithm SHA256
```

---

## 核心功能

### 1. 解決 PowerPoint 與 Google Slides 轉檔跑版
* **15 款安全字型與中英字體分開設定**：提供 12 款跨平台西文字型與 3 款標準繁中字型。存檔時同步寫入 `<a:latin>`、`<a:ea>` 與 `<a:cs>` 三軌字型標籤，換台電腦或上傳雲端都不會跳行。
* **4 種安全轉場與 8 種基礎動畫**：開啟外部 `.pptx` 簡報遇到單邊獨佔特效時，系統自動降級處理，並在底部相容性診斷器列出明細供一鍵修復。
* **2 倍解析視覺快照與重製助手**：匯入外部 SmartArt、原生 Excel 圖表或複雜群組時，系統自動在原位保留 2 倍清晰度的 PNG 快照。點選快照即可提取文字或一鍵轉為可編輯元件。

### 2. 內建 11 類向量商務圖表與時間軸／甘特圖
* **11 類商務圖表**：支援直條、橫條、堆疊直條、堆疊橫條、100% 堆疊、折線、面積、圓餅、環圈、散佈與雙軸組合圖。
* **三版型時間軸與甘特圖**：同一份時程資料可一鍵切換甘特圖、里程碑時間軸與箭頭藍圖，並支援與 Markdown、CSV 及 Mermaid `gantt` 雙向互通。
* **雙平台零偏移群組向量**：圖表與時間軸皆編譯為標準 OpenXML（微軟簡報與文件通用的檔案格式）群組形狀 `<p:grpSp>` 並內嵌原始資料，在雙平台外觀一致，也可直接點擊微調或解散群組。

### 3. 完整的離線編輯與交付工具
* 支援手繪多邊形、8 點磁吸直線與曲線連接線、公版母片設定與外部 `.pptx` 母片匯入。
* 內建全簡報尋找與取代（`Ctrl+F` / `Ctrl+H`）、文字／圖片浮水印列印與 PDF 匯出（`Ctrl+P`）。
* 雙擊多份 `.pptx` 會自動整合進同一個視窗的不同分頁，本機視窗通訊具備 32 位元組隨機 `authToken` 驗證。

### 4. 給 AI 與腳本使用的安全自動化能力
* **免裝 Python 的內建 MCP**：執行 `GoSLIDEEDIT.exe mcp` 即可在 Antigravity、Claude Desktop 或 Cursor 直接掛載 6 個工具（`goslideedit_info`、`goslideedit_audit`、`goslideedit_check`、`goslideedit_convert`、`goslideedit_batch`、`goslideedit_bind_slots`）。
* **原地填入企業範本槽位**：使用 `bind-slots` 直接更新企業 `.pptx` 範本內的命名槽位（`goxedit:text=`、`goxedit:table=`、`goxedit:chart=`、`goxedit:timeline=`），完整保留原本的企業母片與未改動頁面。
* **多重防誤改保護**：嚴格禁止覆寫來源檔（`NON_OVERWRITE_VIOLATION`）、更新既有目標檔前強制核對 `expected_sha256`（`CONFLICT`）、偵測開啟中的 Office 鎖定檔（`FILE_LOCKED`），並全程透過唯一暫存檔原子寫入。

---

## AI 自動化與指令操作入口

* **完整 CLI 與 MCP 技術規格**：[`interfaces/AI_INTERFACE.zh-TW.md`](./interfaces/AI_INTERFACE.zh-TW.md)
* **AI 代理人操作技能檔**：[`interfaces/skills/goslideedit-operator/SKILL.md`](./interfaces/skills/goslideedit-operator/SKILL.md)
* **單檔 MCP 掛載設定範例**：[`interfaces/mcp/mcp_config_example.json`](./interfaces/mcp/mcp_config_example.json)
* **安全批次重製範例腳本**：[`interfaces/examples/batch_rebuild.ps1`](./interfaces/examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./interfaces/examples/batch_rebuild.py)

以下範例示範如何在 PowerShell 查詢能力、盤點範本槽位、原地填入資料並檢查結果：

```powershell
# 1. 查詢版本、契約版號、15 款安全字型與 11 類圖表
Start-Process -FilePath .\GoSLIDEEDIT.exe -ArgumentList 'info','--json','--report','.\info.json' -Wait -PassThru
Get-Content -Encoding UTF8 .\info.json

# 2. 唯讀盤點簡報相容性與命名槽位清單
.\GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json | Out-Null

# 3. 原地填入企業簡報範本槽位，不改動母片與未標記頁面
.\GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind.json | Out-Null

# 4. 驗證輸出簡報相容性（預設雙平台交集；可加 --profile mainstream 只查結構錯誤）
.\GoSLIDEEDIT.exe check .\runs\Weekly_W50.pptx --json --report .\check.json | Out-Null
```

---

## 授權與免責聲明

**GoSLIDEEDIT** 對外釋出的執行檔（`GoSLIDEEDIT.exe`）、使用手冊與 `interfaces/` 採用 **[Apache License 2.0](./LICENSE)** 授權。個人與企業皆可免費使用、散佈及整合至內部工作流。版權與商標歸屬請見 [`NOTICE`](./NOTICE)，內嵌第三方開源元件致謝請見 [`THIRD_PARTY_NOTICES.txt`](./THIRD_PARTY_NOTICES.txt)。

* **零原始碼公開發佈倉**：本公開倉庫僅提供版本標記、使用手冊、授權聲明、`interfaces/` 與 [發佈頁面](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest) 執行檔下載，不包含應用程式原始碼。
* **依現況提供**：本軟體依 Apache License 2.0 按現況提供，不附帶任何明示或默示擔保。執行批次轉換或範本填入前，請先保留原始檔案備份。
* **第三方商標聲明**：`Microsoft PowerPoint`、`Microsoft Office` 為 Microsoft Corporation 商標；`Google Slides`、`Google Workspace` 為 Google LLC 商標；GoXEDIT 與上述公司無隸屬或背書關係。
