@admin @category @management @crud @p0 @US-04
Feature: 後台分類管理
  作為一個建材行管理者（店家老闆／員工）
  我希望在後台建立、修改、移動、刪除無限層級的分類，並能拖曳排序
  以便我可以像管理資料夾一樣彈性地組織產品分類結構

  Background:
    Given 我已登入後台
    And 資料庫中有以下分類:
      | id | name   | parent_id | sort_order |
      | 1  | 瓷磚   | null      | 0          |
      | 2  | 木地板 | null      | 1          |
      | 3  | 進口瓷磚 | 1       | 0          |
      | 4  | 國產瓷磚 | 1       | 1          |

  @category-crud @smoke
  Scenario: 分類管理頁顯示樹狀列表
    Given 我進入後台分類管理頁
    When 頁面載入完成
    Then 我看到 4 個分類的扁平列表
    And 「瓷磚」與「木地板」無縮排（depth=0）
    And 「進口瓷磚」與「國產瓷磚」有縮排（depth=1）
    And 每個分類行顯示名稱、ID、操作按鈕
    And 每個分類行有拖曳手柄（⠿）

  @category-crud
  Scenario: 新增頂層分類
    Given 我在後台分類管理頁
    When 我點擊「+ 新增頂層分類」按鈕
    And 我在對話框中輸入「衛浴設備」
    And 我確認
    Then 列表新增「衛浴設備」分類（depth=0，ID=5）

  @category-crud
  Scenario: 新增子分類
    Given 我在後台分類管理頁
    When 我點擊「瓷磚」旁的「+ 子分類」按鈕
    And 我在對話框中輸入「復古磚」
    And 我確認
    Then 列表新增「復古磚」分類，位於「瓷磚」下（depth=1）

  @category-crud
  Scenario: 重新命名分類
    Given 我在後台分類管理頁
    When 我點擊「進口瓷磚」旁的「重新命名」按鈕
    And 我將名稱改為「進口磁磚」
    And 我確認
    Then 列表中的「進口瓷磚」更新為「進口磁磚」

  @category-crud
  Scenario: 移動分類到另一個分類下
    Given 我在後台分類管理頁
    When 我點擊「木地板」旁的「移動」按鈕
    And 我在對話框中輸入目標 ID「1」（瓷磚）
    And 我確認
    Then 「木地板」現在位於「瓷磚」分類下（depth=1）
    And 原頂層分類只剩下「瓷磚」

  @category-crud
  Scenario: 移動分類到頂層
    Given 「進口瓷磚」目前在「瓷磚」（id=1）下
    When 我點擊「進口瓷磚」旁的「移動」按鈕
    And 我留空目標 ID
    And 我確認
    Then 「進口瓷磚」成為頂層分類（parent_id=null）

  @category-crud
  Scenario: 不可移動分類到自己底下
    Given 我在分類管理頁
    When 我嘗試將「瓷磚」（id=1）移動到「瓷磚」（id=1）
    Then 系統提示「不能移動到自己底下」
    And 操作被拒絕

  @category-drag-drop
  Scenario: 拖曳分類變更排序（after）
    Given 我在後台分類管理頁
    When 我拖曳「木地板」到「瓷磚」下方（drop after）
    Then 「木地板」的 sort_order 變為 1
    And 列表順序為：瓷磚 → 木地板

  @category-drag-drop
  Scenario: 拖曳分類變為子分類（child）
    Given 我在後台分類管理頁
    When 我拖曳「木地板」到「瓷磚」內部（drop child）
    Then 「木地板」的 parent_id 變為 1（瓷磚）
    And 「木地板」成為「瓷磚」的子分類

  @category-delete
  Scenario: 刪除有子分類的分類被拒絕
    Given 分類「瓷磚」下有子分類「進口瓷磚」與「國產瓷磚」
    When 我點擊「瓷磚」旁的「刪除」按鈕
    And 我確認刪除
    Then 系統提示無法刪除（分類非空）
    And 「瓷磚」仍存在於列表中

  @category-delete
  Scenario: 刪除空分類成功
    Given 分類「木地板」下沒有任何子分類與產品
    When 我點擊「木地板」旁的「刪除」按鈕
    And 我確認刪除
    Then 「木地板」從列表中消失

  @category-add-product
  Scenario: 從分類頁直接新增產品
    Given 我在後台分類管理頁
    When 我點擊「國產瓷磚」旁的「+ 新增商品」按鈕
    Then 產品新增彈窗開啟
    And 所屬分類已預先選定為「國產瓷磚」

  @category-crud
  Scenario: 新增分類時空白名稱被拒絕
    Given 我在後台分類管理頁
    When 我點擊「+ 新增頂層分類」
    And 我輸入空白文字並確認
    Then 分類不建立
    And 列表不變
