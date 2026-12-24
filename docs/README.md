# 建材行產品目錄網站 - 完整 User Story 文件

## 一、專案願景

為建材行建立一個**產品目錄展示網站**，核心目標是讓管理者能夠透過**無限層級的分類**（類似資料夾概念）組織產品，並在前台展示**產品名稱與圖片**。專案已從 MVP 階段持續演進，逐步加入搜尋、圖片懶加載、無限滾動、產品標籤、瀏覽統計等功能。

---

## 二、當前範圍界定

| 已實作功能                        | 暫未實作                              |
| --------------------------------- | ------------------------------------- |
| ✅ 產品名稱 + 圖片展示             | ❌ 產品規格欄位（尺寸/材質/顏色等）    |
| ✅ 無限層級分類（資料夾概念）      | ❌ 批次匯入 Excel                      |
| ✅ 後台上傳產品照片                | ❌ 庫存管理                            |
| ✅ 後台無限層級分類管理（含拖曳）  | ❌ LIFF 進階整合                       |
| ✅ LINE / 手機瀏覽適配（RWD）      | ❌ 詢價表單                            |
| ✅ 前台瀏覽分類樹                  | ❌ 會員/我的最愛                       |
| ✅ 產品詳情頁（名稱+圖片+Lightbox）| ❌ 多語系                              |
| ✅ 產品關鍵字搜尋                  | ❌ 進階篩選（價格/規格）               |
| ✅ 圖片懶加載（LazyImage）         | ❌ 圖片 CDN 自動調整尺寸               |
| ✅ 分類頁無限滾動                  | ❌ DOM 虛擬化（react-window）          |
| ✅ 熱門產品 / 新品標籤             | ❌ 自訂標籤（管理者輸入）              |
| ✅ 產品瀏覽次數統計                | ❌ Google Analytics 整合               |
| ✅ 後台儀表板（Top 10 + 趨勢圖）   | ❌ 資料匯出報表                        |
| ✅ 後台網站設定（公司資訊）        | ❌ 多使用者權限管理                    |

---

## 三、目標用戶

| 用戶角色     | 說明                                       |
| ------------ | ------------------------------------------ |
| 建材行管理者 | 建立分類架構、上傳產品名稱與照片、檢視統計 |
| 消費者/設計師/工班 | 瀏覽分類、搜尋產品、查看詳情         |

---

## 四、Epic 概覽

| Epic             | 說明                              | 涵蓋 User Story                  |
| ---------------- | --------------------------------- | -------------------------------- |
| E1 前台瀏覽      | 顧客瀏覽分類樹、產品列表與詳情    | US-01 ~ US-03, US-10 ~ US-11     |
| E2 後台管理      | 管理者管理分類、產品、設定        | US-04 ~ US-07                    |
| E3 前台搜尋      | 產品關鍵字搜尋與結果展示          | US-01                            |
| E4 行銷與標籤    | 熱門產品、新品標籤與推薦區塊      | US-20                            |
| E5 統計與分析    | 瀏覽次數追蹤、儀表板趨勢          | US-21, US-06                     |
| E6 效能優化      | 圖片懶加載、無限滾動等效能改善    | US-10, US-11                     |

---

## 五、User Stories（完整列表）

每個 User Story 的完整說明請參閱 `docs/user-stories/` 底下的對應檔案。

