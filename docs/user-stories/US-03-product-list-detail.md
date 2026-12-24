# User Story：產品列表與詳情頁

## 📌 基本資訊

| 欄位 | 內容 |
|------|------|
| **故事 ID** | US-03 |
| **建立日期** | 2026-07-21 |
| **對應專案** | EasyShow（建材產品目錄網站） |
| **標籤** | `前台` `產品` `詳情` `圖庫` |

---

## 🎯 User Story

**As a** 前台瀏覽訪客（消費者／設計師／工班）
**I want** 在分類頁看到產品卡片列表，點擊後進入詳情頁查看大圖、多張照片切換與放大檢視
**So that** 我可以仔細查看產品外觀與細節，判斷是否符合需求

---

## 📐 技術脈絡

- 分類頁（`CategoryPage.tsx`）展示特定分類下的產品，採用 Major → Mid → Small 三層階層
- Small 層級使用 `HorizontalProductCard` 水平捲動列表展示產品卡片
- 產品卡片（`ProductCard.tsx`）顯示：產品名稱、第一張縮圖、分類名稱、標籤徽章
- 詳情頁（`ProductDetailPage.tsx`）顯示：產品名稱、描述、圖片輪播、lightbox 放大檢視
- 麵包屑（`Breadcrumb.tsx`）顯示完整瀏覽路徑
- `useTrackView` hook 在進入詳情頁 1 秒後自動記錄瀏覽
- API：`fetchProductsByCategory()`、`fetchProductWithImages()`、`fetchAncestors()`

---

## ✅ 驗收條件（Acceptance Criteria）

### AC-01：分類頁產品卡片列表
**Given** 我在某個分類頁 `/category/:id`
**When** 頁面載入完成
**Then** 我看到該分類下的產品以卡片模式陳列
**And** 每張卡片顯示：產品圖片（第一張縮圖）、產品名稱、所屬分類名稱
**And** 若有標籤徽章，顯示在卡片右上角

### AC-02：產品卡片可點擊進入詳情頁
**Given** 我在分類頁看到產品卡片
**When** 我點擊某張產品卡片
**Then** 系統導航至 `/product/:id` 產品詳情頁

### AC-03：產品詳情頁顯示完整資訊
**Given** 我進入產品詳情頁
**When** 頁面載入完成
**Then** 我看到產品名稱（大字顯示）、產品描述（若有）、產品圖片（大尺寸展示）
**And** 頁面頂部有麵包屑導航，顯示完整分類路徑

### AC-04：多張圖片切換
**Given** 該產品有多張圖片
**When** 詳情頁載入完成
**Then** 主圖顯示第一張圖片
**And** 下方顯示縮圖列表，當前顯示的縮圖有 active 標記
**When** 我點擊第二張縮圖
**Then** 主圖切換為第二張圖片

### AC-05：圖片放大檢視（Lightbox）
**Given** 我在產品詳情頁
**When** 我點擊主圖
**Then** 全螢幕 lightbox 開啟，以最大尺寸顯示圖片
**And** 背景內容變暗
**And** 若有多張圖片，可透過左右箭頭切換
**And** 顯示當前圖片序號（如「2 / 5」）
**When** 我點擊 lightbox 背景或關閉按鈕
**Then** lightbox 關閉

### AC-06：麵包屑導航
**Given** 我在分類頁或產品詳情頁
**When** 頁面載入完成
**Then** 我看到麵包屑導航，格式為「首頁 > 分類A > 分類B > ... > 當前頁面」
**And** 每一層級可點擊返回（當前頁面除外）

### AC-07：返回列表按鈕
**Given** 我在產品詳情頁
**When** 頁面載入完成
**Then** 我看到「← 返回列表」按鈕
**When** 我點擊該按鈕
**Then** 返回上一頁

---

## ⚠️ 邊界案例（Edge Cases）

