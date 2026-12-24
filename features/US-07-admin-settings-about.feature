@admin @settings @about @frontend @p2 @US-07
Feature: 後台網站設定與前台關於頁
  作為一個建材行管理者
  我希望在後台設定店家基本資訊（公司名稱、電話、地址、LINE ID 等），並在前台關於頁顯示這些資訊
  以便訪客可以在網站上看到店家的聯絡方式，管理者不需修改程式碼即可更新資訊

  Background:
    Given 我已登入後台
    And 資料庫 settings 表中有以下設定:
      | key            | value        | value_type | description      |
      | company_name   | 大元建材行   | text       | 店家名稱         |
      | phone_number   | 02-12345678  | tel        | 連絡電話         |
      | line_id        | @dayuan_material | text  | LINE ID           |
      | company_address | 台北市大安區 | text       | 店家地址         |

  @settings-list @smoke
  Scenario: 後台設定頁顯示所有設定項目
    Given 我進入後台設定頁
    When 頁面載入完成
    Then 我看到設定項目「店家名稱」（company_name），值為「大元建材行」
    And 我看到設定項目「連絡電話」（phone_number），值為「02-12345678」
    And 我看到設定項目「LINE ID」（line_id），值為「@dayuan_material」
    And 我看到設定項目「店家地址」（company_address），值為「台北市大安區」
    And 每個設定項目顯示對應的說明文字

  @settings-edit
  Scenario: 修改設定值並儲存
    Given 我在後台設定頁
    When 我將「店家名稱」的值改為「新元建材行」
    And 我點擊儲存按鈕
    Then 頁面顯示儲存成功
    And 「店家名稱」的值變為「新元建材行」

  @settings-edit
  Scenario: 不同類型設定使用對應輸入元件
    Given 設定中的 value_type 包含 text / tel / email / boolean / textarea
    When 設定頁載入完成
    Then text 類型顯示為文字輸入框
    And tel 類型顯示為電話號碼輸入框
    And boolean 類型顯示為開關切換器
    And textarea 類型顯示為多行文字區域

  @about-page @smoke
  Scenario: 前台關於頁顯示店家資訊
    Given 後台已設定公司名稱、電話、地址、LINE ID
    When 我進入前台關於頁 `/about`
    Then 頁面顯示店家名稱「大元建材行」
    And 頁面顯示電話「02-12345678」
    And 頁面顯示地址「台北市大安區」
    And 頁面顯示 LINE ID「@dayuan_material」

  @about-page
  Scenario: 關於頁顯示公司簡介
    Given 後台設定中有 description 設定且已填寫內容
    When 我進入關於頁
    Then 頁面顯示公司簡介內容

  @footer-display
  Scenario: 前台 Footer 顯示店家名稱
    Given 後台設定了公司名稱「大元建材行」
    When 我在前台首頁
    Then Footer 區域顯示「© 大元建材行」
    And Footer 有「關於我們」連結

  @settings-edge-case
  Scenario: 設定值空白時前台不顯示
    Given 後台設定中 company_address 為空白
    When 我進入關於頁
    Then 頁面不顯示地址欄位

  @settings-auth
  Scenario: 未登入無法存取設定頁
    Given 我未登入後台
    When 我嘗試存取 `/admin/settings`
    Then 我被重新導向至登入頁面
