@homepage @category @frontend @navigation @p0 @US-02
Feature: 前台首頁與分類瀏覽
  作為一個前台瀏覽訪客（消費者、設計師或工班）
  我希望進入網站首頁時看到品牌形象與分類結構，並能快速瀏覽熱門產品與展開分類樹
  以便我可以直觀地了解店家提供的產品類別，快速找到感興趣的分區

  Background:
    Given 資料庫中有以下分類結構:
      | id | name     | parent_id | sort_order |
      | 1  | 瓷磚     | null      | 0          |
      | 2  | 木地板   | null      | 1          |
      | 3  | 進口瓷磚 | 1         | 0          |
      | 4  | 國產瓷磚 | 1         | 1          |
      | 5  | 義大利系列 | 3       | 0          |
      | 6  | 超耐磨地板 | 2       | 0          |
    And 資料庫中有以下已上架熱門產品:
      | name     | category_id | tags  |
      | 石英磚   | 4           | {hot} |
      | 木紋磚   | 4           | {hot} |
      | 超耐磨木地板 | 6        | {hot} |

  @homepage-happy-path @smoke
  Scenario: 首頁顯示 Hero Banner 與功能區塊
    Given 我進入網站首頁
    When 頁面載入完成
    Then 我看到 Hero Banner 顯示品牌標語「精選建材 · 質感空間」
    And Banner 上有「瀏覽所有產品」按鈕，點擊後導向 `/browse`
    And 下方有三個功能區塊：「多元建材」「實拍圖片」「簡單搜尋」

  @homepage-happy-path
  Scenario: 首頁顯示熱門產品精選區塊
    Given 有 3 項產品被標記為熱門
    When 首頁載入完成
    Then 我看到「🔥 熱門產品」區塊
    And 區塊內以產品卡片網格展示 3 項熱門產品
    And 每張卡片包含產品名稱、縮圖與標籤徽章

  @homepage-happy-path
  Scenario: 無熱門產品時顯示最新產品
    Given 沒有任何產品被標記為熱門
    And 有 3 項已上架產品
    When 首頁載入完成
    Then 我看到「🆕 最新產品」區塊取代熱門產品區塊
    And 區塊內展示最新上架的 3 項產品

  @homepage-happy-path
  Scenario: 首頁顯示熱門分類連結
    Given 有 2 個頂層分類「瓷磚」與「木地板」
    When 首頁載入完成
    Then 我看到「熱門分類」區塊
    And 區塊內有「瓷磚」與「木地板」兩個連結
    When 我點擊「瓷磚」連結
    Then 系統導航至 `/category/1`

  @homepage-sidebar @smoke
  Scenario: 左側分類樹可展開與收合
    Given 我在前台首頁
    When 我點擊 header 上的選單按鈕
    Then 左側 sidebar 展開
    And 我看到頂層分類「瓷磚」與「木地板」
    And 每個分類旁有展開圖示（▸）
    When 我點擊「瓷磚」旁的展開圖示
    Then 顯示子分類「進口瓷磚」「國產瓷磚」
    When 我再次點擊展開圖示
    Then 子分類收合

  @homepage-sidebar
  Scenario: 分類樹支援無限層級展開
    Given 左側 sidebar 已展開
    When 我連續展開「瓷磚」→「進口瓷磚」→「義大利系列」
    Then 每個層級正確顯示，縮排隨深度增加
    And 最深層分類「義大利系列」不再有展開圖示

  @homepage-sidebar
  Scenario: 點擊分類導航至分類頁
    Given 左側 sidebar 已展開
    When 我點擊「超耐磨地板」分類名稱
    Then 系統導航至 `/category/6`
    And 手機版 sidebar 自動關閉

  @homepage-browse-all @smoke
  Scenario: 全部分類頁顯示所有分類層級
    Given 我進入全部分類頁 `/browse`
    When 頁面載入完成
    Then 我看到頂層分類「瓷磚」與「木地板」各自作為 Major 區塊
    And 「瓷磚」區塊下展開 Mid 分類「進口瓷磚」「國產瓷磚」
    And 「進口瓷磚」下展開 Small 分類「義大利系列」
    And 每個 Small 分類顯示水平產品捲動列

  @homepage-browse-all
  Scenario: 全部分類頁顯示產品總數
    Given 我有 3 項產品在「國產瓷磚」分類下
    When 全部分類頁載入完成
    Then 瓷磚 Major 區塊標題旁顯示「共 3 項」

  @homepage-edge-case
  Scenario: 沒有任何分類時顯示空狀態
    Given 資料庫中沒有任何分類
    When 我進入首頁
    Then 熱門分類區塊顯示「暫無分類」

  @homepage-edge-case
  Scenario: 分類名稱過長時正確截斷
    Given 有一個分類名稱為「這是一個非常長的分類名稱測試」
    When 分類樹展開
    Then 該分類名稱以「…」截斷顯示
    And hover 時顯示完整名稱

  @homepage-responsive
  Scenario: 手機版 sidebar 為覆蓋式抽屜
    Given 我使用手機瀏覽器
    When 我點擊選單按鈕
    Then sidebar 從左側滑入覆蓋在內容上方
    And 背景內容變暗
    And 點擊背景區域 sidebar 關閉

  @homepage-performance
  Scenario: 切換頁面後分類資料保持快取
    Given 我已載入首頁（分類資料已快取）
    When 我導航到分類頁 `/category/1`
    Then 分類樹資料不重新請求 API
    And 側欄展開狀態保持不變
