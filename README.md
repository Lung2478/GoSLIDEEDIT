# GoSLIDEEDIT — 100% 離線單檔現代簡報編輯器（內建 CLI 與 MCP）

> **語言導覽 / Language**：[繁體中文介紹](#一核心特色與下載) | [English Overview](#english-overview) | [快速上手指南 (中文)](./QUICK_START.zh-TW.md) | [Quick Start (EN)](./QUICK_START.en.md) | [AI 自動化與內建 MCP (AI Interface)](./interfaces/AI_INTERFACE.md) | [授權條款 (Apache-2.0)](./LICENSE)

**GoSLIDEEDIT**（`v2.1.0`，Apache License 2.0）是 **GoXEDIT** 離線生產力工具家族的單檔現代簡報編輯器：免安裝 Office、免裝 Python、100% 離線不連網，不含 VBA 與巨集。單一執行檔內建本機無頭命令列（Headless CLI）與零依賴 `stdio` AI 溝通介面（`GoSLIDEEDIT.exe mcp`，6 個工具），預設把關 **Microsoft PowerPoint 與 Google Slides 雙平台交集相容**（亦提供選用 `--profile mainstream` 結構檢查），讓個人、企業團隊與外部 AI 代理都能安全製作與批次更新 `.pptx` 簡報。

---

## 一、 核心特色與下載

### 直接下載執行檔（Windows 10 / 11）
* 前往本倉庫 **[Releases 頁面](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest)** 下載最新版 **`GoSLIDEEDIT.exe`**（免安裝單一執行檔，雙擊即用）。
* 發行包隨附 `QuickStart_GoSLIDEEDIT.pptx`（11 頁互動練習簡報）、`QUICK_START.zh-TW.md`、`QUICK_START.en.md`、`LICENSE`、`NOTICE`、`THIRD_PARTY_NOTICES.txt`、`interfaces/`（AI 規格書、Skill、MCP 設定與範例腳本）與 `SHA256SUMS.txt` 校驗檔。
* 驗證檔案完整性（PowerShell）：
  ```powershell
  Get-FileHash .\GoSLIDEEDIT.exe -Algorithm SHA256
  ```

### 核心亮點
1. **Microsoft PowerPoint 與 Google Slides 雙平台交集相容**：
   * **15 款安全字型白名單與中英字體分開設定**：12 款跨平台西文字型 + 3 款標準繁中字型，寫入時同步綁定 `<a:latin>`、`<a:ea>`、`<a:cs>` 三軌 XML 字型標籤，換台電腦或上傳雲端不跑版。
   * **4 種安全投影片轉場 + 8 種基礎物件動畫**：開啟外部 `.pptx` 遇到單邊獨佔特效自動降級正規化，並提供相容性診斷與一鍵修復。
   * **2x 離線視覺快照與重製助手**：匯入外部 SmartArt、原生 Excel 圖表或複雜群組物件時自動保留 2x 高解析 `.png` 快照，並提取文字供重製為可編輯元素。
2. **11 類原生群組向量 (`<p:grpSp>`) 商務圖表與季度甘特圖／時間軸**：
   * 內建 **11 類商務圖表**（直條、橫條、堆疊直條、堆疊橫條、100% 堆疊、折線、面積、圓餅、環圈、散佈、雙軸組合圖）與 **季度里程碑時間軸／甘特圖產生器**（支援甘特圖、里程碑時間軸、箭頭藍圖三版型，並與 Markdown / CSV / Mermaid `gantt` 雙向互通）。
   * 編譯為雙平台零偏移之 `<p:grpSp>` 向量幾何形狀並內嵌無損資料，可直接點擊微調或一鍵解散群組。
3. **專業簡報編輯與交付體驗**：
   * 支援 **手繪多邊形 (`<a:custGeom>`)**、**8 點磁吸直線／曲線連接線**、**公版母片與外部 `.pptx` 母片匯入**、**全簡報尋找取代 (`Ctrl+F` / `Ctrl+H`)**、**帶隨機認證暗號（`authToken`）的多頁籤單視窗通訊**與 **跨頁浮水印列印／PDF 匯出 (`Ctrl+P`)**。
4. **AI-Ready 單檔內建 MCP 與無頭 CLI（雙重防覆寫保護）**：
   * **內建 MCP (`GoSLIDEEDIT.exe mcp`)**：免裝 Python，直接於 Antigravity / Claude Desktop / Cursor 掛載 **6 個工具**（`goslideedit_info`、`goslideedit_audit`、`goslideedit_check`、`goslideedit_convert`、`goslideedit_batch`、`goslideedit_bind_slots`）。
   * **無頭原地槽位填入 (`bind-slots`)**：直接修補企業 `.pptx` 範本內的 `goxedit:text=`、`goxedit:table=`（支援 v1.1 樣式表）與 `goxedit:chart=`（300 DPI PNG 或 11 類 `<p:grpSp>` 向量圖表），完整保留企業母片與未改動投影片。
   * **防覆寫原檔 ＋ 目標指紋鎖（`expected_sha256`）＋ 檔鎖偵測（`FILE_LOCKED`）**：禁止覆寫來源檔，更新既有目標檔必核對 SHA-256 指紋，寫入全程原子替換。

---

## 二、 給 AI 模型與自動化工作流的官方入口 (`interfaces/`)

* **完整 CLI 與 MCP 技術規格書**：[`interfaces/AI_INTERFACE.md`](./interfaces/AI_INTERFACE.md)
* **AI 代理人標準技能檔（Skill）**：[`interfaces/skills/goslideedit-operator/SKILL.md`](./interfaces/skills/goslideedit-operator/SKILL.md)
* **零 Python 單檔 MCP 掛載設定範例**：[`interfaces/mcp/mcp_config_example.json`](./interfaces/mcp/mcp_config_example.json)
* **安全批次重製範例腳本**：[`interfaces/examples/batch_rebuild.ps1`](./interfaces/examples/batch_rebuild.ps1) | [`interfaces/examples/batch_rebuild.py`](./interfaces/examples/batch_rebuild.py)

```powershell
# 1. 查詢版本、契約版號、15 款安全字型與 11 類圖表
Start-Process -FilePath .\GoSLIDEEDIT.exe -ArgumentList 'info','--json','--report','.\info.json' -Wait -PassThru
Get-Content -Encoding UTF8 .\info.json

# 2. 唯讀盤點 .pptx 相容性與命名槽位清單 (slots[])
.\GoSLIDEEDIT.exe audit .\Weekly_Template.pptx --json --report .\audit.json | Out-Null

# 3. 原地填入企業簡報範本槽位（不改動企業母片與未標記頁面）
.\GoSLIDEEDIT.exe bind-slots .\Weekly_Template.pptx --output .\runs\Weekly_W50.pptx --slots-json .\bindings.json --json --report .\bind.json | Out-Null

# 4. 驗證輸出簡報相容性（預設 strict-intersection，可選 --profile mainstream 只查結構錯誤）
.\GoSLIDEEDIT.exe check .\runs\Weekly_W50.pptx --json --report .\check.json | Out-Null
```

---

## 三、 授權條款與免責聲明 (License & Disclaimer)

**GoSLIDEEDIT** 釋出之單檔執行檔（`GoSLIDEEDIT.exe`）、使用手冊與官方 AI 介面套件（`interfaces/`）採用 **[Apache License 2.0](./LICENSE)** 授權，個人與企業皆可免費使用、散佈與整合至內部工作流。詳細版權與商標聲明見 [`NOTICE`](./NOTICE)，執行檔內嵌之第三方開源元件致謝見 [`THIRD_PARTY_NOTICES.txt`](./THIRD_PARTY_NOTICES.txt)。

* **公開倉定位（零原始碼發佈與 AI 介面中心）**：本公開倉庫僅提供版本標記、使用手冊、授權與第三方聲明、`interfaces/` 介面規格與 [GitHub Releases](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest) 執行檔下載，不包含應用程式原始碼。
* **依現況提供（AS IS）**：本軟體依 Apache License 2.0 按現況提供，不附帶任何明示或默示擔保；執行批次轉換或範本槽位填入前，請先保留原始檔案備份。
* **第三方商標聲明**：`Microsoft PowerPoint`、`Microsoft Office` 為 Microsoft Corporation 商標；`Google Slides`、`Google Workspace` 為 Google LLC 商標；GoXEDIT 與上述公司無隸屬或背書關係。

---

## English Overview

**GoSLIDEEDIT** (`v2.1.0`, Apache License 2.0) is a single-file, 100% offline OpenXML presentation editor with built-in **Headless CLI** and **6-tool `stdio` MCP Server (`GoSLIDEEDIT.exe mcp`)** — zero Office install, zero Python install, zero macros, zero cloud telemetry, built around **Microsoft PowerPoint and Google Slides mutual compatibility** with opt-in structural checking (`--profile mainstream`).

* **Download Latest Portable Executable**: [GitHub Releases](https://github.com/Lung2478/GoSLIDEEDIT/releases/latest)
* **Quick Start Manuals**: [`QUICK_START.zh-TW.md`](./QUICK_START.zh-TW.md) | [`QUICK_START.en.md`](./QUICK_START.en.md)
* **AI Automation Interface, Skill & Built-in MCP Config**: [`interfaces/AI_INTERFACE.md`](./interfaces/AI_INTERFACE.md) | [`interfaces/skills/goslideedit-operator/SKILL.md`](./interfaces/skills/goslideedit-operator/SKILL.md) | [`interfaces/mcp/mcp_config_example.json`](./interfaces/mcp/mcp_config_example.json)
* **License & Repository Scope**: Distributed binaries (`GoSLIDEEDIT.exe`), documentation, and `interfaces/` are licensed under [Apache License 2.0](./LICENSE) (see [`NOTICE`](./NOTICE) and [`THIRD_PARTY_NOTICES.txt`](./THIRD_PARTY_NOTICES.txt)). This public repository is a zero-source release and AI interface hub; application source code is maintained privately.