| ID   | 名稱                   | 說明                                        | 優先級 | 文件連結 |
|------|------------------------|---------------------------------------------|--------|----------|
| US-01 | 產品關鍵字搜尋         | 前台輸入關鍵字搜尋產品名稱                  | P0     | [📄](user-stories/US-01-product-search.md) |
| US-02 | 前台首頁與分類瀏覽     | Hero Banner、分類樹、熱門產品、全部分類頁   | P0     | [📄](user-stories/US-02-homepage-category-browse.md) |
| US-03 | 產品列表與詳情頁       | 產品卡片、詳情頁、圖庫切換、Lightbox        | P0     | [📄](user-stories/US-03-product-list-detail.md) |
| US-04 | 後台分類管理           | 無限層級 CRUD、拖曳排序、移動保護           | P0     | [📄](user-stories/US-04-admin-category-management.md) |
| US-05 | 後台產品管理           | CRUD、圖片上傳、標籤管理、搜尋過濾          | P0     | [📄](user-stories/US-05-admin-product-management.md) |
| US-06 | 後台儀表板             | 統計摘要、熱門 Top 10、瀏覽趨勢圖           | P1     | [📄](user-stories/US-06-admin-dashboard.md) |
| US-07 | 後台設定與關於頁       | 動態設定表單、前台關於頁與 Footer 顯示      | P2     | [📄](user-stories/US-07-admin-settings-about.md) |
| US-10 | 圖片懶加載             | LazyImage 元件、skeleton 佔位、fade-in      | P0     | [📄](user-stories/US-10-image-lazyload.md) |
| US-11 | 無限滾動               | useInfiniteScroll hook、分頁載入、重試      | P1     | [📄](user-stories/US-11-infinite-scroll.md) |
| US-20 | 產品標籤               | 後台標籤勾選、前台徽章、自動新品判斷        | P1     | [📄](user-stories/US-20-product-tags.md) |
| US-21 | 瀏覽次數統計           | 瀏覽追蹤、session 去重、後台統計顯示        | P1     | [📄](user-stories/US-21-view-count-stats.md) |

---

## 六、使用情境

### 情境一：建材行管理者建立分類架構

1. **建材行林店長** 登入後台，進入「分類管理」
2. 建立頂層分類：點擊「新增分類」，輸入「瓷磚」、「木地板」、「衛浴設備」
3. 在「瓷磚」下建立子分類：「進口瓷磚」、「國產瓷磚」、「復古磚」
4. 繼續在「進口瓷磚」下建立：「義大利系列」、「西班牙系列」
5. 透過拖曳調整排序，將「復古磚」拖曳到頂層變獨立分類
6. 最終分類結構像這樣：
   ```
   ├── 瓷磚
   │   ├── 進口瓷磚
   │   │   ├── 義大利系列
   │   │   └── 西班牙系列
   │   └── 國產瓷磚
   ├── 復古磚
   ├── 木地板
   └── 衛浴設備
   ```
7. 到前台確認分類樹正確顯示

### 情境二：管理者上傳產品

1. 林店長進入「產品管理」→「新增產品」
2. 輸入名稱，選擇分類，上傳 3 張照片
3. 勾選「🔥 熱門」標籤，設定為上架
4. 儲存後產品出現在前台分類頁與首頁熱門區塊
5. 若發現產品分類錯誤，直接在列表點「編輯」修改分類
6. 也可在列表列上直接點「上傳圖片」補充照片

### 情境三：顧客瀏覽與搜尋

1. **設計師小吳** 進入網站首頁，看到 Hero Banner 與功能區塊
2. 點擊「多元建材」開啟左側分類樹，展開「瓷磚」看到子分類
3. 點擊「進口瓷磚」進入分類頁，看到產品卡片水平排列
4. 在搜尋框輸入「石英」，按下 Enter 進入搜尋結果頁
5. 點擊感興趣的產品卡片，進入詳情頁查看大圖
6. 點擊圖片開啟 Lightbox，左右切換查看細節
7. 產品卡片上看到「🔥 熱門」徽章，辨識店家推薦產品

### 情境四：管理者檢視營運數據

1. 林店長登入後台，進入儀表板
2. 看到統計卡片：45 個分類、320 項產品、最大深度 4 層
3. 查看「📊 熱門產品 Top 10」，了解哪些產品最受關注
4. 查看「📈 近 7 日瀏覽趨勢」，觀察週末瀏覽量變化
5. 點擊熱門產品名稱直接編輯，調整展示策略

---

## 七、資料結構

### 分類表（categories）

| 欄位       | 型態     | 說明                       |
| ---------- | -------- | -------------------------- |
| id         | integer  | 主鍵                       |
| name       | string   | 分類名稱                   |
| parent_id  | integer  | 父分類 ID（null 表示頂層） |
| sort_order | integer  | 同層級排序                 |
| created_at | datetime | 建立時間                   |
| updated_at | datetime | 更新時間                   |

