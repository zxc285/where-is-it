# 預設圖示 AI 生圖提示詞（插畫風）

本文件提供給「東西在哪」App 的預設容器圖示（共 17 種預設、26 張圖）使用。每張圖都有一段可直接貼到其他圖像生成 AI 的英文提示詞。

## 用途與使用方式

- **front（正面圖）**：進入容器時當作照片顯示，使用者可在上面畫出子容器（抽屜、層板、收納箱等）的框。所以要求正投影、各抽屜／門片／層板之間留有明顯縫隙。
- **top（俯視圖）**：擺放在房間平面圖上，是建築平面圖的家具符號風格，要簡單、縮小後也看得懂。
- **工具建議**：Midjourney、ChatGPT／DALL·E 圖像功能、Gemini、Stable Diffusion 等皆可。英文提示詞是通用版；Midjourney 另有一段參數版（每節的第二個程式碼區塊）。
- **一致性**：所有圖請在同一工具、同一個對話（或同一 seed）中生成，並每張都貼上下方的「共用風格區塊」，風格會比較統一。
- **尺寸**：以長邊 1024 px 依 `aspect` 換算，各節已列出。若工具只接受固定尺寸，可就近選用再裁切成比例。
- 每節的「檔名」就是最後應存放的路徑，請照此命名。

## 共用風格區塊（Shared style）

每張提示詞都已包含以下內容，你也可以單獨拿來調整：

```
flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background, perfectly orthographic with no perspective distortion. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground.
```

**負面提示（Negative prompt / Avoid）**：

```
photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object
```

Midjourney 不支援獨立的負面欄位時，改用參數 `--no text, photo, 3d`。

## 視角規則

**front 視角**（會直接加在提示詞中）：

```
straight-on orthographic front elevation at eye level, no perspective distortion; doors, drawers and shelves clearly separated by thin visible gaps so each compartment reads as a separate part
```

**top 視角**（會直接加在提示詞中）：

```
straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size
```

## 尺寸與比例總表

| 預設 id | 名稱 | 角色 | 視角 | aspect | 像素尺寸（長邊 1024） | Midjourney `--ar` |
|---|---|---|---|---|---|---|
| desk | 書桌 | 父容器 | front / top | 4:3 | 1024×768 | 4:3 |
| wardrobe | 衣櫃 | 父容器 | front / top | 3:4 | 768×1024 | 3:4 |
| dresser | 斗櫃 | 父容器 | front / top | 1:1 | 1024×1024 | 1:1 |
| bookshelf | 書櫃 | 父容器 | front / top | 3:4 | 768×1024 | 3:4 |
| shoe-cabinet | 鞋櫃 | 父容器 | front / top | 1:1 | 1024×1024 | 1:1 |
| tv-stand | 電視櫃 | 父容器 | front / top | 2:1 | 1024×512 | 2:1 |
| nightstand | 床頭櫃 | 父容器 | front / top | 3:4 | 768×1024 | 3:4 |
| kitchen-cabinet | 廚櫃 | 父容器 | front / top | 4:3 | 1024×768 | 4:3 |
| rack | 置物架 | 父容器 | front / top | 3:4 | 768×1024 | 3:4 |
| drawer | 抽屜 | 子容器 | front | 3:1 | 1024×341 | 3:1 |
| shelf | 層板 | 子容器 | front | 4:1 | 1024×256 | 4:1 |
| storage-box | 收納箱 | 子容器 | front | 4:3 | 1024×768 | 4:3 |
| basket | 收納籃 | 子容器 | front | 3:2 | 1024×683 | 3:2 |
| file-box | 文件盒 | 子容器 | front | 2:3 | 683×1024 | 2:3 |
| small-box | 小盒子 | 子容器 | front | 1:1 | 1024×1024 | 1:1 |
| hanging-rod | 吊掛區 | 子容器 | front | 2:1 | 1024×512 | 2:1 |
| door-bin | 門片置物格 | 子容器 | front | 3:1 | 1024×341 | 3:1 |

> 3:1 的比例長邊 1024 時短邊為 341.33，取 341 即可（若工具要求 8 或 64 的倍數，可取 340 或 320，誤差可忽略）。

## 一、父容器（front + top）

## 書桌、衣櫃、斗櫃、書櫃、鞋櫃、電視櫃、床頭櫃、廚櫃、置物架

### desk — 書桌（front）

- 檔名：`presets/front/desk.png`
- 尺寸：1024×768（4:3）

```
A writing desk, front view: a flat light-wood tabletop, a left pedestal with two stacked drawers, a wide center drawer under the top, slim legs on the right with open knee space underneath. Straight-on orthographic front elevation at eye level, no perspective distortion; drawers and pedestal clearly separated by thin visible gaps. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A writing desk, front view, left pedestal with two drawers, wide center drawer, slim legs, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 4:3 --style raw --no text, photo, 3d
```

