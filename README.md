# EasyShow 🏗️ — 建材產品目錄網站

EasyShow 是一個專為建材行打造的**產品目錄展示網站**。管理者可以透過**無限層級分類**（類似資料夾概念）靈活組織產品，並在前台展示產品名稱與圖片。支援 LINE / 手機瀏覽，方便消費者與設計師隨時隨地瀏覽建材。

---

## ✨ 功能特色

### 前台
- **首頁** — Hero Banner、功能區塊（多元建材、搜尋、即將推出）、熱門產品推薦
- **分類樹瀏覽** — 左側 sidebar 以樹狀結構展開無限層級分類，點擊快速導航
- **全部分類頁** — 一覽所有分類層級
- **分類產品列表** — 水平產品卡片排列，支援**無限滾動**自動載入更多
- **產品詳情頁** — 大圖展示、多張照片切換、**Lightbox** 全螢幕檢視
- **產品搜尋** — 全域搜尋框，即時關鍵字比對產品名稱，空結果友善提示
- **關於頁** — 動態顯示後台設定的公司資訊
- **圖片懶加載** — LazyImage 元件（原生 `loading=lazy` + IntersectionObserver），skeleton 佔位 + fade-in 動畫
- **RWD 響應式** — 手機版 sidebar 覆蓋式抽屜、搜尋 overlay 全寬，適配瀏海與底部操作區

### 後台（需登入）
- **儀表板** — 統計摘要卡片（分類數/產品數/最大深度）、熱門產品 Top 10、近 7 日瀏覽趨勢圖
- **分類管理** — 無限層級 CRUD、拖曳排序、移動保護（避免移動到子孫分類）
- **產品管理** — CRUD、多張圖片上傳（第一張為主圖）、標籤管理（🔥 熱門 / 🏷️ 特價 / 🆕 新品）、關鍵字搜尋與分類過濾
- **網站設定** — 動態表單管理公司資訊（名稱、電話、地址、Email、營業時間等），支援多種欄位類型
- **瀏覽統計** — 自動追蹤產品瀏覽次數（visitor_id + session_id 雙重去重），後台統計顯示

### 產品標籤系統
- 🔥 **熱門** — 管理者手動標記
- 🏷️ **特價** — 管理者手動標記
- 🆕 **新品** — 自動計算（建立時間 < 30 天）
- 前台產品卡片顯示對應徽章

---

## 🧱 技術架構

| 項目             | 技術選擇                                              |
| ---------------- | ----------------------------------------------------- |
| **前端框架**     | React 18 + TypeScript + Vite                          |
| **路由**         | react-router-dom v6（巢狀路由 + OutletContext）        |
| **後端資料庫**   | PostgreSQL（透過 Supabase）                            |
| **API 客戶端**   | Supabase JS SDK（`@supabase/supabase-js`）             |
| **圖片儲存**     | Supabase Storage（透過 Vercel Serverless Function 代理上傳） |
| **圖片懶加載**   | 自訂 LazyImage 元件（原生 `loading=lazy` + IntersectionObserver） |
| **無限滾動**     | 自訂 `useInfiniteScroll` hook（IntersectionObserver + AbortController） |
| **瀏覽追蹤**     | 自訂 `useTrackView` hook（sessionStorage 去重 + 1s 延遲） |
| **CSS**          | 純 CSS（無框架），支援 RWD 響應式設計                  |
| **部屬平台**     | Vercel（前端 + Serverless Functions）                  |

---

## 🗂️ 專案結構

