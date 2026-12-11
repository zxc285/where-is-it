# 預設圖示 AI 生圖提示詞（一張 Sprite Sheet 版，插畫風）

## 用途與流程

這份文件提供**一句提示詞、一次生成一張圖**，圖中包含全部 26 個預設家具與收納容器（前視圖 17 張 + 俯視圖 9 張），排成 **6 欄 × 5 列** 的等大方格。之後由人工或工具去背並切開，再分別存檔給「東西在哪」App 使用。

完整流程：

1. 用下方的**主提示詞**在圖像 AI（ChatGPT／DALL·E、Gemini 等）生成一張 3072×2560 的圖（比例 6:5）。
2. 檢查圖中格位是否與下方「切圖對照表」一致（順序、視角、空格位）；不一致就重新生成。
3. 去除白色背景（轉成透明 PNG）。
4. 依格位切割（每格 512×512 px），對照「切圖對照表」，存成表中的檔名。
5. 檔案放入 `presets/front/` 或 `presets/top/`。
6. 在 `presets/presets.json` 把 `"ext": "svg"` 改為 `"ext": "png"`。

App 會依 `presets.json` 的 `aspect` 顯示，各圖實際大小不同也沒關係。

## 主提示詞（英文，直接貼上）

```
Create ONE single image: a clean sprite sheet containing 26 separate illustrated furniture and storage objects, arranged in a strict grid of 6 columns and 5 rows of equal square cells (each cell is exactly 1/6 of the image width and 1/5 of the image height). Output size 3072 x 2560 pixels (6:5). Plain pure white background everywhere. Each object is drawn centered inside its own cell, fully inside it with a generous margin, never touching or overlapping neighbouring cells. Keep thin, even white spacing between cells. Scale: large furniture and small storage items should each fill roughly 80% of their own cell, so every object reads clearly. Absolutely no text, letters, numbers, labels, captions, grid lines, cell borders, frames, or background scenes. The last four cells of row 5 (columns 3 to 6) stay completely empty white.

Cell contents, row by row, left to right:

Row 1:
- R1C1: writing desk, front elevation: a flat tabletop, a left pedestal with two stacked drawers, a wide center drawer under the top, slim legs.
- R1C2: two-door wardrobe, front elevation, both doors open: a hanging rod with three hangers on the left, four open shelves on the right.
- R1C3: chest of drawers, front elevation: four equal stacked drawers with small round knobs and short feet.
- R1C4: open bookshelf, front elevation, no doors: four open compartments, each with two or three simple book spines.
- R1C5: shoe cabinet, front elevation: a low cabinet with two doors open, three shelves with two or three simple shoe silhouettes.
- R1C6: TV stand, front elevation: low and wide, a door at each end, a center with two open cubbies above a row of three drawers.

Row 2:
- R2C1: bedside table, front elevation: one small drawer at the top, one cabinet door below, slim tapered legs.
- R2C2: kitchen base cabinet, front elevation: one full-width top drawer, two lower closed doors with a visible gap, round handles.
- R2C3: open storage rack, front elevation: a rectangular frame with four open shelves, no doors.
- R2C4: writing desk, straight-down TOP VIEW: rectangular tabletop outline with a small pedestal block along the left side.
- R2C5: wardrobe, straight-down TOP VIEW: tall rectangle with two door panels and thin dashed door-swing arcs.
- R2C6: chest of drawers, straight-down TOP VIEW: square outline with an inner rectangle and faint drawer lines.

Row 3 (all straight-down TOP VIEW):
- R3C1: open bookshelf: tall rectangle with thin horizontal shelf lines.
- R3C2: shoe cabinet: square outline with an inset rectangle and one door-swing arc.
- R3C3: TV stand: long thin rectangle with inner cubby divisions.
- R3C4: bedside table: small rectangle with one drawer line and one door-swing arc.
- R3C5: kitchen base cabinet: wide rectangle with two door divisions and a countertop outline.
- R3C6: open storage rack: rectangle with a grid of thin parallel shelf lines.

Row 4 (small storage containers, front elevation):
- R4C1: single drawer pulled out flat toward the viewer: rectangular drawer face, thin frame, one round handle.
- R4C2: single empty shelf compartment: flat shelf board with thin side walls.
- R4C3: closed storage box with lid: rounded body, thicker lid band, handle cutout, muted slate blue.
- R4C4: empty woven wicker basket: rounded trapezoid body, thin weave lines, rounded rim.
- R4C5: upright file box: tall portrait box with a lid line, blank label area, slim handle cutout.
- R4C6: small closed square box with a lid: flat square body, subtle fold line.

Row 5:
- R5C1: hanging-rod section, front elevation: a horizontal rod on two side brackets with three simple coat hangers, no clothes.
- R5C2: cabinet-door storage bin strip, front elevation: three shallow empty open bins in a row on a flat panel.
- R5C3 to R5C6: empty white cells, nothing drawn.

Every front elevation is straight-on, orthographic, at eye level, with no perspective distortion; doors, drawers and shelves are clearly separated by thin visible gaps. Every top view is straight down, orthographic, like an architectural floor-plan furniture symbol, with a simple readable silhouette and minimal interior detail.

Style for all objects: flat soft vector-like hand-drawn illustration, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. Same style across all 26 objects.

Avoid: photorealistic, 3D render, perspective, text, letters, numbers, labels, grid lines, cell borders, watermark, logo, people, hands, shadows on the floor, background scene, clutter, blur, cropped objects, objects touching each other or crossing into neighbouring cells.
```

