# User Story：後台網站設定與前台關於頁

## 📌 基本資訊

| 欄位 | 內容 |
|------|------|
| **故事 ID** | US-07 |
| **建立日期** | 2026-07-21 |
| **對應專案** | EasyShow（建材產品目錄網站） |
| **標籤** | `後台` `設定` `關於` `公司資訊` |

---

## 🎯 User Story

**As a** 建材行管理者
**I want** 在後台設定店家基本資訊（公司名稱、電話、地址、LINE ID 等），並在前台關於頁顯示這些資訊
**So that** 訪客可以在網站上看到店家的聯絡方式，管理者不需修改程式碼即可更新資訊

---

## 📐 技術脈絡

- 設定管理頁（`SettingsPage.tsx`）以動態表單渲染所有設定
- 設定值類型支援：`text`、`number`、`boolean`、`email`、`tel`、`url`、`textarea`
- 每項設定有 `key`、`value`、`description`（說明文字）、`value_type`（欄位類型）
- 設定儲存後自動生效，前台立即反映
- 關於頁（`AboutPage.tsx`）透過 `OutletContext` 讀取設定資料
- 設定可從 `supabase/settings` 表讀取，前端使用 `settingsToMap()` 轉為 key-value 物件
- 前台 Footer 與 header 也使用設定資料顯示店家名稱等資訊

---

## ✅ 驗收條件（Acceptance Criteria）

### AC-01：設定列表顯示
**Given** 我登入後台並進入設定頁
**When** 頁面載入完成
**Then** 我看到所有設定項目的列表
**And** 每個設定項目顯示：名稱、說明文字、當前值
**And** 不同類型的設定使用對應的輸入元件（文字框、數字框、開關、文字區域等）

### AC-02：編輯設定值
**Given** 我在後台設定頁
**When** 我修改某個設定的值
**And** 我點擊儲存
**Then** 設定值更新成功
**And** 前端立即反映新的設定值

### AC-03：前台關於頁顯示店家資訊
**Given** 後台已設定公司名稱、電話、地址、LINE ID
**When** 我進入前台關於頁 `/about`
**Then** 頁面顯示店家名稱
**And** 頁面顯示電話號碼
**And** 頁面顯示地址
**And** 頁面顯示 LINE ID
**And** 頁面顯示公司簡介（description）

### AC-04：前台 Footer 顯示店家名稱
**Given** 後台已設定公司名稱
**When** 我在前台任何頁面
**Then** Footer 區域顯示店家名稱
**And** Footer 顯示「關於我們」連結

---

## ⚠️ 邊界案例（Edge Cases）

| 編號 | 情境 | 預期行為 |
|------|------|---------|
| EC-01 | 設定值為空白 | 前台對應區域不顯示該資訊（不留空白） |
| EC-02 | Email 格式不正確 | 表單即時驗證，顯示格式錯誤提示 |
| EC-03 | URL 欄位輸入非網址 | 表單驗證提示，但可儲存（不強制） |
| EC-04 | 同時多個管理者編輯設定 | 最後儲存者覆蓋（無衝突偵測） |
| EC-05 | Boolean 類型設定 | 顯示為開關切換器（toggle switch） |

---

## ⚡ 非功能性需求（NFR）

| 類別 | 需求描述 | 驗收標準 |
|------|---------|---------|
| 可用性 | 表單動態渲染 | 新增設定類型不需修改前端程式碼 |
| 可用性 | 儲存回饋 | 儲存成功後顯示 toast 提示 |
| 可擴充性 | 設定項目擴充 | 後端新增設定 key 後前端自動顯示 |
| 安全性 | 後台權限 | 未登入無法存取設定頁 |

---

## 🔗 依賴條件（Dependencies）

| 依賴項目 | 說明 | 狀態 |
|---------|------|------|
| `fetchAllSettings()` API | 取得所有設定 | ✅ 已存在 |
| `upsertSettings()` API | 更新/插入設定 | ✅ 已存在 |
| `settingsToMap()` | 將設定陣列轉為 key-value 物件 | ✅ 已存在 |
| `AboutPage` 元件 | 前台關於頁 | ✅ 已存在 |

---

## 🏷 優先級與複雜度

| 項目 | 評級 | 說明 |
|------|------|------|
| **MoSCoW 優先級** | 🟡 **Should** | 非核心功能，但對管理者日常營運有幫助 |
| **T-shirt Size** | **XS** | 動態表單 + 前台顯示，邏輯單純 |
| **預估工時** | **1-2 人天** | 設定頁 0.5d + 前台顯示 0.5d + 整合 0.5d |

---

## 🧪 測試情境建議（Test Scenarios）

| 測試案例 | 類型 | 說明 |
|---------|------|------|
| 修改公司名稱後前台顯示更新 | Happy Path | 端到端驗證 |
| 不同類型設定的輸入元件正確渲染 | Integration | text / boolean / email 等 |
| 前台關於頁顯示所有設定資訊 | Happy Path | 名稱、電話、地址、LINE ID |
| 設定值空白時前台不顯示 | Edge Case | 不留空白區塊 |
| Email 格式驗證 | Validation | 輸入錯誤格式時提示 |

---

## 📝 實作建議

1. **動態表單**：根據 `value_type` 欄位渲染不同輸入元件（input / textarea / checkbox），新增設定類型時只需在 DB 設定 `value_type`
2. **快取策略**：設定資料快取在 `Layout.tsx` 的 state 中，透過 `OutletContext` 傳遞給所有子頁面
3. **前台顯示**：Footer 與 About 頁面統一從 context 讀取設定，確保一致性
4. **設定 key 命名**：使用 `snake_case` 命名，如 `company_name`、`phone_number`、`line_id`
