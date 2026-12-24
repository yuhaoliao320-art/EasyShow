@admin @product @management @crud @image @p0 @US-05
Feature: 後台產品管理
  作為一個建材行管理者（店家老闆／員工）
  我希望在後台新增、編輯、刪除產品，並能上傳多張照片與管理標籤
  以便我可以隨時更新產品目錄內容，讓前台訪客看到最新的產品資訊

  Background:
    Given 我已登入後台
    And 資料庫中有以下分類:
      | id | name     |
      | 1  | 國產瓷磚 |
      | 2  | 木地板   |
    And 資料庫中有以下產品:
      | id | name     | category_id | is_published |
      | 1  | 石英磚   | 1           | true         |
      | 2  | 木紋磚   | 1           | true         |
    And 產品「石英磚」有 2 張圖片

  @product-list @smoke
  Scenario: 產品列表顯示所有產品
    Given 我進入後台產品管理頁
    When 頁面載入完成
    Then 我看到 2 項產品以表格顯示
    And 表格包含欄位：縮圖、名稱、分類、狀態、照片數、瀏覽次數、建立日期、操作
    And 「石英磚」顯示照片數「2」
    And 「木紋磚」顯示照片數「0」

  @product-list
  Scenario: 依關鍵字搜尋過濾產品
    Given 我在後台產品管理頁
    When 我在搜尋框中輸入「石英」
    Then 列表只顯示「石英磚」
    And 「木紋磚」被隱藏
    When 我清空搜尋框
    Then 列表恢復顯示 2 項產品

  @product-list
  Scenario: 依分類過濾產品
    Given 我在後台產品管理頁
    When 我選擇分類過濾為「木地板」
    Then 列表顯示空結果「無符合條件的產品」
    When 我選擇分類過濾為「國產瓷磚」
    Then 列表顯示「石英磚」與「木紋磚」

  @product-crud @smoke
  Scenario: 新增產品
    Given 我在後台產品管理頁
    When 我點擊「+ 新增產品」按鈕
    Then 產品新增彈窗開啟
    And 我看到表單欄位：產品名稱、所屬分類、描述、標籤、上架狀態、圖片上傳區
    When 我輸入產品名稱「超耐磨地板」
    And 我選擇分類「木地板」
    And 我勾選標籤「🔥 熱門」
    And 我上傳 2 張圖片
    And 我點擊儲存
    Then 彈窗關閉
    And 產品列表新增「超耐磨地板」
    And 「超耐磨地板」顯示照片數「2」

  @product-crud
  Scenario: 編輯產品名稱與分類
    Given 我在後台產品管理頁
    When 我點擊「石英磚」的「編輯」按鈕
    Then 編輯彈窗開啟，名稱顯示「石英磚」，分類為「國產瓷磚」
    When 我將名稱改為「進口石英磚」
    And 我將分類改為「木地板」
    And 我點擊儲存
    Then 彈窗關閉
    And 列表中的「石英磚」名稱更新為「進口石英磚」
    And 分類更新為「木地板」

  @product-crud
  Scenario: 編輯產品圖片（全量取代）
    Given 產品「石英磚」原有 2 張圖片
    When 我編輯「石英磚」並刪除所有圖片
    And 我上傳 1 張新圖片
    And 我點擊儲存
    Then 產品「石英磚」的照片數變為 1
    And 縮圖更新為新圖片

  @product-crud
  Scenario: 切換產品上架狀態
    Given 產品「木紋磚」目前為上架狀態
    When 我編輯「木紋磚」
    And 我將上架狀態改為「下架」
    And 我點擊儲存
    Then 「木紋磚」的狀態顯示為「下架」

  @product-crud
  Scenario: 列上直接上傳圖片
    Given 產品「木紋磚」目前有 0 張圖片
    When 我在產品列表中點擊「木紋磚」列的「上傳圖片」按鈕
    And 我選擇 2 張圖片上傳
    Then 「木紋磚」的照片數變為 2
    And 列表不重新載入

  @product-crud
  Scenario: 刪除產品
    Given 產品「石英磚」有 2 張圖片與瀏覽記錄
    When 我點擊「石英磚」的「刪除」按鈕
    And 我在確認對話框中點擊確定
    Then 「石英磚」從列表中消失
    And 產品圖片與瀏覽記錄一併清除（CASCADE）

  @product-validation
  Scenario: 新增產品時名稱空白被拒絕
    Given 產品新增彈窗已開啟
    When 我不填寫產品名稱
    And 我點擊儲存
    Then 表單顯示「產品名稱為必填」提示
    And 彈窗不關閉

  @product-validation
  Scenario: 新增產品時未選擇分類被拒絕
    Given 產品新增彈窗已開啟
    When 我填寫產品名稱
    And 我未選擇分類
    And 我點擊儲存
    Then 表單顯示「請選擇所屬分類」提示
    And 彈窗不關閉

  @product-list
  Scenario: 無產品時顯示空狀態
    Given 沒有任何產品
    When 我進入後台產品管理頁
    Then 頁面顯示「尚未建立任何產品」