```
EasyShow/
├── api/                    # Vercel Serverless Functions
│   └── upload.ts           # 圖片上傳代理
├── docs/                   # 專案文件
│   ├── README.md           # 完整 User Story 文件
│   └── user-stories/       # 各 User Story 詳細說明
├── features/               # Gherkin BDD Feature 檔案
├── public/                 # 靜態資源
├── scripts/                # 輔助腳本
├── supabase/               # Supabase 設定
├── src/
│   ├── api/                # API 封裝（Supabase queries）
│   │   ├── auth.ts         # 認證相關
│   │   ├── categories.ts   # 分類 CRUD
│   │   ├── products.ts     # 產品 CRUD
│   │   ├── settings.ts     # 設定 CRUD
│   │   └── supabase.ts     # Supabase client 初始化
│   ├── components/         # 共用元件
│   │   ├── Layout.tsx      # 前台佈局（Header + Sidebar + Footer）
│   │   ├── AdminLayout.tsx # 後台佈局
│   │   ├── SearchBar.tsx   # 全域搜尋框
│   │   ├── SearchOverlay.tsx
│   │   ├── ProductCard.tsx # 產品卡片
│   │   ├── HorizontalProductCard.tsx
│   │   ├── LazyImage.tsx   # 圖片懶加載元件
│   │   ├── CategoryTree.tsx
│   │   ├── CategoryHierarchy.tsx
│   │   ├── Breadcrumb.tsx
│   │   ├── ProductBadge.tsx
│   │   └── ProductFormModal.tsx
│   ├── hooks/              # 自訂 Hooks
│   │   ├── useInfiniteScroll.ts
│   │   └── useTrackView.ts
│   ├── pages/              # 頁面元件
│   │   ├── HomePage.tsx
│   │   ├── AboutPage.tsx
│   │   ├── AllCategoriesPage.tsx
│   │   ├── CategoryPage.tsx
│   │   ├── ProductDetailPage.tsx
│   │   ├── SearchResultsPage.tsx
│   │   └── admin/          # 後台頁面
│   │       ├── LoginPage.tsx
│   │       ├── DashboardPage.tsx
│   │       ├── CategoriesPage.tsx
│   │       ├── ProductsPage.tsx
│   │       ├── ProductFormPage.tsx
│   │       └── SettingsPage.tsx
│   ├── types/              # TypeScript 型別
│   │   └── index.ts
│   ├── utils/              # 工具函式
│   ├── App.tsx             # 路由定義
│   ├── main.tsx            # 進入點
│   └── index.css           # 全域樣式
├── index.html
├── package.json
├── tsconfig.json
├── vite.config.ts
└── vercel.json
```

---

## 🚀 快速開始

### 環境需求

- Node.js 18+
- npm 或 pnpm
- Supabase 專案（PostgreSQL）

### 安裝

```bash
# 複製專案
git clone <repo-url>
cd EasyShow

# 安裝相依套件
npm install

# 複製環境變數（需填入你的 Supabase 專案資訊）
cp .env.example .env
```

### 環境變數

在 `.env` 中設定：

```env
VITE_SUPABASE_URL=你的 Supabase URL
VITE_SUPABASE_ANON_KEY=你的 Supabase anon key
```

### 開發

```bash
npm run dev
```

開啟 http://localhost:5173 即可看到前台頁面。

### 建置

```bash
npm run build
```

產出檔案在 `dist/` 目錄。

---

## 📦 部屬

專案已設定好 Vercel 部屬：

```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

1. 將專案推送到 GitHub
2. 在 [Vercel](https://vercel.com) 匯入專案
3. 設定環境變數 `VITE_SUPABASE_URL` 與 `VITE_SUPABASE_ANON_KEY`
4. 部屬完成

---

## 📖 文件

- [`docs/README.md`](docs/README.md) — 完整 User Story 文件（願景、範圍界定、Epic、使用情境、驗收標準、技術架構）
- `features/*.feature` — Gherkin BDD 測試腳本，對應各 User Story

### User Stories

| ID   | 功能                 | 優先級 |
|------|----------------------|--------|
| US-01 | 產品關鍵字搜尋       | P0     |
| US-02 | 前台首頁與分類瀏覽   | P0     |
| US-03 | 產品列表與詳情頁     | P0     |
| US-04 | 後台分類管理         | P0     |
| US-05 | 後台產品管理         | P0     |
| US-06 | 後台儀表板           | P1     |
| US-07 | 後台設定與關於頁     | P2     |
| US-10 | 圖片懶加載           | P0     |
| US-11 | 無限滾動             | P1     |
| US-20 | 產品標籤             | P1     |
| US-21 | 瀏覽次數統計         | P1     |

---

## 🗺️ 未來規劃

- 產品規格欄位（尺寸、材質、顏色等）
- 批次匯入 Excel
- 詢價表單
- 會員 / 我的最愛
- 多語系
- 進階篩選（價格、規格）
- 圖片 CDN 自動調整尺寸
- DOM 虛擬化（react-window）
- Google Analytics 整合
- 資料匯出報表
- 多使用者權限管理

---

## 📄 授權

MIT