### desk — 書桌（top）

- 檔名：`presets/top/desk.png`
- 尺寸：1024×768（4:3）

```
A writing desk seen from above: a rectangular tabletop outline with a small rectangular pedestal block along the left side, marked by two faint horizontal drawer lines. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A writing desk plan from above, rectangular tabletop with small pedestal block and two faint drawer lines, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 4:3 --style raw --no text, photo, 3d
```

### wardrobe — 衣櫃（front）

- 檔名：`presets/front/wardrobe.png`
- 尺寸：768×1024（3:4）

```
A two-door wardrobe shown with both doors swung fully open: on the left side a horizontal hanging rod with three simple hangers, on the right side four stacked open shelves, minimal interior, the frame and door edges clearly visible with thin gaps. Straight-on orthographic front elevation at eye level, no perspective distortion; doors, rod section and shelves clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A two-door wardrobe with both doors open, hanging rod with three hangers on the left, four open shelves on the right, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:4 --style raw --no text, photo, 3d
```

### wardrobe — 衣櫃（top）

- 檔名：`presets/top/wardrobe.png`
- 尺寸：768×1024（3:4）

```
A wardrobe seen from above: a tall rectangular outline with two door panels, each door shown with a thin dashed door-swing arc, minimal detail. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A wardrobe plan from above, tall rectangle with two door panels and thin dashed door-swing arcs, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 3:4 --style raw --no text, photo, 3d
```

### dresser — 斗櫃（front）

- 檔名：`presets/front/dresser.png`
- 尺寸：1024×1024（1:1）

```
A chest of four drawers: four equal stacked drawers with small round knobs, a slim wooden frame and short feet, the drawers separated by thin visible gaps. Straight-on orthographic front elevation at eye level, no perspective distortion; each drawer clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A chest of four drawers with small round knobs and short feet, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 1:1 --style raw --no text, photo, 3d
```

### dresser — 斗櫃（top）

- 檔名：`presets/top/dresser.png`
- 尺寸：1024×1024（1:1）

```
A chest of drawers seen from above: a square outline with a single inner rectangle inset to suggest the top surface, plus faint drawer divider lines. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A chest of drawers plan from above, square outline with inner rectangle and faint drawer lines, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 1:1 --style raw --no text, photo, 3d
```

### bookshelf — 書櫃（front）

- 檔名：`presets/front/bookshelf.png`
- 尺寸：768×1024（3:4）

```
An open bookshelf with no doors: a rectangular wooden frame with four open compartments, each compartment holding two or three simple book spines, the shelf boards clearly visible as separate parts. Straight-on orthographic front elevation at eye level, no perspective distortion; compartments clearly separated by thin visible gaps. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
An open bookshelf with four compartments and simple book spines, shelf boards visible, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:4 --style raw --no text, photo, 3d
```

### bookshelf — 書櫃（top）

- 檔名：`presets/top/bookshelf.png`
- 尺寸：768×1024（3:4）

```
A bookshelf seen from above: a tall rectangular outline with thin horizontal lines suggesting the shelf boards, minimal detail. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A bookshelf plan from above, tall rectangle with thin horizontal shelf lines, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 3:4 --style raw --no text, photo, 3d
```

### shoe-cabinet — 鞋櫃（front）

- 檔名：`presets/front/shoe-cabinet.png`
- 尺寸：1024×1024（1:1）

```
A low shoe cabinet with two doors open outward, the interior showing three flat shelves with two or three simple shoe silhouettes, the door edges and the gap between the doors clearly visible. Straight-on orthographic front elevation at eye level, no perspective distortion; doors and shelves clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A low shoe cabinet with two open doors, three shelves with simple shoe silhouettes inside, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 1:1 --style raw --no text, photo, 3d
```

### shoe-cabinet — 鞋櫃（top）

- 檔名：`presets/top/shoe-cabinet.png`
- 尺寸：1024×1024（1:1）

```
A shoe cabinet seen from above: a square outline with a thin shallow rectangle inset to suggest the depth, and one door-swing arc. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A shoe cabinet plan from above, square outline with inset rectangle and one door-swing arc, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 1:1 --style raw --no text, photo, 3d
```

### tv-stand — 電視櫃（front）

- 檔名：`presets/front/tv-stand.png`
- 尺寸：1024×512（2:1）

```
A low, wide TV stand, front view: two doors at the left and right ends, a center section with two open cubbies above a row of three drawers across the bottom, all parts separated by thin visible gaps. Straight-on orthographic front elevation at eye level, no perspective distortion; doors, cubbies and drawers clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A low wide TV stand, two side doors, center with two open cubbies and three drawers below, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 2:1 --style raw --no text, photo, 3d
```