| 編號 | 情境 | 預期行為 |
|------|------|---------|
| EC-01 | 產品沒有任何圖片 | 顯示「暫無圖片」替代文字，不顯示縮圖區 |
| EC-02 | 產品圖片 URL 失效 | 顯示「圖片無法載入」佔位圖，不影響其他圖片 |
| EC-03 | 分類下沒有任何產品 | 顯示「此分類尚無產品」提示 |
| EC-04 | 不存在的產品 ID | 顯示「找不到此產品」錯誤頁面 |
| EC-05 | 產品圖片僅 1 張 | 不顯示縮圖切換區，lightbox 無左右箭頭 |
| EC-06 | 圖片加載緩慢（Slow 3G） | 顯示 skeleton 佔位動畫，載入後 fade-in |
| EC-07 | 手機版 lightbox 操作 | 支援滑動切換圖片（touch swipe） |

---

## ⚡ 非功能性需求（NFR）

| 類別 | 需求描述 | 驗收標準 |
|------|---------|---------|
| 效能 | 詳情頁 LCP | ≤ 2.5 秒（主圖載入） |
| 可用性 | 圖片載入不造成 CLS | 圖片容器設定 aspect-ratio，載入前後不跳動 |
| 可用性 | 鍵盤操作 | Lightbox 支援 Esc 關閉、左右方向鍵切換 |
| 可近用性 | 圖片 alt 文字 | 所有產品圖片包含有意義的 alt（產品名稱） |
| 可近用性 | Lightbox 焦點管理 | 開啟 lightbox 時焦點移至內部，關閉後返回觸發按鈕 |

---

## 🔗 依賴條件（Dependencies）

| 依賴項目 | 說明 | 狀態 |
|---------|------|------|
| `fetchProductWithImages()` API | 回傳產品資料 + 所有圖片 | ✅ 已存在 |
| `fetchProductsByCategory()` API | 回傳分類下產品列表 | ✅ 已存在 |
| `fetchAncestors()` API | 回傳分類祖先鏈（含自身） | ✅ 已存在 |
| `ProductCard` 元件 | 產品卡片渲染 | ✅ 已存在 |
| `HorizontalProductCard` 元件 | 水平捲動產品列 | ✅ 已存在 |
| `Breadcrumb` 元件 | 麵包屑導航 | ✅ 已存在 |
| `LazyImage` 元件 | 圖片懶加載 | ✅ 已存在 |
| `useTrackView` hook | 瀏覽次數追蹤 | ✅ 已存在 |

---

## 🏷 優先級與複雜度

| 項目 | 評級 | 說明 |
|------|------|------|
| **MoSCoW 優先級** | 🟢 **Must** | 產品展示是網站核心功能 |
| **T-shirt Size** | **M** | 包含分類頁、詳情頁、圖庫、lightbox 等多個元件 |
| **預估工時** | **3-5 人天** | 產品卡片 0.5d + 分類頁 1d + 詳情頁 1.5d + lightbox 1d + 測試 0.5d |

---

## 🧪 測試情境建議（Test Scenarios）

| 測試案例 | 類型 | 說明 |
|---------|------|------|
| 分類頁顯示產品卡片 | Happy Path | 卡片資訊完整，點擊可導航 |
| 詳情頁多張圖片切換 | Integration | 縮圖點擊切換主圖 |
| Lightbox 開啟/關閉 | Integration | 全螢幕檢視與關閉 |
| 產品無圖片 | Edge Case | 顯示「暫無圖片」 |
| 麵包屑導航正確性 | Navigation | 每一層級路徑與 URL 一致 |
| 手機版水平捲動 | Responsive | 觸控滑動流暢 |

---

## 📝 實作建議

1. **圖片載入策略**：主圖使用 `eager` 優先載入，縮圖使用 `lazy` 延遲載入
2. **Lightbox 實作**：使用 React portal 渲染至 `document.body`，避免 CSS `overflow: hidden` 衝突
3. **水平捲動**：桌面版使用滑鼠滾輪 + 左右箭頭，手機版支援觸控滑動（CSS `overflow-x: auto` + `scroll-snap`）
4. **快取策略**：產品詳情資料可在 `sessionStorage` 中快取，返回時不需重新請求
5. **錯誤處理**：所有 API 請求包含 try-catch，顯示友善錯誤訊息而非白頁