## 主提示詞（Midjourney 短版）

```
sprite sheet of 26 flat soft vector-like hand-drawn illustrated objects in a 6 by 5 grid of equal square cells, last 4 cells empty: row 1 front views of writing desk, two-door wardrobe open, chest of drawers, open bookshelf, shoe cabinet, TV stand; row 2 bedside table, kitchen base cabinet, open rack front, then top views of desk, wardrobe, chest of drawers; row 3 top views of bookshelf, shoe cabinet, TV stand, bedside table, kitchen cabinet, rack; row 4 drawer, empty shelf compartment, storage box, wicker basket, file box, small box; row 5 hanging rod, cabinet door bin strip; each object centered in its cell with margin, orthographic, no overlap, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, plain white background --ar 6:5 --style raw --no text, letters, numbers, photo, 3d, perspective
```

## 切圖對照表

圖中格位為 6 欄 × 5 列，R 為列、C 為欄。每格 512×512 px（3072×2560 時）。

| 格位 | 內容 | 檔名 |
|---|---|---|
| R1C1 | 書桌（正面） | `presets/front/desk.png` |
| R1C2 | 衣櫃（正面） | `presets/front/wardrobe.png` |
| R1C3 | 斗櫃（正面） | `presets/front/dresser.png` |
| R1C4 | 書櫃（正面） | `presets/front/bookshelf.png` |
| R1C5 | 鞋櫃（正面） | `presets/front/shoe-cabinet.png` |
| R1C6 | 電視櫃（正面） | `presets/front/tv-stand.png` |
| R2C1 | 床頭櫃（正面） | `presets/front/nightstand.png` |
| R2C2 | 廚櫃（正面） | `presets/front/kitchen-cabinet.png` |
| R2C3 | 置物架（正面） | `presets/front/rack.png` |
| R2C4 | 書桌（俯視） | `presets/top/desk.png` |
| R2C5 | 衣櫃（俯視） | `presets/top/wardrobe.png` |
| R2C6 | 斗櫃（俯視） | `presets/top/dresser.png` |
| R3C1 | 書櫃（俯視） | `presets/top/bookshelf.png` |
| R3C2 | 鞋櫃（俯視） | `presets/top/shoe-cabinet.png` |
| R3C3 | 電視櫃（俯視） | `presets/top/tv-stand.png` |
| R3C4 | 床頭櫃（俯視） | `presets/top/nightstand.png` |
| R3C5 | 廚櫃（俯視） | `presets/top/kitchen-cabinet.png` |
| R3C6 | 置物架（俯視） | `presets/top/rack.png` |
| R4C1 | 抽屜（正面） | `presets/front/drawer.png` |
| R4C2 | 層板（正面） | `presets/front/shelf.png` |
| R4C3 | 收納箱（正面） | `presets/front/storage-box.png` |
| R4C4 | 收納籃（正面） | `presets/front/basket.png` |
| R4C5 | 文件盒（正面） | `presets/front/file-box.png` |
| R4C6 | 小盒子（正面） | `presets/front/small-box.png` |
| R5C1 | 吊掛區（正面） | `presets/front/hanging-rod.png` |
| R5C2 | 門片置物格（正面） | `presets/front/door-bin.png` |

R5C3 至 R5C6 為空白格，不切出、不存檔。

## 提示與備用方案（中文）

- **檢查順序**：26 個物件同時生成時，圖像 AI 可能錯位、漏畫或重複。生成後逐格對照上表；若有錯位，可以只重生該圖，或用備用方案。
- **備用方案 A（家具 18 格，6 欄 × 3 列）**：若 26 格不穩定，先生成家具圖。格位順序相同：第一列為正面六款（書桌、衣櫃、斗櫃、書櫃、鞋櫃、電視櫃），第二列為床頭櫃、廚櫃、置物架正面，再加書桌、衣櫃、斗櫃俯視，第三列為書櫃、鞋櫃、電視櫃、床頭櫃、廚櫃、置物架俯視。提示詞只需把主提示詞的「26 個物件」改為「18 個物件」，列數改為 3，並刪除 Row 4 與 Row 5 的內容。
- **備用方案 B（儲物容器 8 格，4 欄 × 2 列）**：第一列依序為抽屜、層板、收納箱、收納籃；第二列為文件盒、小盒子、吊掛區、門片置物格。尺寸建議 2048×1024（4:2）或 2:1。
- **切割後處理**：每個物件裁切時留少量透明邊距（貼緊物件即可）。正面圖保留原本比例（參考 `presets.json` 的 `aspect`），App 可接受任意尺寸。
- **不合格就重生**：有透視變形、出現文字、數字、網格線或物件互相碰到，請整張重生或改用備用方案。
- **風格一致**：所有圖務必在同一工具、同一對話（或同一 seed）內生成。