### tv-stand — 電視櫃（top）

- 檔名：`presets/top/tv-stand.png`
- 尺寸：1024×512（2:1）

```
A TV stand seen from above: a long thin rectangle outline with a thin inner line suggesting the cubby divisions, minimal detail. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A TV stand plan from above, long thin rectangle with inner divisions, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 2:1 --style raw --no text, photo, 3d
```

### nightstand — 床頭櫃（front）

- 檔名：`presets/front/nightstand.png`
- 尺寸：768×1024（3:4）

```
A bedside table, front view: one small drawer at the top, a cabinet with one door beneath, slim tapered legs, all parts separated by visible thin gaps. Straight-on orthographic front elevation at eye level, no perspective distortion; drawer and door clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A bedside table, one top drawer, one cabinet door, slim tapered legs, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:4 --style raw --no text, photo, 3d
```

### nightstand — 床頭櫃（top）

- 檔名：`presets/top/nightstand.png`
- 尺寸：768×1024（3:4）

```
A bedside table seen from above: a small rectangular outline with a single inner line for the drawer and one door-swing arc. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A bedside table plan from above, small rectangle with drawer line and one door-swing arc, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 3:4 --style raw --no text, photo, 3d
```

### kitchen-cabinet — 廚櫃（front）

- 檔名：`presets/front/kitchen-cabinet.png`
- 尺寸：1024×768（4:3）

```
A kitchen base cabinet, front view: one top drawer across the full width, two lower closed doors with a visible gap between them, simple round handles, and a thin countertop line on top. Straight-on orthographic front elevation at eye level, no perspective distortion; drawer and doors clearly separated by thin visible gaps. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A kitchen base cabinet, top drawer, two lower closed doors with gap, round handles, countertop line, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 4:3 --style raw --no text, photo, 3d
```

### kitchen-cabinet — 廚櫃（top）

- 檔名：`presets/top/kitchen-cabinet.png`
- 尺寸：1024×768（4:3）

```
A kitchen base cabinet seen from above: a wide rectangle outline with two thin door divisions and a thin countertop outline, minimal detail. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A kitchen base cabinet plan from above, wide rectangle with two door divisions and countertop outline, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 4:3 --style raw --no text, photo, 3d
```

### rack — 置物架（front）

- 檔名：`presets/front/rack.png`
- 尺寸：768×1024（3:4）

```
An open storage rack, front view: a rectangular metal-and-wood frame with four open shelves, no doors, the shelf boards clearly visible as separate parts, with only a few simple objects on the shelves. Straight-on orthographic front elevation at eye level, no perspective distortion; shelves clearly separated by visible gaps. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
An open storage rack, rectangular frame, four open shelves, few simple objects, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:4 --style raw --no text, photo, 3d
```

### rack — 置物架（top）

- 檔名：`presets/top/rack.png`
- 尺寸：768×1024（3:4）

```
An open shelving rack seen from above: a rectangle outline with a grid of thin parallel lines suggesting the shelves, minimal. Straight-down orthographic top view (bird's-eye floor-plan symbol, like an architectural furniture plan), no perspective, simple readable silhouette with minimal interior detail, readable at small size. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
An open shelving rack plan from above, rectangle with grid of thin parallel shelf lines, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, top-down orthographic floor-plan symbol --ar 3:4 --style raw --no text, photo, 3d
```

## 二、子容器（front only）

## 抽屜、層板、收納箱、收納籃、文件盒、小盒子、吊掛區、門片置物格

### drawer — 抽屜（front）

- 檔名：`presets/front/drawer.png`
- 尺寸：1024×341（3:1）

```
A single drawer front pulled out flat toward the viewer: a rectangular light-wood drawer face with a thin frame and one round handle centered, no interior visible beyond a thin edge. Straight-on orthographic front elevation at eye level, no perspective distortion; the drawer face clearly separated from its frame by a thin visible gap. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A single drawer front with a thin frame and one round handle, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:1 --style raw --no text, photo, 3d
```

### shelf — 層板（front）

- 檔名：`presets/front/shelf.png`
- 尺寸：1024×256（4:1）

```
A single empty shelf compartment seen from the front: a flat rectangular shelf board at the bottom with thin side walls, completely empty, minimal and clean. Straight-on orthographic front elevation at eye level, no perspective distortion; the shelf board clearly separated from the walls. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A single empty shelf compartment, flat shelf board with thin side walls, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 4:1 --style raw --no text, photo, 3d
```

### storage-box — 收納箱（front）

- 檔名：`presets/front/storage-box.png`
- 尺寸：1024×768（4:3）