### 產品表（products）

| 欄位         | 型態     | 說明                       |
| ------------ | -------- | -------------------------- |
| id           | integer  | 主鍵                       |
| name         | string   | 產品名稱                   |
| category_id  | integer  | 所屬分類 ID                |
| description  | text     | 簡短描述（選填）           |
| is_published | boolean  | 上架狀態                   |
| sort_order   | integer  | 排序                       |
| tags         | text[]   | 標籤陣列（hot / sale 等）  |
| created_at   | datetime | 建立時間                   |
| updated_at   | datetime | 更新時間                   |

### 產品圖片表（product_images）

| 欄位       | 型態     | 說明                     |
| ---------- | -------- | ------------------------ |
| id         | integer  | 主鍵                     |
| product_id | integer  | 所屬產品 ID              |
| image_url  | string   | 圖片儲存路徑             |
| sort_order | integer  | 顯示順序（第一張為主圖） |
| created_at | datetime | 上傳時間                 |

### 瀏覽記錄表（product_page_views）

| 欄位       | 型態     | 說明                                |
| ---------- | -------- | ----------------------------------- |
| id         | bigint   | 主鍵（GENERATED ALWAYS AS IDENTITY）|
| product_id | bigint   | 產品 ID（FK → products CASCADE）    |
| visitor_id | text     | 匿名訪客辨識符（UUID v4）           |
| session_id | text     | Session 辨識，用於去重               |
| viewed_at  | timestamptz | 瀏覽時間戳                       |

### 設定表（settings）

| 欄位         | 型態     | 說明                               |
| ------------ | -------- | ---------------------------------- |
| key          | text     | 主鍵，設定識別名稱                 |
| value        | text     | 設定值                             |
| description  | text     | 設定說明文字（顯示在後台表單）     |
| value_type   | text     | 欄位類型（text/number/boolean/email/tel/url/textarea） |
| created_at   | datetime | 建立時間                           |
| updated_at   | datetime | 更新時間                           |

---

## 八、驗收標準總表

| 項目                 | 驗收條件                                              | 對應 US |
| -------------------- | ----------------------------------------------------- | ------- |
| ✅ 分類無限層級       | 後台可建立至少 5 層以上的分類結構，前台能正確顯示     | US-02/04 |
| ✅ 分類移動與拖曳排序 | 後台可拖曳分類並正確更新層級與排序                    | US-04   |
| ✅ 產品上傳與圖片管理 | 後台可新增產品名稱 + 上傳多張照片，第一張為主圖       | US-05   |
| ✅ 產品 CRUD          | 後台可編輯、刪除產品，支援關鍵字搜尋與分類過濾        | US-05   |
| ✅ 前台產品卡片列表   | 分類頁顯示產品卡片（圖片+名稱+徽章）                  | US-03   |
| ✅ 產品詳情頁         | 點擊產品顯示大圖與名稱，多張照片可切換 + Lightbox     | US-03   |
| ✅ 前台分類樹瀏覽     | 左側 sidebar 展開無限層級分類，點擊導航               | US-02   |
| ✅ 產品關鍵字搜尋     | 全域搜尋框，關鍵字 trim，結果頁顯示，空結果提示       | US-01   |
| ✅ 圖片懶加載         | 視口外圖片延遲載入，skeleton 佔位，fade-in 動畫       | US-10   |
| ✅ 無限滾動           | 分類頁水平產品列自動分頁載入，支援重試                | US-11   |
| ✅ 產品標籤與徽章     | 後台可標記熱門/特價，前台卡片顯示對應徽章，新品自動計算 | US-20   |
| ✅ 瀏覽次數統計       | 詳情頁自動記錄瀏覽，後台儀表板顯示 Top 10 + 趨勢圖    | US-21/06 |
| ✅ 後台儀表板         | 統計摘要卡片、熱門產品 Top 10、近 7 日瀏覽趨勢        | US-06   |
| ✅ 後台設定           | 動態表單管理公司資訊，前台關於頁與 Footer 顯示        | US-07   |
| ✅ LINE / RWD 適配    | 手機版 sidebar 覆蓋式抽屜、搜尋 overlay 全寬、表格響應式 | US-02/01 |
| ✅ 後台權限           | 需登入才能進入後台管理功能，未登入重新導向            | US-04~07 |

