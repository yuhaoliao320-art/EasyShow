@admin @dashboard @analytics @statistics @p1 @US-06
Feature: 後台儀表板與資料總覽
  作為一個建材行管理者（店家老闆／行銷人員）
  我希望進入後台時看到整體營運數據摘要，包含分類數、產品數、最大分類深度與產品瀏覽趨勢
  以便我可以快速掌握網站營運狀況，了解哪些產品最受歡迎

  Background:
    Given 我已登入後台
    And 資料庫中有以下分類:
      | id | name   | parent_id |
      | 1  | 瓷磚   | null      |
      | 2  | 進口瓷磚 | 1        |
      | 3  | 義大利系列 | 2      |
    And 資料庫中有以下已上架產品:
      | id | name   | category_id |
      | 1  | 石英磚 | 2           |
      | 2  | 木紋磚 | 2           |
      | 3  | 超耐磨地板 | 1        |
    And 瀏覽記錄如下:
      | product_id | viewed_at               |
      | 1          | 2026-07-20 10:00:00+00 |
      | 1          | 2026-07-19 11:00:00+00 |
      | 2          | 2026-07-20 12:00:00+00 |
      | 3          | 2026-07-18 09:00:00+00 |

  @dashboard-stats @smoke
  Scenario: 儀表板顯示統計摘要卡片
    Given 我進入後台儀表板
    When 頁面載入完成
    Then 我看到統計卡片「全部分類」顯示數字 3
    And 我看到統計卡片「全部產品」顯示數字 3
    And 我看到統計卡片「最大分類深度」顯示數字 3

  @dashboard-top10 @smoke
  Scenario: 儀表板顯示熱門產品 Top 10
    Given 瀏覽記錄中石英磚有 2 次瀏覽，木紋磚有 1 次，超耐磨地板有 1 次
    When 儀表板載入完成
    Then 我看到「📊 熱門產品 Top 10」區塊
    And 第一名為「石英磚（2 次瀏覽）」
    And 第二名為「木紋磚（1 次瀏覽）」
    And 第三名為「超耐磨地板（1 次瀏覽）」

  @dashboard-top10
  Scenario: 熱門產品名稱可點擊編輯
    Given 我在儀表板看到熱門產品 Top 10
    When 我點擊「石英磚」的名稱
    Then 系統導航至 `/admin/products/edit/1`

  @dashboard-trend @smoke
  Scenario: 儀表板顯示近 7 日瀏覽趨勢
    Given 瀏覽記錄分散在過去 7 天中
    When 儀表板載入完成
    Then 我看到「📈 近 7 日瀏覽趨勢」區塊
    And 圖表以 7 個橫條顯示
    And 每個條的高度反映該日瀏覽次數
    And 每個條下方顯示日期（MM-DD 格式）

  @dashboard-trend
  Scenario: 瀏覽趨勢圖橫條高度正確
    Given 昨日有 2 次瀏覽，前日有 1 次瀏覽
    When 趨勢圖渲染完成
    Then 昨日的橫條高度為前日的 2 倍

  @dashboard-empty
  Scenario: 沒有任何瀏覽資料時顯示空狀態
    Given 沒有任何瀏覽記錄
    When 儀表板載入完成
    Then 熱門產品 Top 10 顯示「尚無瀏覽資料」
    And 瀏覽趨勢圖顯示「尚無瀏覽資料」

  @dashboard-stats
  Scenario: 瀏覽趨勢不足 7 天只顯示有資料的天數
    Given 瀏覽記錄只有過去 3 天的資料
    When 趨勢圖載入完成
    Then 圖表仍顯示 7 個橫條（無資料日顯示 0）
    And 無資料日的橫條高度最小

  @dashboard-stats
  Scenario: 無產品與分類時統計顯示 0
    Given 沒有任何分類與產品
    When 儀表板載入完成
    Then 全部分類顯示 0
    And 全部產品顯示 0
    And 最大分類深度顯示 0
