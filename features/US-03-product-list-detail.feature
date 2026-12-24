@product-list @product-detail @frontend @navigation @p0 @US-03
Feature: 產品列表與詳情頁
  作為一個前台瀏覽訪客（消費者、設計師或工班）
  我希望在分類頁看到產品卡片列表，點擊後進入詳情頁查看大圖、多張照片切換與放大檢視
  以便我可以仔細查看產品外觀與細節，判斷是否符合需求

  Background:
    Given 資料庫中有以下分類結構:
      | id | name   | parent_id |
      | 1  | 瓷磚   | null      |
      | 4  | 國產瓷磚 | 1        |
    And 資料庫中有以下已上架產品:
      | id | name     | category_id |
      | 1  | 石英磚   | 4           |
      | 2  | 木紋磚   | 4           |
    And 產品「石英磚」有 3 張圖片
    And 產品「木紋磚」有 1 張圖片

  @product-list-happy-path @smoke
  Scenario: 分類頁顯示產品卡片列表
    Given 我進入分類頁 `/category/4`
    When 頁面載入完成
    Then 我看到 2 項產品的卡片
    And 每張卡片顯示產品名稱
    And 每張卡片顯示第一張縮圖
    And 每張卡片顯示所屬分類名稱
    And 卡片可點擊

  @product-list-happy-path
  Scenario: 點擊產品卡片進入詳情頁
    Given 我在分類頁 `/category/4`
    When 我點擊「石英磚」的產品卡片
    Then 系統導航至 `/product/1`

  @product-list-edge-case
  Scenario: 分類下無產品顯示空狀態
    Given 分類「瓷磚」（id=1）下沒有任何產品
    When 我進入分類頁 `/category/1`
    Then 頁面顯示「此分類尚無產品」

  @product-detail-happy-path @smoke
  Scenario: 產品詳情頁顯示完整資訊
    Given 我進入產品詳情頁 `/product/1`
    When 頁面載入完成
    Then 我看到產品名稱「石英磚」大字顯示
    And 我看到產品主圖大尺寸展示
    And 頁面頂部顯示麵包屑「首頁 > 瓷磚 > 國產瓷磚」
    And 我看到「← 返回列表」按鈕

  @product-detail-happy-path
  Scenario: 多張圖片可切換
    Given 我在產品「石英磚」的詳情頁
    When 頁面載入完成
    Then 主圖顯示第一張圖片
    And 下方顯示 3 張縮圖
    And 第一張縮圖標記為 active
    When 我點擊第三張縮圖
    Then 主圖切換為第三張圖片
    And 第三張縮圖標記為 active

  @product-detail-happy-path
  Scenario: Lightbox 放大檢視圖片
    Given 我在產品「石英磚」的詳情頁
    When 我點擊主圖
    Then 全螢幕 lightbox 開啟
    And 圖片以最大尺寸顯示
    And 背景內容變暗
    And 我看到左右切換箭頭
    And 我看到圖片序號「1 / 3」
    When 我點擊右箭頭
    Then 切換至第二張圖片
    And 序號變為「2 / 3」
    When 我按下鍵盤 Esc 鍵
    Then lightbox 關閉

  @product-detail-happy-path
  Scenario: 返回列表按鈕正常運作
    Given 我在產品詳情頁 `/product/1`
    When 我點擊「← 返回列表」按鈕
    Then 系統返回上一頁

  @product-detail-edge-case
  Scenario: 產品無圖片顯示替代文字
    Given 產品「木紋磚」僅有 1 張圖片
    When 我進入詳情頁 `/product/2`
    Then 主圖顯示該圖片
    And 不顯示縮圖切換區
    And lightbox 中不顯示左右箭頭

  @product-detail-edge-case
  Scenario: 不存在的產品 ID 顯示錯誤
    Given 產品 ID 999 不存在
    When 我進入 `/product/999`
    Then 頁面顯示「找不到此產品」

  @product-detail-navigation
  Scenario: 麵包屑每一層可點擊返回
    Given 我在產品 `/product/1` 詳情頁
    When 我點擊麵包屑中的「國產瓷磚」
    Then 系統導航至 `/category/4`

  @product-detail-dark-mode
  Scenario: Lightbox 支援鍵盤左右切換
    Given lightbox 已開啟
    When 我按下鍵盤右方向鍵 →
    Then 切換至下一張圖片
    When 我按下鍵盤左方向鍵 ←
    Then 切換至上一張圖片
