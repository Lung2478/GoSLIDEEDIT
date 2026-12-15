# GoSLIDEEDIT Quick Start Guide

> **Language**: [繁體中文](./QUICK_START.zh-TW.md) | **Version**: `v2.1.0`

**GoSLIDEEDIT** is a portable, offline Windows presentation editor packaged in a single executable. It prevents the font reflow, shifted charts, and dropped animations that happen when moving `.pptx` files between **Microsoft PowerPoint** and **Google Slides**.

When you launch `GoSLIDEEDIT.exe`, it opens **`QuickStart_GoSLIDEEDIT.pptx`** (an 11-slide interactive practice deck) by default. Click charts, drag shapes, and test tools directly on the canvas as you follow this guide.

---

## Table of Contents

1. [Why Use GoSLIDEEDIT](#1-why-use-goslideedit)
2. [30-Second Workspace Map](#2-30-second-workspace-map)
3. [Build Your First Deck in 5 Minutes](#3-build-your-first-deck-in-5-minutes)
4. [Six Core Features in Detail](#4-six-core-features-in-detail)
5. [Compatibility Diagnostics and Remake Assistant](#5-compatibility-diagnostics-and-remake-assistant)
6. [Keyboard Shortcuts and FAQ](#6-keyboard-shortcuts-and-faq)

---

## 1. Why Use GoSLIDEEDIT

Decks built in desktop PowerPoint often shift lines, distort chart labels, or drop transitions when uploaded to Google Slides (and vice versa). GoSLIDEEDIT solves these issues at the file level:

| Common Problem | How GoSLIDEEDIT Solves It | Practical Benefit |
| :--- | :--- | :--- |
| Fonts reflow on another PC or in the cloud | Enforces 15 safe fonts with separate CJK and Latin font binding | Mixed-language text keeps the same line breaks in PowerPoint and Google Slides |
| Charts shift or turn static across platforms | Compiles 11 business chart types and timelines into standard vector groups | Layouts match across both platforms and stay directly editable |
| External SmartArt or Excel charts break on import | Saves an in-place 2x PNG snapshot and opens the Remake Assistant | Nothing disappears; convert extracted text and data into editable elements in one click |
| Heavy installs or required cloud logins | Single portable `GoSLIDEEDIT.exe`, 100% offline with zero network calls | Copy to any Windows PC and open multiple `.pptx` files in one tabbed window |

---

## 2. 30-Second Workspace Map

### Launch and Open Files
* **Direct launch**: Double-click `GoSLIDEEDIT.exe`. No setup or admin rights are needed.
* **Single-window multi-tab editing**: Drag `.pptx` files into the window or double-click multiple decks in Windows Explorer; they open as tabs inside one window.

### Five Workspace Zones

```text
+---------------------------------------------------------------------------------------+
| [1] Top Navbar and Formatting Toolbar                                                 |
| [SL] GoSLIDEEDIT | Sidebar | File | Undo/Redo | Layout | Theme | Insert | Fonts | Find | Auto Save | Present (F5) |
+------------------+------------------------------------------------+-------------------+
| Slides | Outline |  [Deck1.pptx]  [Deck2.pptx *]  [+]             | Inspector Header  |
+------------------+------------------------------------------------+-------------------+
| [2] Left Sidebar | [3] Center Canvas (16:9 / 16:10 / 4:3)         | [4] Right Panel   |
|  - Slides Strip  |                                                |  - No selection:  |
|    (Drag reorder)|    +--------------------------------------+    |    Ratio/BG/Trans |
|  - Outline View  |    |   Click, marquee-select, drag, and   |    |  - Single select: |
|    (Quick edit)  |    |   double-click to edit text here     |    |    Size/Style/Anim|
|                  |    +--------------------------------------+    |    Dual Font/Chart|
|                  |------------------------------------------------|  - Multi (>=2):   |
|                  |  Speaker Notes (Click bottom bar to expand)    |    6-Align/2-Distrib|
+------------------+------------------------------------------------+-------------------+
| [5] Status Bar: [Normal | Slide Sorter | Slideshow] [Compat Diagnostics] [Slide X/N] [25%-200% Fit] |
+---------------------------------------------------------------------------------------+
```

1. **Top Toolbar**: Access File actions (New, Open, Save, Print, Export), Layout, Theme, Insert tools, Font controls, Find and Replace (`Ctrl+F`), Auto Save, Light/Dark mode, `EN / 中` toggle, and **Present (`F5`)**.
2. **Left Sidebar (`Ctrl+Shift+L`)**: Aligned flush with the Tab Bar. Switch between **Slides** (visual strip) and **Outline** (fast text editing).
3. **Center Canvas and Speaker Notes**: Uses a neutral warm gray surround so slide colors look accurate. Expand the bottom drawer anytime for speaker notes.
4. **Right Inspector (`Ctrl+Shift+I`)**: Updates automatically for the current context—Slide setup and transitions, single-element properties and animations, or multi-selection batch controls.
5. **Bottom Status Bar**: Switch between `Normal`, `Slide Sorter`, and `Slideshow` on the left. Check **Compatibility Diagnostics**, slide numbers, and `25% - 200%` + `Fit` zoom on the right.

---

## 3. Build Your First Deck in 5 Minutes

### Step 1: Create a Deck and Pick a Layout
1. Click **File -> New Blank Presentation** (or press `Ctrl+N`).
2. Click **Layout** and pick from 7 standard layouts. Switching layouts keeps any text already on the slide.
3. Click **New Slide** or press `Ctrl+M` to add slides.

### Step 2: Insert and Edit Content
* **Text boxes**: Click **Text Box**, then double-click any text box, shape, or table cell to type. Press `Esc` to finish editing.
* **Images**: Insert PNG, JPG, GIF, WEBP, or SVG files, or paste screenshots with `Ctrl+V`. GoSLIDEEDIT automatically converts WEBP and SVG files to high-resolution PNG when saving to `.pptx`.
* **Shapes, freeform polygons, connectors, tables, and charts**: Insert directly from the top toolbar. Choose **Freeform Polygon** to click-place straight segments or hold and drag for freehand drawing.

### Step 3: Navigate and Reorder Slides
* **Fast paging**: Scroll the mouse wheel over the canvas or thumbnails, or press `Page Up` / `Page Down` (or Up/Down arrow keys when nothing is selected).
* **Drag to reorder**: In **Slides**, **Outline** (drag by the slide header), or **Slide Sorter**, drag any slide until the orange drop line appears, then release. GoSLIDEEDIT focuses the moved slide and updates master page numbers automatically (`Ctrl+Z` undoes in one step).

### Step 4: Right-Click Context Menu
Right-click any element, blank canvas area, slide thumbnail, or document tab to open context actions. Right-clicking an element also opens a floating Mini Formatting Toolbar on top so you can adjust fonts, size, bold/italic/underline, alignment, and colors without closing the menu.

### Step 5: Present, Save, and Export
1. **Present**: Press `F5` (from slide 1) or `Shift+F5` (from the current slide). Advance with Left-Click, Space, Arrow keys, or Mouse Wheel; press `Esc` to exit.
2. **Save**: Press `Ctrl+S` to save a standard `.pptx` file, or turn on **Auto Save** at the top right.
3. **Export**: Open **File -> Export One-Way Formats** to export multi-page PDF, current-slide PNG/JPG/SVG images, or a plain-text `.txt` outline.

---

## 4. Six Core Features in Detail

### Feature 1: 15 Safe Fonts with Separate CJK and Latin Setup
Need CJK text in `Microsoft JhengHei` while English letters and numbers use `Calibri`?
* **15 cross-platform safe fonts**:
  * **Traditional Chinese (3)**: `Microsoft JhengHei`, `PMingLiU`, `DFKai-SB`.
  * **Western / Latin (12)**: `Calibri`, `Arial`, `Arial Black`, `Verdana`, `Tahoma`, `Trebuchet MS`, `Impact`, `Georgia`, `Times New Roman`, `Cambria`, `Garamond`, `Courier New`.
* **Available everywhere**: Set CJK and Latin fonts separately (or pick from 4 business font pairs) in the top **Fonts** menu, Right Inspector, Right-Click Mini Toolbar, and Slide Master dialog.
* **Local system fonts**: You can preview, present, and export PDF/images using any font installed on Windows. When saving to `.pptx`, GoSLIDEEDIT maps non-whitelisted fonts to the closest safe font so cross-platform layouts never break.

### Feature 2: 11 Vector Business Charts, Timelines/Gantt, Freeform Polygons, and Magnetic Connectors
* **11 grouped vector chart types**: Build vertical bar, horizontal bar, stacked bar, stacked horizontal bar, 100% stacked bar, line, area, pie, donut, scatter, and dual-axis combo charts. Every chart compiles into standard grouped shapes with embedded data so it looks identical in PowerPoint and Google Slides and stays editable in GoSLIDEEDIT.
* **3-layout Timeline and Gantt generator**: Insert from the **Chart** menu and double-click to open the live editor. Switch one dataset between a swimlane Gantt chart, a milestone timeline, and a chevron roadmap, using business slots or calendar dates, with Markdown, CSV, and Mermaid `gantt` import/export.
* **Freeform Polygon**: Launch from **Shape**, **Line / Arrow**, or the blank-canvas right-click menu. Click to place straight segments or hold and drag to draw freehand. Click the start point, double-click, or press `Enter` to close the polygon (`Backspace` undoes the last point; `Esc` cancels). After drawing, switch between **Closed Polygon** and **Open Polyline**, or use **Edit Points** to drag vertices, insert midpoints, or `Alt + Click` to delete vertices.
* **6 magnetic connectors**: Insert straight or curved lines and arrows. Drag either endpoint near any shape to snap onto its 8 anchor points. Moving or resizing the shape updates all attached connectors automatically.

### Feature 3: Slide Master, `.pptx` Template Import, and 6 Theme Palettes
* **6 business themes**: Switch palettes from **Theme** and apply them to **All Slides** or **Current Slide Only**.
* **Slide Master setup**: Set global title and body fonts, colors, accent bars, corner logos, footers, and automatic page numbers (`1..N`).
* **Import from existing `.pptx`**: Pull colors, fonts, accent bars, and logos from a company `.pptx` template in one click.

### Feature 4: Marquee Multi-Select, Group Drag, and Batch Alignment
* **Two ways to multi-select**: Drag a selection box from blank canvas space or the gray surround (`Ctrl + drag` adds to selection), or use `Ctrl + Click` (`Ctrl+A` selects all non-master elements on the slide).
* **Group move and nudge**: Drag any selected element to move the group together with smart center guides; press `Arrow keys` (`1px`) or `Shift + Arrow keys` (`10px`) for fine adjustments.
* **Multi-Selection Inspector**: Select 2 or more elements to reveal 6-way align, 2-way slide centering, horizontal/vertical equal distribution (3+ elements), and batch color, font, and layer tools.

### Feature 5: Deck-Wide Find and Replace (`Ctrl+F` / `Ctrl+H`)
* Scans text boxes, shapes, table cells, chart labels, and speaker notes across all slides.
* Handles literal symbols like `$100` or `(Q1+Q2)` safely, preserves mixed inline formatting, protects master page numbers, and undoes **Replace All** with one `Ctrl+Z`.

### Feature 6: Print and Export Watermarks (`Ctrl+P`)
Press `Ctrl+P` (or **File -> Print Presentation**) to open the two-column setup dialog with a live slide preview:
* **Text or image watermarks**: Pick from 5 quick text presets (such as `CONFIDENTIAL` or `DRAFT`), upload an image, or reuse your Slide Master logo with grayscale and scale controls.
* **Flexible layouts and print options**: Choose Center, 3x3 tiled grid, or any corner; adjust opacity (`5% - 80%`), rotation, Overlay/Underlay order, **Skip First Slide**, and custom page ranges (such as `1-3, 5`). Print in Landscape (1 slide per page) or Portrait (2 slides per page handout), or export directly to PDF.
* **Zero `.pptx` modification**: Watermark settings stay in memory for the current session and never alter your `.pptx` file.

---

## 5. Compatibility Diagnostics and Remake Assistant

When you open an external `.pptx` file, GoSLIDEEDIT checks compatibility automatically:

1. **Status Bar badge**: `[PASS]` confirms full two-platform compatibility. If notices appear (mapped fonts, downgraded effects, local fonts, or out-of-bounds elements), click the badge to jump to each slide or run **1-Click Auto-Fix**.
2. **Overwrite protection**: If opening an external deck triggers automatic normalization, GoSLIDEEDIT marks the tab unsaved and pauses **Auto Save** until you review and press `Ctrl+S`.
3. **Snapshots and Remake Assistant**: External SmartArt, native Excel charts, and complex groups are saved in-place as 2x PNG snapshots with a dashed badge. Select any snapshot to view its extracted text and data in the **Remake Assistant** and generate editable elements beside it in one click.

---

## 6. Keyboard Shortcuts and FAQ

### Essential Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Ctrl + N` / `Ctrl + O` | New Blank Presentation / Open `.pptx` file |
| `Ctrl + S` / `Ctrl + Shift + S` | Save / Save As `.pptx` |
| `Ctrl + P` | Open Print and Watermark setup (print or export PDF) |
| `Ctrl + W` / `Ctrl + Tab` | Close current tab / Switch to next tab |
| `Ctrl + M` / `Ctrl + D` | New slide / Duplicate slide or selected elements |
| `Ctrl + F` / `Ctrl + H` | Open Find / Find and Replace bar |
| `Ctrl + A` | Select all non-master elements on the current slide |
| `Left-Drag` / `Ctrl + Click` | Marquee multi-select / Toggle individual element selection |
| `Ctrl + C` / `X` / `V` | Copy / Cut / Paste elements (or paste clipboard image) |
| `Arrow Keys` / `Shift + Arrow` | Nudge selected elements `1px` / `10px` (Up/Down switches slides when nothing is selected) |
| `Page Up` / `Page Down` / `Mouse Wheel` | Switch to previous or next slide |
| `Ctrl + Wheel` / `Ctrl + +` / `-` / `0` | Zoom canvas (`25% - 200%`) / Fit to window |
| `Ctrl + Z` / `Ctrl + Y` | Undo / Redo |
| `F5` / `Shift + F5` | Present from slide 1 / Present from current slide |
| `Ctrl + 1` / `Ctrl + 2` | Switch between Normal and Slide Sorter views |
| `Ctrl + Shift + L` / `I` | Toggle Left Sidebar / Right Inspector |
| `Enter` / `Backspace` / `Alt + Click` | Close Freeform Polygon / Undo last vertex / Delete vertex in Edit Points mode |
| `Esc` | Exit text edit, close menus or dialogs, clear selection, or stop slideshow |

### Frequently Asked Questions

* **Why are PowerPoint Morph, motion paths, or cloud fonts like Aptos and Roboto not in the menus?**  
  Those features belong to one vendor and break or reflow on the other platform. GoSLIDEEDIT limits creation menus to the 15 safe fonts, 4 transitions, and 8 animations that work identically across PowerPoint and Google Slides.
* **What happens if I pick a Windows system font and save to `.pptx`?**  
  Your local font renders accurately in the editor, slideshow, and PDF/image exports. When saving to `.pptx`, GoSLIDEEDIT maps it to the nearest safe font so colleagues and Google Slides keep clean layouts.
* **Can I safely insert WEBP or SVG images?**  
  Yes. When saving to `.pptx`, GoSLIDEEDIT converts WEBP and SVG images offline into high-resolution PNG files so both PowerPoint and Google Slides display them reliably.
* **How do I quickly exit an open menu, dialog, or slideshow?**  
  Press `Esc` anywhere in the app to step back one level at a time.

---

> **Version & License**: `GoSLIDEEDIT v2.1.0` | Distributed binaries and documentation are licensed under the **Apache License 2.0** (see `LICENSE`, `NOTICE`, and `THIRD_PARTY_NOTICES.txt`), provided on an "AS IS" basis.