```
A closed storage box with a lid, front view: a rounded-rectangle body with a slightly thicker lid band on top and a simple handle cutout on the front, in muted slate blue or off-white. Straight-on orthographic front elevation at eye level, no perspective distortion; lid and body clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A closed storage box with lid band and handle cutout, muted slate blue, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette, off-white, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 4:3 --style raw --no text, photo, 3d
```

### basket — 收納籃（front）

- 檔名：`presets/front/basket.png`
- 尺寸：1024×683（3:2）

```
An empty woven wicker storage basket, front view: a rounded trapezoid body with a simple visible weave pattern drawn in thin lines and a rounded rim at the top, open and empty. Straight-on orthographic front elevation at eye level, no perspective distortion; rim and body clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
An empty woven wicker storage basket, rounded trapezoid body, thin weave lines, rounded rim, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:2 --style raw --no text, photo, 3d
```

### file-box — 文件盒（front）

- 檔名：`presets/front/file-box.png`
- 尺寸：683×1024（2:3）

```
An upright file box, front view: a tall portrait rectangle with a lid line at the top, a blank label area with no text, and a slim handle cutout, closed. Straight-on orthographic front elevation at eye level, no perspective distortion; lid and body clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
An upright file box, tall portrait, lid line, blank label area, slim handle cutout, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 2:3 --style raw --no text, photo, 3d
```

### small-box — 小盒子（front）

- 檔名：`presets/front/small-box.png`
- 尺寸：1024×1024（1:1）

```
A small square cardboard-style box with a lid, front view: a simple flat square body with a subtle fold line and a lid band, closed, no label. Straight-on orthographic front elevation at eye level, no perspective distortion; lid and body clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A small square cardboard-style box with lid band and subtle fold line, closed, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 1:1 --style raw --no text, photo, 3d
```

### hanging-rod — 吊掛區（front）

- 檔名：`presets/front/hanging-rod.png`
- 尺寸：1024×512（2:1）

```
A hanging-rod section, front view: a horizontal rod supported by two simple side brackets, with three simple coat hangers hanging from it, minimal and clear, no clothes. Straight-on orthographic front elevation at eye level, no perspective distortion; rod, brackets and hangers clearly separated. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A hanging rod section with two side brackets and three simple coat hangers, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 2:1 --style raw --no text, photo, 3d
```

### door-bin — 門片置物格（front）

- 檔名：`presets/front/door-bin.png`
- 尺寸：1024×341（3:1）

```
A cabinet-door storage bin strip, like a refrigerator door bin: three shallow open bins in a row mounted on a flat panel, simple rounded bin shapes, empty, front view. Straight-on orthographic front elevation at eye level, no perspective distortion; each bin clearly separated by a thin visible gap. Flat soft vector-like hand-drawn illustration style, clean consistent outlines, subtle soft shading, warm but clean palette of light wood tones, off-white, muted slate blue and a soft yellow accent. A single isolated object, centered, filling about 90% of the canvas, plain pure white or transparent background. No text, no letters, no numbers, no logos, no people, no hands, no clutter, no room or floor scene, no cast shadow on the ground. Avoid: photorealistic, 3D render, perspective, text, letters, numbers, watermark, logo, shadows on floor, background scene, people, hands, clutter, blur, cropped object.
```

Midjourney 版：

```
A cabinet-door storage bin strip, three shallow empty open bins on a flat panel, flat soft vector-like hand-drawn illustration, clean outlines, subtle shading, warm palette of light wood, off-white, muted slate blue, soft yellow accent, isolated centered object filling 90% of canvas, plain white background, orthographic front elevation --ar 3:1 --style raw --no text, photo, 3d
```

## 完成檢查清單

1. **生成**：所有圖請在同一工具、同一對話（或同一 seed）中依序產生，減少風格差異。
2. **背景**：優先存成透明背景 PNG；工具不支援透明背景時，使用純白背景即可。
3. **尺寸**：依各節的像素尺寸生成或裁切，比例要與 `aspect` 一致。
4. **檔名與資料夾**：
   - front 圖存到 `presets/front/<id>.png`（共 17 張中的 17 個 front 檔案：9 個父容器 + 8 個子容器）
   - top 圖存到 `presets/top/<id>.png`（共 9 張，皆為父容器）
   - 檔名必須是上表的 id，全部小寫、用連字號。
5. **瑕疵檢查**：若某張圖有透視變形、出現文字、數字或 logo，請重新生成該張，不要硬用。
6. **接上 App**：把 App 的 `presets/presets.json` 中 `"ext": "svg"` 改為 `"ext": "png"`（目前 App 內是同名的 SVG 占位圖）。
7. **提交**：完成後再 commit 這些圖片與 `presets.json` 的修改。