---

## 九、技術架構

| 項目           | 技術選擇                                                     |
| -------------- | ------------------------------------------------------------ |
| 前端框架       | React 18 + TypeScript + Vite                                 |
| 路由           | react-router-dom v6（巢狀路由 + OutletContext）               |
| 後端資料庫     | PostgreSQL（透過 Supabase）                                   |
| API 客戶端     | Supabase JS SDK（`@supabase/supabase-js`）                    |
| 圖片儲存       | Supabase Storage（透過 Vercel Serverless Function 代理上傳）  |
| 圖片懶加載     | 自訂 LazyImage 元件（原生 loading=lazy + IntersectionObserver）|
| 無限滾動       | 自訂 useInfiniteScroll hook（IntersectionObserver + AbortController）|
| 瀏覽追蹤       | 自訂 useTrackView hook（sessionStorage 去重 + 1s 延遲）      |
| CSS            | 純 CSS（無框架），支援 RWD 響應式設計                         |
| 部屬平台       | Vercel（前端 + Serverless Functions）                         |

---

## 十、BDD Feature 檔案

每個 User Story 對應的 Gherkin BDD 測試腳本位於 `features/` 目錄：

| US ID | Feature 檔案                              |
|-------|--------------------------------------------|
| US-01 | [`features/US-01-product-search.feature`](../../features/US-01-product-search.feature) |
| US-02 | [`features/US-02-homepage-category-browse.feature`](../../features/US-02-homepage-category-browse.feature) |
| US-03 | [`features/US-03-product-list-detail.feature`](../../features/US-03-product-list-detail.feature) |
| US-04 | [`features/US-04-admin-category-management.feature`](../../features/US-04-admin-category-management.feature) |
| US-05 | [`features/US-05-admin-product-management.feature`](../../features/US-05-admin-product-management.feature) |
| US-06 | [`features/US-06-admin-dashboard.feature`](../../features/US-06-admin-dashboard.feature) |
| US-07 | [`features/US-07-admin-settings-about.feature`](../../features/US-07-admin-settings-about.feature) |
| US-10 | [`features/US-10-image-lazyload.feature`](../../features/US-10-image-lazyload.feature) |
| US-11 | [`features/US-11-infinite-scroll.feature`](../../features/US-11-infinite-scroll.feature) |
| US-20 | [`features/US-20-product-tags.feature`](../../features/US-20-product-tags.feature) |
| US-21 | [`features/US-21-view-count-stats.feature`](../../features/US-21-view-count-stats.feature) |

---

## 十一、技術建議

| 項目             | 建議                                                         |
| ---------------- | ------------------------------------------------------------ |
| 圖片儲存         | 上傳時自動產生兩種尺寸：縮圖（300x300）與原圖，前台依情境使用 |
| 分類樹實作       | 使用「鄰接列表模型（Adjacency List）」搭配遞迴查詢           |
| 前台分類展開     | 全部分類頁預設展開所有層級，分類樹 sidebar 預設只顯示頂層   |
| 後端 API         | 提供分類樹的單一 API 回傳完整結構，前端一次載入後自行渲染    |
| RWD 適配         | 使用 `viewport` 設定，`safe-area-inset` 處理瀏海與底部操作區  |
| 瀏覽統計去重     | 使用 visitor_id + session_id 雙重去重，避免同一 session 重複計數 |
| 標籤系統擴充     | 使用 TEXT[] array 欄位，未來新增標籤類型不需改動資料庫結構   |

---

## 十二、附註

- 目前**不包含**產品規格欄位（尺寸/材質/顏色等），僅有「產品名稱」與「圖片」
- 分類的無限層級是核心亮點，讓建材行能像管理檔案資料夾一樣靈活組織產品
- 產品名稱限制 50 字，確保前台卡片排版整齊
- 第一張上傳的照片自動設為「主要圖片」，用於列表頁縮圖顯示
- 所有 User Story 文件位於 `docs/user-stories/`，BDD Feature 檔案位於 `features/`