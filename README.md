# 東西在哪（Where Is It）

用來記錄「東西放在哪裡」的網頁 App（PWA）。手機可以「加入主畫面」當成 App 使用，也可以離線使用。

## 功能

- **房間**：每個房間有「平面圖」和「北／東／南／西面牆」5 個視角，可以上傳照片或手繪平面圖，沒有圖片就用格線。
- **容器**：在房間裡新增櫃子、桌子（父容器），拍照後點一下圖面就能放到平面圖或牆面上的位置。
- **子容器**：進入容器後按「畫子容器」，在照片上拖曳畫框（例如抽屜、層板）。子容器可以再往下分層，沒有自己的照片時會自動放大顯示父容器照片中的那一塊。
- **物品**：可以放在任何一層容器中，並加上備註和照片。
- **搜尋定位**：搜尋後最上方會顯示路徑（例如：臥室 › 書桌 › 抽屜(左上) › 剪刀）。畫面會先顯示平面圖，閃爍的標記就是目標容器，點進去後，閃爍的框是下一層，一層層點下去就找得到。
- **搬移**：在左側目錄把物品或容器拖曳到其他容器（也可以拖到照片上的框或平面圖上的標記）。手機請按「移動到…」選擇目的地。
- **即時同步**：建立「共享空間」後，把邀請連結或邀請碼傳給家人。之後任何人新增、搬移、刪除物品，其他人的畫面都會即時更新（右上角綠點代表已同步）。離線時照常使用，恢復連線後會自動補傳。
- **檔案備份**：不設定同步也能用；「同步 → 檔案備份／匯入」可以匯出或匯入 `.json` 檔。

資料會先存在裝置上的 IndexedDB（可離線使用），開啟同步後再上傳到你自己的 Supabase 專案。照片會自動壓縮。

## 免費部署（三選一，都不用錢）

網站本身就是這個資料夾的靜態檔案；同步用的資料則放在 Supabase（見下一節）。

### A. GitHub Pages（推薦）
1. 在 GitHub 建一個新的 repository（例如 `where-is-it`），把這個資料夾內的檔案全部上傳。
2. 到 repository 的 **Settings → Pages**，Source 選 `Deploy from a branch`，Branch 選 `main`，資料夾選 `/ (root)`，按 Save。
3. 約一分鐘後就能在 `https://<你的帳號>.github.io/where-is-it/` 打開。

### B. Cloudflare Pages / Netlify
登入後選「上傳資料夾」（Netlify Drop：把資料夾拖進 app.netlify.com/drop），馬上就會拿到一個 https 網址。

### C. 只在自己電腦用
直接用瀏覽器打開 `index.html` 也能用（但不能離線安裝成 App）。

> 必須是 **https** 網址，手機才能「加入主畫面」並離線使用。

## 設定即時同步（Supabase 免費方案，約 10 分鐘）

1. 到 https://supabase.com 註冊並按 **New project**（選 Free，地區選 Tokyo 或 Singapore 比較快）。
2. 左側 **SQL Editor → New query**，貼上 `supabase/schema.sql` 的全部內容，按 **Run**。
3. 左側 **Authentication → Sign In / Providers**，打開 **Allow anonymous sign-ins**，然後儲存。（家人不用註冊帳號，有邀請碼就能加入。）
4. 左側 **Project Settings → API**，複製 **Project URL** 和 **anon public** key。
5. 把這兩個值填進 `config.js` 再部署（家人打開就能用）；也可以不改檔案，在 App 裡按「同步」貼上。
6. 在 App 按右上角「同步 → 建立新的共享空間」，再按「邀請家人」，把連結傳出去。

免費方案的限制：資料庫 500 MB、照片空間 1 GB，一般家庭用不完。**連續 7 天沒有人使用，專案會被暫停**，到 Supabase 後台按 Restore 就會恢復，資料不會遺失。

> anon key 是設計來放在前端的公開金鑰，資料由 `schema.sql` 裡的權限規則保護：只有空間成員能讀寫該空間的資料與照片。邀請碼等於鑰匙，請只傳給家人。

## 安裝到手機
- iPhone（Safari）：分享 → 加入主畫面
- Android（Chrome）：選單 → 安裝應用程式（Chrome 會自動產生真正的 Android App，會出現在應用程式清單）

### 想要 APK 檔？
1. 先完成上面的部署，取得 https 網址。
2. 到 https://www.pwabuilder.com 輸入網址 → **Package for stores → Android** → Download。
3. 下載的壓縮檔裡有 `.apk`，傳到手機安裝即可（需要允許「安裝未知來源的應用程式」）。不必上架，也不用付費。

App 的內容仍然來自你的網址，所以之後改網站，APK 也會自動更新。

## 之後可以擴充
- **AR 導航**：可以用 WebXR（Android Chrome）或 8th Wall／AR.js 實作，在相機畫面上指出容器方向；iPhone Safari 對 WebXR 支援有限，需要另外評估。

## 檔案
| 檔案 | 用途 |
|---|---|
| `index.html` | 整個 App（HTML、CSS、JS 都在這裡） |
| `manifest.json` | PWA 設定（名稱、圖示） |
| `sw.js` | 離線快取 |
| `config.js` | Supabase 連線設定（填 URL 和 anon key） |
| `vendor/supabase.js` | Supabase 用戶端函式庫 v2.119.2（已內建，可離線使用） |
| `supabase/schema.sql` | 資料庫、權限與照片空間設定 |
| `icon.svg`、`icon-192.png`、`icon-512.png` | App 圖示 |
